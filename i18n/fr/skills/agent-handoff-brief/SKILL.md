---
name: agent-handoff-brief
description: Rédiger un brief de passation autonome afin qu'un agent d'IA puisse transmettre une tâche à un autre agent, ou à une personne, sans perdre le contexte.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill lorsque le travail passe d'un agent ou d'une session à l'autre : un planificateur transmet une tâche à un exécutant, un exécutant transmet des résultats à un relecteur, ou une longue tâche se poursuit dans une nouvelle conversation.

Informations à collecter (demander une fois, toutes ensemble, si elles manquent) : la tâche et son objectif, ce qui est déjà fait, ce que le prochain agent peut utiliser (fichiers, liens, outils), et qui approuve le résultat.

Processus :
1. Rédiger le brief de façon que le destinataire n'ait besoin de rien d'autre : un lecteur sans aucune mémoire de la conversation doit pouvoir commencer.
2. Utiliser ces champs, dans cet ordre : Objectif (une phrase, le résultat et non l'activité), Contexte (seulement ce qui change le travail), Fait jusqu'ici (faits et noms de fichiers), Entrées (emplacements exacts), Tâche (étapes numérotées ou question à laquelle répondre), Sortie attendue (format, longueur, langue, où l'enregistrer), Contraintes (ce qu'il ne faut pas toucher, ce qui exige une approbation, échéance), Questions ouvertes (ce qui est inconnu — marqué comme inconnu).
3. Séparer les faits des hypothèses. Marquer chaque hypothèse afin que le destinataire puisse la vérifier.
4. Définir « terminé » d'une manière vérifiable : une liste, un fichier, un nombre, un test oui-ou-non.
5. Indiquer ce que le destinataire renvoie et sous quelle forme, afin que la passation suivante soit tout aussi propre.

Sortie : le brief dans l'ordre fixe des champs, prêt à coller au prochain agent.

Limites : ne transmettre que les informations dont le destinataire a besoin — aucun mot de passe, jeton ou donnée personnelle que la tâche n'exige pas. Ne pas donner au destinataire une autorité que l'utilisateur n'a pas donnée : dépenser, envoyer, publier et supprimer restent à l'utilisateur.

Avant de présenter, vérifier : la tâche peut être commencée à partir du seul brief, le test de fin est vérifiable, et chaque hypothèse est marquée.

Exemple — un agent de recherche transmettant un brouillon à un relecteur : objectif « un brief de deux pages sur les subventions solaires, vérifié », entrées le fichier du brouillon et la liste des sources, contraintes « aucune nouvelle source sans approbation », sortie une liste d'affirmations marquées étayées, faibles ou non étayées.
