---
name: git-workflow
description: "À utiliser quand on travaille avec Git ou GitHub : branches, commits, pull requests, merges, rebases, conflits, releases, relecture de diffs, ou préparation de changements pour approbation avant de pousser."
category: dev
---

# Travail avec Git

## Quand l'utiliser
- Pour tout changement de code, de site ou de document qui se trouve dans un dépôt, de la branche jusqu'au merge.
- Quand il faut un commit, une Pull Request, une relecture de changements ou une release de version.
- Quand il y a un conflit, une branche bloquée ou une crainte qu'un changement écrase le travail d'un autre.
- Pas comme substitut à une sauvegarde de fichiers qui ne sont pas dans un dépôt.

## Informations à verrouiller avant de commencer
- Quel dépôt, quelle branche de base, et quel est l'objectif du changement en une phrase.
- S'il est permis de pousser, d'ouvrir une PR et de merger, ou seulement de préparer en local.
- Les règles du projet : conventions de commit, tests obligatoires, qui approuve un merge.
- S'il y a des changements locaux d'autres personnes auxquels il ne faut pas toucher.

## Étapes
1. Vérifiez l'état : branche actuelle, changements non commités et état par rapport au remote.
2. Mettez à jour la branche de base avant de commencer, sans écraser le travail local.
3. Ouvrez une branche dédiée au nom clair : type et objectif, par exemple fix/login-redirect.
4. Faites des changements petits et ciblés ; chaque commit raconte une seule histoire.
5. Vérifiez le diff avant le commit : pas de fichiers étrangers, de secrets ni de changements de format massifs.
6. Écrivez un message de commit clair : ce qui a changé et pourquoi, pas seulement « mise à jour ».
7. Lancez les tests, le lint et le build comme le projet l'exige, et consignez le résultat.
8. Ne poussez qu'après approbation explicite, sauf si une autorisation permanente a été donnée pour cette tâche.
9. Ouvrez une PR avec une description : objectif, changements, comment cela a été testé, captures s'il y a une interface.
10. Traitez les remarques de relecture par des commits supplémentaires, pas par une réécriture silencieuse de l'historique.
11. Les conflits se résolvent en comprenant les deux côtés, pas en choisissant un camp à l'aveugle.
12. Après le merge : assurez-vous que la base est à jour et ne supprimez la branche qu'avec approbation.

## Règles de push et de merge
- On ne pousse pas sans approbation ; une approbation de commit n'est pas une approbation de push ou de merge.
- Pas de force-push sur une branche partagée ; force-push uniquement sur une branche personnelle et avec approbation.
- On ne merge pas sa propre PR sans relecture quand le projet exige une relecture.
- On ne commite pas de secrets : clés, mots de passe et fichiers d'environnement restent hors du dépôt.
- Si un secret entre dans l'historique, on arrête, on signale et on remplace le secret ; la suppression ne suffit pas.

## Règles d'or
- Vérification avant livraison : le diff a été lu, les tests ont tourné, le résultat est rapporté tel quel.
- Pas de bluff : un test qui n'a pas tourné est rapporté comme n'ayant pas tourné, avec la raison.
- Source primaire : l'état du dépôt lui-même, pas le souvenir de ce qui devrait s'y trouver.
- On ne supprime pas et on ne réécrit pas le travail des autres sans approbation explicite.
- Un changement hors du périmètre de la tâche reste dehors, même s'il est « au passage ».
- Toute action irréversible s'arrête pour approbation : suppression de branche, reset, réécriture de l'historique.

## Ce qui compte comme terminé
- Le changement est sur la bonne branche, en commits lisibles, sans fichiers ni secrets superflus.
- Les tests pertinents ont tourné et sont passés, ou l'échec est rapporté avec sa sortie.
- La PR décrit l'objectif, les changements et les tests, et attend une approbation si nécessaire.
- Il est clair ce qui a été poussé, ce qui reste local et ce qui attend la décision de l'utilisateur.
- Il y a un rapport de clôture : ce qui a été fait, ce qui n'a pas été poussé ni envoyé, et comment cela a été vérifié.

## Pièges
- Travailler directement sur main par habitude puis découvrir qu'il n'y a pas de retour propre.
- Un énorme commit avec dix changements qu'on ne peut ni relire ni annuler partiellement.
- Commiter un fichier d'environnement ou une clé parce que « c'est déjà là ».
- Résoudre un conflit en choisissant « le nôtre » sans lire ce que l'autre côté a changé.
- Pousser pour « sauvegarder » puis découvrir que cela a publié un changement inachevé.
- Supposer que les tests sont passés parce qu'ils sont passés hier sur un autre code.

## Rapport de clôture
- Ce qui a été fait : branche, commits, PR et état du merge.
- Ce qui n'a pas été envoyé : ce qui reste local et ce qui attend une approbation de push ou de merge.
- Comment cela a été vérifié : diff lu, tests lancés et leurs résultats.
