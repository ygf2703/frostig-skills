---
name: multiplayer-leaderboard
description: Ajoutez un multijoueur sans connexion et des classements à un jeu Frostig — identité par pseudo, backend Netlify Functions plus Blobs, classements globaux hebdomadaires et de tous les temps, liens de défi entre amis, et échec réseau silencieux. À utiliser quand on ajoute des scores, des classements ou des fonctions de défi entre amis sans comptes.
category: games
---
# Multijoueur et classement sans connexion

## Quand l'utiliser
- Quand on ajoute un classement global, un défi entre amis ou une comparaison de scores à un jeu.
- Quand il faut de la compétition sans comptes, sans mots de passe et sans friction à l'entrée.
- Quand le jeu vit comme un fichier unique et a besoin d'un petit serveur bon marché derrière lui.

## Principes
- Sans connexion : le joueur choisit un pseudo une fois, et il est conservé sur l'appareil.
- Le jeu est complet et fonctionne hors ligne ; le réseau ajoute de la compétition, il ne bloque pas le jeu.
- Échec réseau silencieux : pas d'erreurs, pas de spinner éternel, pas de perte de progression.
- On collecte un minimum de données : pseudo et résultat. Pas d'e-mail, pas de vrai nom, pas de localisation.

## Étapes
1. Définissez ce qui est classé : score, temps, niveau maximal ou série — un indicateur clair par classement.
2. Construisez un petit serveur en Netlify Functions avec un stockage en Netlify Blobs.
3. Endpoint d'envoi de résultat : pseudo, score, horodatage et identifiant de jeu.
4. Endpoint de lecture du classement : leaders hebdomadaires et leaders de tous les temps.
5. La semaine se réinitialise selon une semaine calendaire fixe, et le tous-les-temps est conservé séparément.
6. Validation côté serveur : limites de score raisonnables, longueur du pseudo, filtrage basique du langage offensant.
7. Limitation de débit simple contre les inondations, sans punir un joueur normal.
8. Dans le jeu : écran de pseudo unique, avec possibilité de changer de pseudo dans les paramètres.
9. Envoi du résultat à la fin d'une partie uniquement, en arrière-plan, sans arrêter l'écran de résultat.
10. Affichage du classement avec mise en évidence de la ligne du joueur et de sa position, même s'il n'est pas dans le top dix.
11. Défi entre amis : un lien qui encode le score/les étapes du défi, s'ouvre directement sur le jeu face à la cible.
12. À la fin d'un défi, affichez une comparaison claire : le vôtre contre celui de l'ami, et un bouton de défi retour.

## Pseudo et identité
- Pseudo libre avec limite de longueur et de caractères, conservé localement et modifiable.
- Pas de mot de passe et pas de récupération de compte — expliquez-le simplement si on vous le demande.
- Le même pseudo peut apparaître chez plusieurs joueurs ; c'est acceptable dans un jeu léger.
- N'affichez pas d'identifiant d'appareil ni de donnée personnelle dans le classement public.

## Échec réseau silencieux
- Un envoi qui échoue est conservé dans une file locale et renvoyé à la prochaine occasion.
- Un classement qui ne se charge pas affiche le dernier classement conservé, ou un court message calme.
- Timeout court pour chaque requête ; le jeu n'attend jamais le réseau pour continuer.
- Testez explicitement : mode avion, serveur désactivé, réponse corrompue.

## Vie privée et déclarations
- Le pseudo et les résultats sont des données collectées — mettez à jour la politique de confidentialité et Data safety.
- La mise à jour entre dans la même version que la fonctionnalité, pas « plus tard ».
- N'ajoutez ni suivi, ni analytique, ni identifiants sans validation ponctuelle de Noam.

## Règles d'or
- Vérification de bout en bout avant livraison : envoi, lecture, réinitialisation hebdomadaire, défi entre amis.
- Pas d'invention : si le serveur n'a pas été testé en direct, dites-le explicitement.
- Publication sur un serveur en direct ou changement de structure de données — uniquement avec la validation ponctuelle de Noam.
- Pas de rouge dans le design du classement et du défi, sauf les logos clients tels quels.
- Après 17:00, ce qui n'est pas urgent est reporté à demain.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment cela a été vérifié.

## Ce qui compte comme terminé (vérification)
- Un résultat est envoyé et apparaît dans le classement hebdomadaire et le classement de tous les temps.
- Un lien de défi s'ouvre sur un autre appareil et affiche correctement la cible de l'ami.
- Sans réseau, le jeu fonctionne, et le résultat est envoyé quand le réseau revient.
- Un score aberrant ou un pseudo offensant sont rejetés côté serveur.
- La politique de confidentialité et Data safety sont à jour pour la fonctionnalité.

## Pièges
- Confiance totale dans le client : un score falsifié inonde le classement dès le premier jour.
- Réinitialisation hebdomadaire selon l'horloge de l'appareil au lieu d'un temps serveur uniforme.
- Un classement qui n'affiche que le top dix et le joueur ne se trouve pas — motivation morte.
- Un lien de défi long ou cassé à la copie vers WhatsApp.
- Une erreur réseau qui bloque l'écran de résultat ou efface la progression.
- Collecte de données au-delà du pseudo et du résultat sans déclaration appropriée.
