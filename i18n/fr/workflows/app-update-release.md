# Mise à jour d'application — App Update Release

## Objectif
Sortir une mise à jour d'application sûre : changement ciblé, relecture de code, tests, emballage avec versionCode croissant, déclarations à jour et suivi de la relecture.

**Temps estimé :** une demi-journée à deux jours, sans compter le temps de relecture de la boutique.

## Étapes
1. **Définition du changement** — entrée : demande de changement/correction de bug. Sortie : périmètre ciblé et critère d'acceptation.
2. **Développement en branche** — entrée : le périmètre. Sortie : code dans une branche séparée avec des commits propres.
3. **Relecture de code** — entrée : le diff. Sortie : problèmes réels par gravité, corrigés avant le merge.
4. **Tests** — entrée : la nouvelle version. Sortie : test de bout en bout avec une vraie entrée, y compris régression sur les capacités existantes.
5. **Mise à jour des déclarations** — entrée : ce qui a changé dans la collecte de données. Sortie : politique de confidentialité et Data safety à jour dans la même version.
6. **Emballage** — entrée : la version testée. Sortie : AAB signé avec versionCode supérieur au précédent.
7. **Fiche de boutique et notes de version** — entrée : les changements. Sortie : notes de version en hébreu et en anglais et captures mises à jour si nécessaire.
8. **Envoi et suivi** — entrée : le paquet. Sortie : envoi en relecture, vérification quotidienne silencieuse et rapport seulement sur changement.

## Skills participants
- [`git-workflow`](../skills/git-workflow/SKILL.md) — branches, PR et merge
- [`code-review`](../skills/code-review/SKILL.md) — relecture de code par gravité
- [`systematic-debugging`](../skills/systematic-debugging/SKILL.md) — correction de bug depuis la racine
- [`webapp-testing`](../skills/webapp-testing/SKILL.md) — tests structurés
- [`play-privacy-data-safety`](../skills/play-privacy-data-safety/SKILL.md) — déclarations à jour
- [`package-android-aab`](../skills/package-android-aab/SKILL.md) — emballage et signature
- [`publish-google-play`](../skills/publish-google-play/SKILL.md) — envoi et suivi
- [`daily-status-check`](../skills/daily-status-check/SKILL.md) — suivi silencieux

## Agents participants
- [`code-reviewer`](../agents/code-reviewer.md) — relecture de code
- [`play-store-publisher`](../agents/play-store-publisher.md) — emballage et boutique
- [`quality-reviewer`](../agents/quality-reviewer.md) — tests et préparation

## Points d'approbation humaine
- Avant le merge dans main : approbation après relecture et tests.
- Avant l'envoi à la boutique : approbation des notes de version et des déclarations.
- Si la relecture est rejetée : décision humaine sur correction ou appel.

## Définition de la fin
La mise à jour est publiée dans la boutique, la version en ligne est vérifiée sur un appareil, et le rapport de clôture inclut ce qui a changé et comment cela a été testé.
