---
name: play-privacy-data-safety
description: Écrire et maintenir une politique de confidentialité et les déclarations Data safety de Google Play pour un jeu Frostig, couvrant identifiant publicitaire, pseudo et scores, hébergement Netlify, et mise à jour des déclarations dans la même version qu'une fonctionnalité. À utiliser lors de la préparation d'une soumission au store, de l'ajout de publicités ou classements, ou de l'audit de collecte de données.
category: games
---
# Politique de confidentialité et Data safety

## Quand l'utiliser
- Avant premier envoi à Google Play, quand une adresse de politique publique est requise.
- À chaque version qui ajoute publicités, tableau des scores, analytique ou toute collecte de données.
- Quand on vérifie que les déclarations dans le store correspondent à ce que l'app fait réellement.

## Principe central
- La déclaration décrit la réalité, pas l'intention. D'abord on vérifie ce qui est collecté, ensuite on écrit.
- Mise à jour de politique et Data safety entre dans la même version que la fonctionnalité qui l'exige.
- Si on n'est pas sûr de ce qu'un SDK collecte — on vérifie la documentation officielle. On ne devine pas et on ne bluffe pas.

## Cartographie des données avant écriture
1. Liste chaque source de données : le jeu lui-même, SDK publicitaire, serveur de scores, stockage local.
2. Pour chaque source : quelle donnée, pourquoi, si elle sort de l'appareil, vers qui, et combien de temps conservée.
3. Identifiant publicitaire : collecté par le SDK publicitaire pour publicité et mesure — on le déclare.
4. Pseudo et scores : envoyés au serveur du tableau et affichés publiquement — on les déclare.
5. Progression, pièces et succès locaux uniquement : ne sortent pas de l'appareil, on l'indique.
6. Vérifie les autorisations dans le manifeste ; une autorisation inutile est retirée, pas expliquée.

## Écriture de la politique
- Page publique simple, en hébreu et en anglais, accessible sans connexion.
- Hébergement sur Netlify comme site statique séparé pour chaque jeu, avec adresse stable qui ne change pas.
- Structure claire : qui nous sommes, ce qui est collecté, pourquoi, partage avec des tiers, conservation, droits, contact.
- Noms de fournisseurs pertinents (publicités, hébergement) sans identifiants de compte ni clés.
- Date de dernière mise à jour en haut de la page, et sa mise à jour à chaque changement substantiel.
- Langage simple d'être humain, pas texte juridique copié qui ne correspond pas au jeu.

## Remplissage Data safety dans la console
1. Réponds selon la cartographie : collecte, partage, objectif, obligatoire ou choix, chiffrement en transit.
2. Identifiant publicitaire marqué comme collecté et partagé à des fins publicitaires, comme le SDK fait réellement.
3. Pseudo et scores marqués comme activité dans le jeu/contenu utilisateur, si le tableau est actif dans la version.
4. Demande de suppression de données : voie de contact claire, et traitement réel des demandes qui arrivent.
5. Compare le formulaire à la politique écrite ligne contre ligne ; une contradiction est un bug.
6. Garde capture ou enregistrement des déclarations envoyées avec chaque version.

## Calendrier avec les versions
- Une nouvelle fonctionnalité qui collecte une donnée ne sort pas sans politique et formulaire mis à jour dans le même envoi.
- Retrait d'une fonctionnalité met aussi à jour les déclarations ; on ne laisse pas une collecte qui n'existe plus.
- Changement de SDK publicitaire exige une nouvelle vérification de cartographie, même si le code n'a pas changé.
- Avant envoi en revue on passe une checklist : politique en direct, lien correct, formulaire correspondant.

## Règles d'or
- Pas de bluff dans les déclarations : ce qui n'a pas été vérifié n'est pas déclaré, et ce qui est collecté n'est pas caché.
- Vérification de bout en bout avant livraison : le lien s'ouvre publiquement, sans connexion, sur mobile et ordinateur.
- Publication d'une nouvelle politique ou changement de déclarations — avec approbation ponctuelle de Noam.
- Sans détails personnels inutiles dans la politique : coordonnées professionnelles uniquement.
- Après 17:00, ce qui n'est pas urgent est reporté à demain.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment vérifié.

## Ce qui compte comme terminé (vérification)
- Adresse de la politique en direct et publique, en hébreu et en anglais, avec date de mise à jour correcte.
- La cartographie couvre publicités, pseudo et scores, et chaque SDK dans le pack.
- Formulaire Data safety correspond à la politique et à la cartographie, sans contradictions.
- Le lien dans la console et la page du store pointe vers la bonne adresse pour le bon jeu.

## Pièges
- Déclaration « rien n'est collecté » quand il y a un SDK publicitaire avec identifiant publicitaire.
- Politique d'un jeu liée à un autre jeu avec des fonctionnalités différentes.
- Mise à jour de fonctionnalité dans une version et déclarations « dans la prochaine version » — écart qui invite au rejet.
- Lien de politique qui exige une connexion ou casse après changement d'hébergement.
- Promesse de suppression ou de non-partage que le système ne tient pas réellement.
- Copie d'une politique générique avec clauses sur des données que le jeu ne collecte pas du tout.
