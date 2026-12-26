---
name: rhythm-game-from-tracks
description: À utiliser lors de la construction ou de l'extension d'un jeu de rythme à partir des propres morceaux d'un artiste — regrouper les morceaux en mondes par un thème commun, niveaux de difficulté, de vitesse et de longueur, un chemin ramifié avec des routes de défi et de soulagement, et afficher le nom du morceau à la fin du niveau. Se déclenche sur rhythm game, משחק קצב, עולמות, רמות קושי, שביל, טראקים למשחק.
category: games
---
# Jeu de rythme à partir des morceaux de l'artiste

## Quand l'utiliser
- Construction d'un jeu de rythme où chaque niveau est un vrai morceau de l'artiste.
- Ajout de morceaux, de mondes ou de niveaux à un jeu de rythme existant.
- Équilibrage de la difficulté, de la vitesse et de la longueur des niveaux après un test de jeu.
- Planification d'un chemin de progression avec des ramifications de défi et de soulagement.

## Le principe des mondes
- Un monde regroupe des morceaux par un dénominateur commun clair : ambiance, énergie ou thème.
- Le dénominateur commun est dit dans le nom du monde et son visuel, pas seulement dans une liste interne.
- Dans un monde, il y a un ordre croissant : ouverture accessible, milieu qui chauffe, fin en apogée.
- Un morceau qui ne convient à aucun monde attend son propre monde ; on ne le force pas.
- Le nombre de morceaux dans un monde est fixe et connu à l'avance, pour que le chemin soit lisible.

## Étapes
1. Lister tous les morceaux disponibles avec BPM, durée, énergie et thème.
2. Regrouper en mondes par dénominateur commun, et présenter le regroupement pour approbation avant construction.
3. Pour chaque morceau, définir un niveau de difficulté : densité des notes, vitesse et longueur du niveau.
4. Construire une carte de rythme (beatmap) à partir du vrai morceau, pas d'un rythme estimé.
5. Vérifier la synchronisation : les notes tombent sur le beat, sans dérive qui s'accumule au long du niveau.
6. Dessiner un chemin de progression : un nœud pour chaque niveau, une connexion claire au niveau suivant.
7. Ajouter des ramifications : une route de défi dure et gratifiante, et une route de soulagement accessible.
8. S'assurer que les deux routes convergent de nouveau vers le chemin principal sans impasse.
9. À la fin de chaque niveau, afficher un écran de résultat avec le nom exact du morceau et le nom de l'artiste.
10. Ajouter un lien d'écoute vers le morceau complet depuis l'écran de fin, si approuvé.
11. Jouer chaque niveau de bout en bout sur un vrai appareil, pas seulement dans un émulateur.
12. Régler la difficulté selon le test : un niveau où l'on perd toujours n'est pas « stimulant », il est cassé.
13. Présenter une version pour test avec une liste de changements, et obtenir une approbation avant publication.
14. Rapporter la clôture : ce qui a été construit, ce qui a été testé, ce qui attend et ce qui n'a pas été publié.

## Difficulté, vitesse et longueur
- La difficulté monte progressivement dans un monde et entre les mondes ; sans saut brusque.
- La vitesse des notes est dérivée du BPM et du niveau, et affichée au joueur avant un niveau.
- La longueur d'un niveau est adaptée au mobile : un passage fort du morceau, pas nécessairement tout.
- Un niveau long et rapide à la fois est réservé aux apogées de monde ou à la route de défi.
- Un échec répété au même point signale un problème de carte, pas un problème de joueur.

## Règles d'or
- Les morceaux sont les vrais morceaux de l'artiste ; le vrai actif, c'est le support, pas une musique de fond de substitution.
- On ne touche pas au logo de l'artiste, et le nom du morceau à la fin est exact lettre par lettre.
- Approbation avant publication d'une version, avant changement de mondes et avant ajout de contenu payant.
- Vérification avant livraison : on joue chaque niveau jusqu'à la fin sur un vrai appareil.
- Pas de bluff : on ne promet pas téléchargements, note ou revenus du jeu.
- Pas de rouge dans les designs du tout ; l'échec est marqué par une autre couleur et un texte clair.
- Couleurs d'équipes quand c'est pertinent : jaune pour le Maccabi Tel Aviv, bleu pour le Maccabi Kfar Saba.

## Ce qui compte comme terminé (vérification)
- Chaque niveau se charge, joue en synchronisation, se termine et affiche le bon nom de morceau.
- Le chemin est lisible : il est clair ce qui est ouvert, ce qui est verrouillé et comment on progresse.
- Les ramifications de défi et de soulagement fonctionnent et convergent sans blocage.
- La difficulté a été testée en jeu réel, pas seulement en chiffres dans un tableau.
- Rapport de clôture envoyé : ce qui a été fait, ce qui n'a pas été publié, et comment vérifié.

## Pièges
- Une carte de rythme construite à partir d'une seule écoute ; on vérifie la synchronisation aussi à la fin du niveau.
- Un monde sans vrai dénominateur commun donne l'impression d'une liste de chansons aléatoire.
- Une route de soulagement qui donne l'impression d'une punition ou d'une version inférieure ; c'est une voie légitime.
- Un nom de morceau erroné sur l'écran de fin nuit exactement à l'exposition que le jeu est censé donner.
- Un premier niveau trop dur brûle les joueurs avant qu'ils aient entendu le deuxième morceau.
- Un audio qui se charge lentement sur mobile et commence avant que les notes soient prêtes.
- Une mise à jour qui réinitialise la progression des joueurs sans avertissement et sans sauvegarde.

## Maintenance et extension
- Un nouveau morceau entre dans un monde existant uniquement s'il partage son dénominateur commun.
- Changer une carte de rythme après publication exige de vérifier les records et classements existants.
- Un nouveau monde est présenté sur la carte du chemin avant d'être ouvert aux joueurs.
- Chaque extension est testée aussi bien sur un nouveau joueur que sur une progression sauvegardée existante.
