---
name: accountant-handoff-pack
description: Préparer un dossier de remise pour le comptable.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill quand l'utilisateur veut envoyer documents et résumé au comptable pour une période.

Entrées à collecter : la période, les dossiers de documents, la liste de dépenses catégorisées, et les questions ouvertes.

Processus :
1. Écris une note de couverture : période, ce qui est inclus, ce qui manque, et les questions ouvertes numérotées.
2. Construis un index des fichiers : nom, date, fournisseur, montant, type de document.
3. Marque quels documents sont des documents fiscaux officiels et lesquels ne sont que confirmations ou impressions.
4. Liste les questions où l'utilisateur a besoin de la décision du comptable.

Sortie : une note de couverture, un tableau d'index des fichiers et une liste de questions numérotées.

Limites : n'envoie rien. Produis le dossier pour relecture par l'utilisateur. N'inclus pas de documents hors de la période indiquée ni de données d'autres personnes.

Avant de présenter, vérifie : l'index correspond aux fichiers un à un et chaque question se suffit à elle-même.

Exemple - un dossier sept.-oct. : 31 documents, 2 sont des impressions d'e-mails plutôt que des PDF officiels, et 3 questions sur des frais de service étranger et une dépense partagée.
