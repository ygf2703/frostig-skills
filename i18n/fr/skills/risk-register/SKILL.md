---
name: risk-register
description: Construire ou mettre à jour un registre de risques de projet ou d'organisation — identifier les risques, noter probabilité et impact, assigner des responsables, des plans d'atténuation et de contingence, des déclencheurs et des dates de revue. À utiliser quand on demande les risques d'un projet, une évaluation des risques, ce qui pourrait mal tourner, un plan d'atténuation ou une revue des risques.
category: operations
---

# Registre de risques

## Quand l'utiliser
- Au début d'un projet, avant un lancement, ou quand quelque chose change substantiellement : fournisseur, budget, équipe, calendrier.
- Quand on demande « qu'est-ce qui pourrait mal tourner ? » et qu'on veut une réponse ordonnée, pas une liste d'inquiétudes.
- En revue périodique : mise à jour des notes, clôture des risques qui se sont réalisés ou sont passés.
- Pas pour la gestion d'incidents déjà survenus — pour cela il faut un rapport d'incident et une correction, pas un registre.

## Informations à recueillir avant de commencer
- Ce qu'est le projet/l'organisation, quel est son objectif, et ce qui compte comme échec aux yeux de la partie prenante.
- Jalons, dépendances externes, budget et calendrier tels qu'ils sont connus maintenant.
- Risques déjà soulevés en conversation, et qui sont les personnes qui en savent le plus sur chaque domaine.
- Si une information manque — marquer « inconnu » et demander, ne pas inventer de données pour remplir un tableau.

## Étapes
1. Identifier les risques par catégories : personnes, technologie, fournisseurs, budget, calendrier,
   réglementation/juridique, sécurité, réputation, dépendance à une seule personne.
2. Formuler chaque risque en phrase cause–événement–conséquence : « À cause de X, Y pourrait arriver, et alors Z ».
   Un risque formulé en un mot (« retards ») n'est pas gérable.
3. Noter la probabilité (1–5) et l'impact (1–5) séparément, avec une courte justification pour chaque note.
   La note totale est un produit, mais la justification compte plus que le chiffre.
4. Fixer un responsable pour chaque risque : une personne par nom/rôle, pas « l'équipe ».
5. Écrire deux réponses séparées : prévention (réduire probabilité/impact à l'avance)
   et plan de contingence (que faire si c'est quand même arrivé).
6. Définir un déclencheur : un signe mesurable qui annonce que le risque se réalise, et qui le vérifie et quand.
7. Fixer une date de prochaine revue pour chaque risque actif, selon le rythme de changement du projet.
8. Trier par note décroissante et présenter d'abord les cinq risques les plus élevés avec leurs réponses.

## Format du livrable
Tableau : identifiant | risque | catégorie | probabilité | impact | note | responsable |
prévention | plan de contingence | déclencheur | prochaine revue | statut.
Sous le tableau : trois lignes de résumé — le plus grand risque, ce qui exige une décision maintenant,
et quelle information manque pour noter avec confiance.

## Règles d'or
- Pas de bluff sur les notes : une note sans justification ou sans source est marquée comme estimation grossière.
- Un risque sans responsable et sans date de revue n'entre pas dans le registre — il entre dans la liste de questions.
- Ne pas mélanger risque et problème existant : ce qui est déjà arrivé se traite, ne se « surveille » pas.
- Ne pas envoyer le registre à l'extérieur sans l'approbation explicite de la partie prenante sur la formulation et les destinataires.
- Avant livraison, vérifier : chaque ligne complète, notes cohérentes, pas de doublons en formulation différente.

## Ce qui compte comme terminé
- Chaque risque formulé cause–événement–conséquence, noté avec justification, et avec un seul responsable.
- Chaque risque à note élevée a à la fois une prévention et un plan de contingence, pas seulement l'un des deux.
- Il y a un déclencheur mesurable et une date de revue, et le registre est trié pour que l'important soit en haut.
- Compte rendu de clôture : ce qui a été construit/mis à jour, ce qui n'a été envoyé à personne, et comment cela a été vérifié (par exemple
  contrôle d'exhaustivité des lignes et tri) — et ce qui reste ouvert en attente d'information ou de décision.

## Pièges
- Un registre de 60 risques que personne ne lit : mieux vaut 10 à 15 vrais avec des réponses.
- Tout noter « moyen » pour ne pas effrayer — cela annule l'outil de tri.
- Une prévention qui est en fait un vœu (« espérons que le fournisseur tiendra les délais ») au lieu d'une action avec une date.
- Oublier le risque de la personne unique : qui est le seul à savoir/détenir l'accès, et que se passe-t-il s'il disparaît.
- Un registre écrit une fois et jamais rouvert : sans revue programmée, c'est une décoration.
- Exposer des risques de sécurité/juridiques détaillés à des destinataires qui n'ont pas besoin de les voir.

## Exemple rapide
Risque : « À cause d'une dépendance à un fournisseur unique pour une pièce critique, un retard de deux semaines pourrait se produire,
et alors nous manquerons la date de lancement. » Probabilité 3, impact 5, note 15.
Responsable : chef de projet. Prévention : commande anticipée et fournisseur de secours approuvé à l'avance.
Contingence : lancement échelonné sans la pièce manquante. Déclencheur : confirmation d'expédition non arrivée à la date fixée.
Revue : hebdomadaire jusqu'à réception de la confirmation d'expédition.
