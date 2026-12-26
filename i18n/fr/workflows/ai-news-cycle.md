# Cycle d'actualités IA — AI News Cycle

## Objectif
Produire une actualité IA vérifiée en français, deux fois par semaine, avec un graphique épuré — sans entrer en collision avec le post quotidien et sans publier d'affirmation non vérifiée à la source.

**Temps estimé :** 45 à 90 minutes par actualité.

## Étapes
1. **Balayage des sources** — Entrée : sources IA de premier plan. Sortie : 3 à 5 candidates à l'actualité avec liens sources.
2. **Sélection** — Entrée : les candidates. Sortie : une actualité de valeur pour le public, pas seulement du bruit.
3. **Vérification** — Entrée : les affirmations centrales. Sortie : recoupement avec une source primaire et marquage de ce qui n'est pas vérifié.
4. **Rédaction en français** — Entrée : l'actualité vérifiée. Sortie : post court : ce qui s'est passé, pourquoi c'est important, quoi en faire.
5. **Graphique** — Entrée : titre de l'actualité. Sortie : une image épurée, un message.
6. **Publication programmée** — Entrée : post et graphique approuvés. Sortie : publication sur la page, dans les groupes en tant que page et sur LinkedIn en tant qu'entreprise, à heure fixe.
7. **Suivi** — Entrée : réactions et questions. Sortie : réponse, correction rapide si une erreur est découverte, et consignation pour le brief hebdomadaire.

## Skills participants
- [`ai-news-post`](../skills/ai-news-post/SKILL.md) — le processus bihebdomadaire complet
- [`daily-news-brief`](../skills/daily-news-brief/SKILL.md) — balayage et sélection d'actualités
- [`source-cross-check`](../skills/source-cross-check/SKILL.md) — recoupement de sources
- [`fact-check`](../skills/fact-check/SKILL.md) — vérification d'affirmations
- [`headline-rewrite`](../skills/headline-rewrite/SKILL.md) — titre précis
- [`linkedin-company-content`](../skills/linkedin-company-content/SKILL.md) — version LinkedIn
- [`weekly-news-digest`](../skills/weekly-news-digest/SKILL.md) — résumé hebdomadaire à partir des actualités

## Agents participants
- [`research-and-news-assistant`](../agents/research-and-news-assistant.md) — balayage et vérification
- [`facebook-copywriter`](../agents/facebook-copywriter.md) — rédaction du post
- [`linkedin-copywriter`](../agents/linkedin-copywriter.md) — adaptation à LinkedIn

## Points d'approbation humaine
- Après l'étape 2 : sélection de l'actualité.
- Avant l'étape 6 : approbation de la formulation et du graphique, sauf si l'actualité s'inscrit dans un plan approuvé à l'avance.

## Définition de fin
L'actualité a été publiée sur tous les canaux prévus à l'heure fixe, la source est citée, et il n'y a aucune affirmation non vérifiée dans le post.
