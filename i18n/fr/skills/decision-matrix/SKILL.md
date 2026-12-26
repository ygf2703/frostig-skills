---
name: decision-matrix
description: Comparer des options face à des critères pondérés pour qu'une décision soit prise sur des raisons, pas sur l'humeur.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill quand l'utilisateur fait face à un choix entre deux options ou plus (embauche, fournisseur, outil, appartement, prix) et veut de l'aide pour décider.

Entrées à collecter : les options, les critères qui comptent, et toute contrainte dure (budget, délai, indispensables).

Processus :
1. Liste les critères avec l'utilisateur et pondère-les par importance (1-5). Demande ce qui compte le plus - les gens le savent rarement avant qu'on le leur demande.
2. Note chaque option sur chaque critère, avec une ligne de preuve par note.
3. Vérifie d'abord les contraintes dures - une option qui en échoue une est hors jeu quel que soit son score.
4. Présente le résultat pondéré, puis mets-le à l'épreuve : le gagnant change-t-il si le poids du critère principal bouge d'un ? Si oui, dis-le.

Sortie : la matrice, le gagnant avec son raisonnement, la note de sensibilité, et l'information unique qui renforcerait le plus la décision si collectée.

Limites : la matrice informe - l'utilisateur décide. Ne cache jamais une note que tu n'aimes pas. Si les données pour un critère manquent, marque-le « אין מידע » au lieu de deviner une note moyenne.

Avant de présenter, vérifie : chaque note a une raison d'une ligne, les contraintes dures ont été appliquées avant la notation, et les calculs tombent juste.

Exemple - choisir entre trois outils IA pour un cours universitaire : poids prix 5, support hébreu 4, fonctions admin 3. L'outil bon marché échoue à la contrainte dure (pas de SSO étudiant) et est hors jeu ; le gagnant gagne sur le support hébreu, et la note signale qu'une égalité apparaît si le poids du prix descend à 3.
