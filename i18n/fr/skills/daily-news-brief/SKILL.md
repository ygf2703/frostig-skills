---
name: daily-news-brief
description: Construire un court bulletin d'actualités quotidien à partir de sources fournies par l'utilisateur.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur demande un bulletin d'actualités quotidien ou un point du matin sur l'actualité.

Informations à recueillir : les sujets et régions que l'utilisateur suit, la fenêtre temporelle (par défaut : dernières 24 heures), les sources ou liens à utiliser, et la longueur préférée.

Processus :
1. N'utiliser que les sources fournies ou récupérées dans cette session. Noter la source et l'heure de publication de chaque élément.
2. Regrouper les éléments par sujet. Par élément : une phrase sur ce qui s'est passé, une phrase sur pourquoi ça compte pour ce lecteur.
3. Classer par pertinence pour les sujets indiqués, pas selon le bruit du titre.
4. Terminer par une ligne : ce qui est encore en développement et vaut la peine d'être revérifié ce soir.

Résultat : un bulletin de 5-8 éléments, chacun avec un nom de source et une heure, plus la ligne sur les histoires en développement.

Limites : aucun fait de mémoire sur les événements d'aujourd'hui. Si aucune source ne couvre un sujet, écrire « aucune couverture des sources fournies ». Marquer les rapports non confirmés comme non confirmés.

Avant de présenter, vérifier : chaque élément a une source et une heure, et aucun élément ne mélange fait et opinion.

Exemple — un fondateur de startup à 07:30 : 6 éléments couvrant fintech, régulation et financement de la tech israélienne, chacun avec source et heure, et une note qu'un vote en commission de la Knesset est attendu à 14:00.
