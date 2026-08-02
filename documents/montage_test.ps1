$cheminReseau = "\\SRV-AD\Commun"
$partageReseau = @(
    @{ nomGroupe = "GG_Direction";             cheminPartage = "$cheminReseau\Direction";              lettreLecteur = "Z" }
    @{ nomGroupe = "GG_RH";                    cheminPartage = "$cheminReseau\Direction";              lettreLecteur = "Z" }
    @{ nomGroupe = "GG_Assistant_direction";   cheminPartage = "$cheminReseau\Direction";              lettreLecteur = "Z" }
    @{ nomGroupe = "GG_Direction_Prod_Com";    cheminPartage = "$cheminReseau\ProductionCommerciale";  lettreLecteur = "Y" }
    @{ nomGroupe = "GG_Charge_com";            cheminPartage = "$cheminReseau\ProductionCommerciale";  lettreLecteur = "Y" }
    @{ nomGroupe = "GG_Assistant_prod";        cheminPartage = "$cheminReseau\ProductionCommerciale";  lettreLecteur = "Y" }
    @{ nomGroupe = "GG_Direction_Technique";   cheminPartage = "$cheminReseau\Developpeurs";           lettreLecteur = "X" }
    @{ nomGroupe = "GG_Lead_Developpeur";      cheminPartage = "$cheminReseau\Developpeurs";           lettreLecteur = "X" }
    @{ nomGroupe = "GG_Developpeur";           cheminPartage = "$cheminReseau\Developpeurs";           lettreLecteur = "X" }
    @{ nomGroupe = "GG_Direction_Graphique";   cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_Game_Designer";         cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_Level_Designer";        cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_Developpeur_Shader";    cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_UX_Designer";           cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_Animateur_cinematique"; cheminPartage = "$cheminReseau\Graphisme";              lettreLecteur = "W" }
    @{ nomGroupe = "GG_Direction_Audio";       cheminPartage = "$cheminReseau\Audio";                  lettreLecteur = "V" }
    @{ nomGroupe = "GG_Sound_Designer";        cheminPartage = "$cheminReseau\Audio";                  lettreLecteur = "V" }
    @{ nomGroupe = "GG_Lead_Testeur";          cheminPartage = "$cheminReseau\Testeurs";               lettreLecteur = "U" }
    @{ nomGroupe = "GG_Testeur";               cheminPartage = "$cheminReseau\Testeurs";               lettreLecteur = "U" }
    @{ nomGroupe = "GG_Admin_domaine";         cheminPartage = "$cheminReseau\IT";                     lettreLecteur = "T" }
)

# Afficher les informations de l'utilisateur
Write-Host "Utilisateur actuel : $env:USERNAME"
Write-Host "Domaine : $env:USERDOMAIN"

# Fonctions utilitaires
function LecteurReseauExiste($lettre) {
    return (Get-PSDrive -Name $lettre -ErrorAction SilentlyContinue) -ne $null
}

function CheminPartageExiste($chemin) {
    return Test-Path $chemin
}

# Récupère les groupes de sécurités de l'utilisateur
try {
    $ADGroupes = Get-ADPrincipalGroupMembership -Identity $env:USERNAME | Select-Object -ExpandProperty Name
    Write-Host "Groupes de sécurité de l'utilisateur '$env:USERNAME' : $($ADGroupes -join ', ')"
} catch {
    Write-Warning "Erreur : Impossible d'obtenir les groupes Active Directory de l'utilisateur : $($_.Exception.Message)"
    exit 1
}

# Pour éviter de tenter de monter deux fois la même lettre
$lettresMontees = @{}

foreach ($config in $partageReseau) {
    $nomGroupe = $config.nomGroupe
    $cheminPartage = $config.cheminPartage
    $lettreLecteur = $config.lettreLecteur

    # Vérifie si l'utilisateur est membre du groupe
    if ($ADGroupes -contains $nomGroupe) {
        Write-Host "L'utilisateur est membre du groupe '$nomGroupe'."

        # Vérifie si la lettre n'a pas déjà été montée dans ce script
        if (-not $lettresMontees.ContainsKey($lettreLecteur)) {
            $existeLecteurReseau = LecteurReseauExiste $lettreLecteur
            $existeDossierPartage = CheminPartageExiste $cheminPartage

            Write-Host "[Debug] Lecteur $lettreLecteur existe : $existeLecteurReseau"
            Write-Host "[Debug] $cheminPartage existe : $existeDossierPartage"

            if (-not $existeDossierPartage) {
                Write-Warning "Le dossier partagé $cheminPartage n'existe pas ou n'est pas accessible."
                continue
            }

            if (-not $existeLecteurReseau) {
                try {
                    New-PSDrive -Name $lettreLecteur -PSProvider FileSystem -Root $cheminPartage -Persist -ErrorAction Stop
                    Write-Host "Lecteur $lettreLecteur monté avec succès vers $cheminPartage"
                    $lettresMontees[$lettreLecteur] = $true
                } catch {
                    Write-Error "Erreur lors du montage du lecteur $lettreLecteur vers $cheminPartage : $($_.Exception.Message)"
                }
            } else {
                Write-Host "Le lecteur $lettreLecteur est déjà monté."
                $lettresMontees[$lettreLecteur] = $true
            }
        } else {
            Write-Host "La lettre $lettreLecteur a déjà été traitée pour ce script."
        }
    } else {
        Write-Host "L'utilisateur n'est pas membre du groupe '$nomGroupe'."
    }
}