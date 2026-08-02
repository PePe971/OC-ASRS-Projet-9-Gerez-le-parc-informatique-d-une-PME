<#
Description : Script permettant d'automatiser les montages des partages de fichiers
Auteur : Samuel P.
Date : 2025-04
Version : 1.0
#>

# Paramètres à configurer 
$cheminReseau = "\\SRV-AD\Commun"
$partageReseau = @(
	@{
		nomGroupe = "GG_Direction" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Direction" # Chemin du partage
		lettreLecteur = "Z" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_RH" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Direction" # Chemin du partage
		lettreLecteur = "Z" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Assistant_direction" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Direction" # Chemin du partage
		lettreLecteur = "Z" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Direction_Prod_Com" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\ProductionCommerciale" # Chemin du partage
		lettreLecteur = "Y" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Charge_com" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\ProductionCommerciale" # Chemin du partage
		lettreLecteur = "Y" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Assistant_prod" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\ProductionCommerciale" # Chemin du partage
		lettreLecteur = "Y" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Direction_Technique" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Developpeurs" # Chemin du partage
		lettreLecteur = "X" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Lead_Developpeur" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Developpeurs" # Chemin du partage
		lettreLecteur = "X" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Developpeur" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Developpeurs" # Chemin du partage
		lettreLecteur = "X"
	}
	@{
		nomGroupe = "GG_Direction_Graphique" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Game_Designer" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Level_Designer" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Developpeur_Shader" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_UX_Designer" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W"
	}
	@{
		nomGroupe = "GG_Animateur_cinematique" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Graphisme" # Chemin du partage
		lettreLecteur = "W" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Direction_Audio" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Audio" # Chemin du partage
		lettreLecteur = "V" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Sound_Designer" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Audio" # Chemin du partage
		lettreLecteur = "V" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Lead_Testeur" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Testeurs" # Chemin du partage
		lettreLecteur = "U" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Testeur" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\Testeurs" # Chemin du partage
		lettreLecteur = "U" # Lettre du Lecteur reseau
	}
	@{
		nomGroupe = "GG_Admin_domaine" # Nom d'un groupe AD
		cheminPartage = "$cheminReseau\IT" # Chemin du partage
		lettreLecteur = "T" # Lettre du Lecteur reseau
	}
)

# Afficher les informations de l'utilisateur
Write-Host "Utilisateur actuel : $env:USERNAME"
Write-Host "Domaine : $env:USERDOMAIN"

# Fonction pour verifier si le lecteur reseau existe déjà
function lecteurReseauExiste {
	return (Get-PSDrive -Name $lettreLecteur -ErrorAction SilentlyContinue) -ne $null
}

# Fonction pour verifier si le dossier partage existe
function cheminReseauExiste {
	return Test-Path $cheminReseau
}



# Recupere les groupes de securites de l'utilisateur
try {
	$ADGroupes = Get-ADPrincipalGroupMembership -Identity $env:USERNAME | Where-Object {$_.GroupCategory -eq 'Security'}
	Write-Host "Groupes de sécurité de l'utilisateur '$env:USERNAME': $ADGroupes"
} catch {
	Write-Warning "Erreur : Impossible d'obtenir le groupe Active Directory de l'utilisateur : $($_.Exception.Message)"
}

# Parcourir la configuration des partages
foreach ($config in $partageReseau) {
	$nomGroupe = $config.nomGroupe
	$cheminPartage = $config.cheminPartage
	$lettreLecteur = $config.lettreLecteur

foreach ($groupe in $ADGroupes) {
	Write-Host "Groupes parents de $($groupe.Name):"
	Get-ADPrincipalGroupMembership -Identity $groupe | Select-Object Name
}
	

# Variable des deux fonctions \a)pour verifier si le lecteur Reseau et le Chemin Reseau existent 
$existeLecteurReseau = lecteurReseauExiste
$existeDossierPartage = cheminReseauExiste

Write-Host "[Debug] Lecteur $lettreLecteur existe : $existeLecteurReseau"
Write-Host "[Debug] $cheminPartage existe : $existeDossierPartage"

# Verifie si l'utilisateur est membre d'un groupe
	if ($ADGroupes -contains $nomGroupe) {
		Write-Host "L'utilisateur est membre du groupe '$nomGroupe'."
# Vérifie si le lecteur reseau est déjà monte
		if (-not $existeLecteurReseau){

# Monter le lecteur reseau 
			try {
				New-PSDrive -Name $lettreLecteur -PSProvider FileSystem -Root $cheminPartage -Persist -ErrorAction Stop
				Write-Host "Lecteur $lettreLecteur monté avec succès vers $cheminPartage"
			}
			catch {
				Write-Error "Erreur lors du montage du lecteur $lettreLecteur vers $cheminPartage : $($_.Exception.Message)"
			}
		} else {
			Write-Host "Le lecteur $lettreLecteur est déjà monté."
		}
	} else {
		Write-Host "L'utilisateur n'est pas membre du groupe '$nomGroupe'."
	}
}