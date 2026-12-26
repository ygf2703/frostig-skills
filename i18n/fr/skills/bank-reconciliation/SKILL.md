---
name: bank-reconciliation
description: Rapprocher un relevé bancaire avec les livres.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill quand l'utilisateur veut rapprocher un relevé bancaire avec les transactions enregistrées pour une période.

Entrées à collecter : l'export bancaire et l'export des livres pour la même période, avec dates, montants et descriptions.

Processus :
1. Rapproche par montant et fenêtre de date de 3 jours, puis par description. Marque chaque rapprochement un à un.
2. Liste : dans la banque seulement, dans les livres seulement, et doublons soupçonnés.
3. Pour chaque ligne non rapprochée, suggère la cause probable (délai, frais, paiement divisé, enregistrement manquant) comme hypothèse.
4. Calcule la différence entre les deux soldes de clôture et montre que les éléments non rapprochés l'expliquent, ou de combien ils ne l'expliquent pas.

Sortie : trois listes de lignes non rapprochées et un pont de solde de clôture.

Limites : ne crée ni ne supprime d'écritures. Les suggestions sont à approuver par le comptable.

Avant de présenter, vérifie : l'arithmétique du pont est montrée et chaque ligne non rapprochée apparaît exactement une fois.

Exemple - un mois avec 112 lignes bancaires : 104 rapprochées, 5 dans la banque seulement (frais, un paiement pas encore enregistré), 2 dans les livres seulement, 1 doublon ; le pont laisse 0,00 inexpliqué.
