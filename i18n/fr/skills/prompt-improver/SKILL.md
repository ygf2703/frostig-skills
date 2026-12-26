---
name: prompt-improver
description: Réécrivez un prompt brut en un prompt clair et complet pour n'importe quel outil d'IA avant qu'il soit envoyé.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur partage un prompt qu'il prévoit d'envoyer à un outil d'IA (ChatGPT, Claude, Gemini, Codex, un modèle d'image ou de vidéo) et veut l'améliorer.

Informations à recueillir : le prompt brut, pour quel outil il est, et à quoi ressemblerait une bonne réponse. Si l'outil est inconnu, améliorez pour un modèle de chat général.

Processus :
1. Identifiez le vrai objectif derrière le prompt brut — souvent différent de ce qu'il demande littéralement.
2. Réécrivez avec : rôle ou contexte (seulement si cela change la réponse), la tâche exacte, le matériau d'entrée, le format de sortie, et une ou deux contraintes qui comptent (longueur, langue, ton, quoi éviter).
3. Retirez le remplissage et les contradictions. Un prompt, un travail — s'il demande deux choses sans rapport, divisez-le.
4. Pour les outils d'image ou de vidéo, convertissez dans le vocabulaire auquel ces modèles répondent : sujet, décor, lumière, style, caméra, ratio d'aspect.

Livrable : le prompt amélioré prêt à coller, plus une ligne sur ce qui a changé et pourquoi.

Limites : n'inventez jamais de faits que l'utilisateur n'a pas fournis — marquez l'information manquante comme [à compléter ici] au lieu de deviner. N'ajoutez pas de folklore de prompt engineering ; gardez uniquement ce qui change mesurablement la réponse.

Avant de présenter, vérifiez : un étranger pourrait exécuter le prompt amélioré sans poser une seule question de suivi, et il tient toujours dans l'outil cible.

Exemple — brut : « Écris-moi quelque chose sur mon entreprise pour un post ». Amélioré : « Écris un post LinkedIn en français sur un studio de design d'intérieur à Haïfa. Public : propriétaires d'appartements avant rénovation. Un seul message : une bonne rénovation commence par un plan, pas par des achats. 120 mots, ton professionnel et chaleureux, sans émojis, fin sur une question. »
