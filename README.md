# OC-ASRS-Projet-9-Gerez-le-parc-informatique-d-une-PME
OpenClassrooms : Administrateur Systèmes, Réseaux et Sécurité 2024-2025
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Qu'allez-vous apprendre dans ce projet ?

En tant qu'administrateur système et réseau, votre mission sera de mettre en œuvre un cycle de vie du matériel adapté et de développer une solution de gestion de parc informatique sur le cloud. Vous devrez tester et valider les configurations via une plateforme de test virtuelle. La gestion inclura l'installation de nouvelles cartes graphiques et la mise à jour des configurations pour tous les développeurs et graphistes.
 
En quoi ces compétences sont-elles importantes pour votre carrière ?

Les compétences acquises lors de ce projet sont essentielles pour assurer une gestion efficace et sécurisée du parc informatique. Vous apprendrez à naviguer dans un environnement hybride, à automatiser des tâches répétitives et à mettre en œuvre des politiques de sécurité strictes ainsi que de travailler avec le cloud. Ces compétences sont cruciales pour maintenir l'efficacité opérationnelle et sécuriser les ressources informatiques qui sont vitales.

 
Prêt à démarrer votre projet ?

Vous allez réaliser un projet réaliste, présenté sous forme de mission en entreprise. Il se rapproche d' une mission typique effectuée sur le terrain.

Le projet est découpé en trois sections :

    Mission - Présentation, qui présente le contexte de votre mission,
    Mission - Détails, qui présente les détails de la mission, sous forme d’échanges avec les collègues,
    Livrables et Soutenance, qui décrit les livrables à fournir et le déroulement de la soutenance de validation.

Prenez soin de lire le projet en entier avant de commencer, pour comprendre ce qui est attendu de vous.
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Mission - Présentation

 25/10/2023 - Ce projet a été mis à jour : L'outil GLPI/Ansible remplace Jumpcloud.

Du 29/08/23 au 25/10/23, vous étiez conseillé de passer directement du P8 au P10 en sautant le P9. Si tel est votre cas, et que vous avez sauté ce projet :

1. Vous devez compléter le projet sur lequel vous êtes actuellement.
2. Une fois votre projet actuel terminé, vous passez directement par la suite à ce projet.
3. Une fois ce projet terminé, vous complétez les projets restants dans le bon ordre.

Par exemple : Si vous êtes actuellement sur le projet 10 -> vous complétez le projet 10 -> vous passez au projet 9 -> puis passez au projet 11 -> suivi du projet 12.

Avant de démarrer votre travail sur ce projet, nous vous conseillons fortement de :

    Lire le scénario en entier, chaque section du projet ainsi que les documents fournis.
    Vous appuyer sur le guide des étapes clés. Il contient des recommandations indispensables et des ressources pour organiser votre travail.
    Préparer une liste de questions pour votre première session de mentorat.

Bannière scénario

Vous êtes administrateur système et réseau depuis 1 an dans le studio de jeux vidéo Barzini. 

L’entreprise travaille actuellement sur un gros projet : la sortie d’un nouveau jeu vidéo de gestion multiplateforme. 

Composé actuellement de 30 collaborateurs, Barzini doit donc accueillir 8 nouveaux arrivants.

La structure, dont une partie des collaborateurs travaille à distance, a un parc existant composé de pc portables et fixes sous Windows et sous Linux (Ubuntu) qui doit évoluer.

 

Bannière de l'entreprise Barzini

Le développement du nouveau jeu nécessite le changement des cartes graphiques des développeurs, des développeurs shaders et des graphistes. 

Vous décidez donc de mettre en place le cycle de vie du matériel et vous réfléchissez à une solution vous permettant de gérer l'ensemble de votre matériel utilisateur et de tout inventorier sur le cloud.
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Mission - Détails

Vous êtes en pleine réflexion un crayon la main quand Basile, votre collègue administrateur réseau senior, passe la tête par la porte :  

Basile : 

    - Hello ! Tu viens prendre un café ?

Vous : 

    - Attends… j’ai besoin de réfléchir… je te rejoins !

    - Tu as l’air embêté ! Qu’est-ce qui se passe ?

    - Tu as 5 minutes ? Je travaille sur le projet de gestion du parc.

    - Ah, oui ! La solution cloud de gestion unifiée des terminaux, c’est ça ?

    - Tout à fait !

    - Bah, viens prendre un café, tu me présenteras ce que tu envisages et on regardera ensemble ! Si je peux t’aider, c’est avec plaisir !

    - Super, merci !

 

Vous suivez Basile à la machine à café.

 

Quelques minutes plus tard

Suite à votre discussion, Basile vous fait un retour détaillé par mail.

De : Basile

À : moi

Objet : mise en place de la solution

Hello, 

 

Je pensais à plusieurs choses :  

 

    Il faudra respecter la politique de sécurité en pièce jointe, ainsi que l’AGDLP.
    Il nous faudra créer une plateforme de test avec des VM pour tester la remontée des agents sur les équipements afin qu'ils apparaissent bien sur la plateforme. Et on poussera les mises à jour nécessaires ! Est-ce que tu peux installer une VM sous Linux et une sous Windows ? Je sais que les développeurs utilisent les dernières versions d’Ubuntu LTS. Voici l’organigramme de l’entreprise avec le matériel de chaque salarié.
    Pour l’outil, je te conseille GLPI pour la gestion du parc et Ansible pour la gestion de mises à jour et le déploiement. 
    Dernière chose : il va falloir que tu intègres un outil d’accessibilité pour la vérification du contraste des couleurs. Pour l’outil, je suggère Kontrast sous Linux et Colour Contrast Analyzer sous Windows. 

 

Quand tu auras réalisé ta plateforme de tests, n'hésite pas à : 

    Automatiser les montages des partages de fichiers via des scripts Powershell et Bash pour les montages automatiques de partage de fichiers.
    Réaliser une capture d’écran des montages sous Windows/Linux.
    Exporter depuis GLPI :
        la liste des utilisateurs et groupes de l’annuaire au format texte ou CSV ;
        la liste des périphériques intégrée à GLPI, au format CSV
    Réaliser deux captures d’écran des rapports Ansible:
        rapport montrant la bonne exécution de la gestion des mises à jour 
        rapport montrant de déploiement des outils d’accessibilité (Kontrast et Colour Contrast Analyzer (CCA)).

 

Tant que j’y pense, il faudra que je demande aux techniciens de faire le changement de carte graphique sur les postes fixes, car le nouveau projet devra être compatible 4K et ray tracing. Est-ce que tu peux regarder quelles cartes prendre et mettre à jour le référentiel du parc en pièce jointe ? Et ça serait vraiment pas mal d’indiquer les composants qui s’approchent à date de fin de vie et de prévoir des recommandations de renouvellement (pour les ordinateurs fixes comme portables).

 

Avant de présenter le projet au directeur, montre-moi ton environnement de test afin qu’on vérifie si les choix techniques et d’architecture répondent bien au besoin et respectent la politique de sécurité.

 

Bon courage et à demain !

Basile

Administrateur systèmes et réseaux Studio Barzini

Pièces jointes :

    Politique de sécurité
    Referentiel parc Barzini

 

Vous êtes prêt ? 

 

Votre mission démarre ici : 
- Coupez dès à présent toutes les sources de distraction.
- Évitez les situations de multi-tâches.
- Préparez votre environnement de travail (onglet, documents, raccourcis...) et commencez la maquette technique.

 

Bon courage !
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Livrables et soutenance

Livrables 

    Scripts de montages automatiques des partages de fichiers :
    a. Powershell (pour les PC Windows) ;
    b. Bash (pour les PC sous Linux).
    Captures d’écran des montages sous Windows/Linux au format PDF.
    Exports :
    a. des utilisateurs et groupes de l’annuaire au format CSV ;
    b. de la liste des périphériques intégrée à GLPI au format CSV.
    Captures d’écran des rapports Ansible au format PDF :
    a. Déploiement des mises à jour ;
    b. Déploiement des outils d’accessibilité : c. Kontrast sous Linuxd. Colour Contrast Analyzer (CCA) sous Windows.
    Référentiel du parc mis à jour au format Excel ou Gsheet.

  

Pour faciliter votre passage devant le jury, déposez sur la plateforme, dans un dossier zip nommé “Titre_du_projet_nom_prénom”, tous les livrables du projet comme suit : Nom_Prénom_n° du livrable_nom du livrable__date de démarrage du projet. Cela donnera :  

    Nom_Prénom_1_script_mmaaaa
    Nom_Prénom_2_capture ecran_mmaaaa
    Nom_Prénom_3_exports_mmaaaa

Par exemple, le premier livrable peut être nommé comme suit : Dupont_Jean_1_scripts_012023

 

Soutenance

Durant la présentation orale, l’évaluateur interprétera le rôle de Basile. La soutenance est structurée de la manière suivante :

    Présentation des livrables (15 minutes) 
        Vous ferez la démonstration :
            du bon fonctionnement de votre plateforme de test ;
            du bon fonctionnement de vos scripts d’automatisation ;
            du bon fonctionnement de vos exécutions Ansible, démontrant : 
                La gestion des mises à jour
                Le déploiement de l’outil oculaire
        Vous présenterez vos exports et votre référentiel du parc mis à jour.

    Discussion (10 minutes) 
        L’évaluateur jouera le rôle de Basile. Il vous challengera sur les points suivants :
            les différentes étapes et méthodologies que vous avez suivies ;
            la qualité de vos scripts et de vos exports ;
            l'inventaire du référentiel et la compréhension du document de politique de sécurité ; 
            vos propositions de solutions de renouvellement du parc informatique et leur cohérence avec le besoin du métier.
            les choix techniques et fonctionnels que vous avez faits pour la gestion de la configuration du parc avec Ansible

    Debrief (5 minutes)
        À la fin de la soutenance, l'évaluateur arrêtera de jouer le rôle de Basile pour vous permettre de débriefer ensemble.

 

Votre présentation devrait durer 15 minutes (+/- 5 minutes). Puisque le respect des durées des présentations est important en milieu professionnel, les présentations en dessous de 10 minutes ou au-dessus de 20 minutes peuvent être refusées.
