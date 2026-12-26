---
name: build-html5-game
description: Construire un jeu HTML5 hébreu RTL en un seul fichier avec sentier de niveaux, chapitres, modes, succès, pièces, et vérification headless. À utiliser lors de la création ou de l'extension d'un jeu navigateur/mobile Frostig, du prototypage d'une boucle de jeu, ou de la préparation d'un jeu pour emballage WebView.
category: games
---
# Construire un jeu HTML5 en un seul fichier

## Quand l'utiliser
- Quand Noam demande un nouveau jeu, de nouveaux niveaux, un mode de jeu ou une amélioration d'un jeu existant.
- Quand il faut une présentation en direct pour retour avant emballage pour le store — d'abord on joue, ensuite on emballe.
- Quand le jeu est destiné à une enveloppe WebView sur Android, et doit donc fonctionner sans serveur et sans dépendances réseau.

## Principe de structure
- Un seul fichier `index.html` : HTML, CSS et JavaScript dans le même fichier.
- Sans bibliothèques externes et sans appels réseau pour le cœur du jeu.
- Les ressources réelles jointes (musique, logo, images) sont le matériau lui-même — on ne les remplace pas par des graphismes générés.
- Si une ressource manque ou est faible, on le dit à l'avance et on demande un meilleur matériau. Pas de bluff de substitut.
- Hébreu complet, `dir="rtl"`, police système lisible, chiffres et minuteurs en LTR ponctuel quand nécessaire.

## Étapes
1. Définis la boucle en une phrase : ce que le joueur fait, ce qui gagne, ce qui perd, ce qu'on reçoit.
2. Esquisse la structure de progression : sentier de niveaux sinueux, chapitres/mondes, boss tous les quelques niveaux.
3. Fixe une courbe de difficulté numérique à l'avance (temps de réaction, longueur de manche, quantité d'éléments) du facile au difficile.
4. Construis les écrans : accueil, sentier, jeu, résultat, succès, réglages. Une navigation claire, sans impasse.
5. Ajoute des modes complémentaires seulement après que le cœur fonctionne : jeu rapide, défi quotidien, duel.
6. Sauvegarde la progression dans `localStorage` avec une clé de version, pour qu'une mise à jour n'efface pas les joueurs.
7. Pièces : gagnées dans le jeu, dépensées en indice/continuation/cosmétique. Sans économie qui pousse vers les publicités.
8. Succès : 10–15, mesurables, certains précoces pour encourager et certains rares. Toast court, ne bloque pas le jeu.
9. Son et vibration : WebAudio procédural et `navigator.vibrate`, avec bouton de sourdine sauvegardé.
10. Mobile d'abord : grand tactile, `viewport` correct, prévention défilement/zoom pendant le jeu, test en largeur étroite.
11. Design propre et simple, le message au centre. Pas de rouge dans les designs — sauf logos clients tels quels.
12. Prépare des hooks pour publicités et tableau des scores, mais le jeu doit fonctionner pleinement sans eux.

## Contenu et difficulté
- Chaque niveau est vérifié solvable dans le temps alloué, pas seulement « semble raisonnable ».
- Un minuteur trop court tue le plaisir : calibre face à un vrai joueur, pas face au développeur.
- Contenu répété marqué et recyclé intelligemment ; si le stock est petit, on le dit explicitement.
- Nom, logo et musique de l'artiste/de la marque restent comme Noam les a fixés, sans « améliorations » de ta propre initiative.

## Vérification headless avant livraison
- Lance des tests automatisés (par exemple Playwright) sur le fichier lui-même, pas sur une copie.
- Couvre : chargement sans erreurs console, démarrage de niveau, victoire, défaite, sauvegarde de progression.
- Couvre : ouverture de niveau verrouillé interdite, succès s'ouvre une fois, pièces ne descendent pas sous zéro.
- Couvre : défi quotidien change selon la date, et mode rapide ne modifie pas la progression du sentier.
- Capture des écrans en largeur mobile et vérifie à l'œil : chevauchements, texte coupé, boutons hors écran.
- Ce qui n'a pas été testé sur un vrai appareil (sensation de rythme, son, vibration) — indiqué comme non vérifié dans le rapport.

## Règles d'or
- Vérification de bout en bout avant livraison : on ne livre pas « prêt à tester » sans avoir joué soi-même.
- Pas de bluff : si quelque chose ne fonctionne pas ou manque, on le dit à l'avance et on demande ce qui manque.
- Publication d'une présentation en direct ou envoi à l'extérieur — uniquement après approbation ponctuelle de Noam.
- Après 17:00, ce qui n'est pas urgent est reporté à demain.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment cela a été vérifié.

## Ce qui compte comme terminé (vérification)
- Le fichier se charge proprement, tous les écrans sont accessibles, et on peut compléter un niveau du début à la fin.
- Progression, pièces et succès survivent à un rafraîchissement de page.
- Tous les tests headless passent, et le résultat est joint au rapport en chiffres.
- Noam a joué dans la présentation et donné un retour, ou il est indiqué explicitement que le retour est encore en attente.

## Pièges
- Sentier de niveaux beau mais illisible : le joueur ne comprend pas ce qui est ouvert et ce qui est verrouillé.
- Difficulté qui saute brutalement au milieu d'un chapitre et cause l'abandon.
- Sauvegarde sans version : une mise à jour de structure casse la progression des joueurs existants.
- Dépendance réseau ou police externe qui casse dans WebView sans connexion.
- Animations lourdes qui ralentissent les appareils faibles — teste les performances, pas seulement la beauté.
- Ajouter des modes avant que la boucle centrale soit amusante ; un mode supplémentaire ne sauve pas un cœur ennuyeux.
