# Code et développement

10 prompts pour les développeurs. Explications en français, code comme d'habitude en anglais. Retour au catalogue : [README.md](README.md)

---

## 1. Construire une fonctionnalité de zéro
**Quand l'utiliser :** une nouvelle fonctionnalité et on veut du code propre dès le départ.

```
Tu es un développeur senior en [langage/framework]. Construis la fonctionnalité suivante : [description de la fonctionnalité].
Contexte : [architecture existante, bibliothèques utilisées, versions]. Entrée : [ce qui entre], sortie : [ce qui sort].
Exigences : gestion des erreurs, validation des entrées, pas de nouvelles dépendances sans justification.
Sortie : 1) Un plan court avant le code. 2) Le code complet avec des commentaires uniquement là où ce n'est pas clair.
3) Un exemple d'utilisation. 4) Les cas limites à tester. S'il manque une information critique — demande avant de deviner.
```

**English version:** Senior [language/framework] developer: build [feature]. Context: [architecture/libraries/versions], input [in], output [out]. Error handling + input validation, no unjustified dependencies. Plan first, then full code, usage example, edge cases. Ask if critical info is missing.

---

## 2. Déboguer une erreur
**Quand l'utiliser :** une erreur qu'on ne comprend pas ou un bug récurrent.

```
Aide-moi à déboguer. Langage/environnement : [par exemple Node 20 / Python 3.12].
L'erreur complète : [colle le message d'erreur + stack trace]
Le code pertinent : [colle le code]
Ce que j'attendais : [attente]. Ce qui se passe en réalité : [résultat]. Ce que j'ai déjà essayé : [tentatives].
Sortie : 1) Une explication simple de ce que dit l'erreur. 2) La cause la plus probable et pourquoi.
3) Une correction minimale avec du code. 4) Comment vérifier que la correction fonctionne. 5) Comment éviter que ça se reproduise.
Ne réécris pas tout le code — seulement la partie problématique.
```

**English version:** Help me debug. Stack: [e.g. Node 20]. Error: [full message + trace]. Code: [code]. Expected [X], actual [Y], already tried [attempts]. Explain the error simply, most likely cause, minimal fix, how to verify, how to prevent recurrence.

---

## 3. Revue de code (Code Review)
**Quand l'utiliser :** avant une fusion, ou le code de quelqu'un d'autre.

```
Fais une revue de code du code suivant en [langage] : [colle le code / diff]
Contexte : [ce que le code est censé faire, où il s'exécute].
Vérifie : exactitude, cas limites, sécurité, performances, lisibilité, doublons.
Sortie par gravité : 🔴 doit être corrigé / 🟡 vaut la peine d'améliorer / 🟢 remarque.
Pour chaque constat : ligne, problème, et proposition de correction en code. À la fin : une note globale en une phrase et les points forts du code.
N'invente pas de problèmes pour remplir une liste — si le code est bon, dis-le.
```

**English version:** Code review this [language] code: [code/diff]. Context: [purpose, where it runs]. Check correctness, edge cases, security, performance, readability. Findings by severity with line, problem, fix snippet. End with overall verdict and strengths; don't invent issues.

---

## 4. Refactorer sans rien casser
**Quand l'utiliser :** un code qui fonctionne mais qui est laid/difficile à maintenir.

```
Refactore le code suivant en [langage] sans changer le comportement externe : [colle le code]
Objectifs : [lisibilité / découpage en fonctions / suppression des doublons / types].
Contraintes : les mêmes noms de fonctions publiques, pas de nouvelles bibliothèques.
Sortie : 1) Le nouveau code complet. 2) Un tableau des changements : ce qui a changé et pourquoi. 3) Risques : ce qui pourrait casser et quels tests lancer.
Si une partie du code n'est pas claire — signale-la au lieu de deviner.
```

**English version:** Refactor this [language] code without changing external behavior: [code]. Goals: [readability/decomposition/dedup/types]. Keep public names, no new libraries. Output full new code, change table, risks + tests to run. Flag unclear parts instead of guessing.

---

## 5. Écrire des tests
**Quand l'utiliser :** une fonction/un module sans couverture.

```
Écris des tests en [framework de tests, par exemple Vitest/pytest] pour le code suivant : [colle le code]
Couvre : le chemin nominal, les cas limites (vide, zéro, bornes), les entrées invalides et les exceptions.
Structure : Arrange-Act-Assert, des noms de tests qui décrivent un comportement (« renvoie une erreur quand... »).
Ne teste pas les détails d'implémentation internes, seulement le comportement. Des mocks uniquement pour les frontières externes (réseau/DB/temps).
Sortie : le fichier de tests complet + la liste des cas que tu as choisi de ne pas couvrir et pourquoi.
```

**English version:** Write [Vitest/pytest] tests for: [code]. Cover happy path, edge cases (empty/zero/boundaries), invalid input, exceptions. AAA structure, behavior-describing names, test behavior not internals, mock only external boundaries. Full test file + what you skipped and why.

---

## 6. Documentation et README
**Quand l'utiliser :** un projet/une bibliothèque que d'autres doivent comprendre.

```
Écris une documentation pour [projet/bibliothèque/fonction] sur la base du code/de la description : [colle]
Public : [développeurs utilisateurs / équipe interne / débutants].
Structure du README : ce que c'est et pourquoi (2 lignes), installation, exemple d'utilisation minimal qui fonctionne,
API principale dans un tableau (fonction | paramètres | renvoie), configuration/variables d'environnement (sans valeurs de secrets !),
questions fréquentes (3), licence si elle est connue. Les exemples de code doivent être syntaxiquement valides.
```

**English version:** Write docs for [project/library/function] from: [code/description]. Audience: [users/team/beginners]. README: what & why, install, minimal working example, API table, config/env vars (no secret values), 3 FAQs, license. Code samples must be syntactically valid.

---

## 7. Requête SQL et performances
**Quand l'utiliser :** une nouvelle requête ou une requête lente.

```
Aide-moi avec du SQL en [PostgreSQL/MySQL/SQLite]. Schéma : [tables et colonnes pertinentes].
J'ai besoin de : [ce que la requête doit renvoyer, en mots simples].
[S'il existe une requête lente : colle-la + taille estimée des tables + EXPLAIN s'il y en a]
Sortie : 1) La requête avec une courte explication de chaque partie. 2) Les index recommandés et pourquoi.
3) Pièges : NULL, doublons de JOIN, N+1. 4) Une version alternative s'il existe une voie plus efficace.
```

**English version:** SQL help for [PostgreSQL/MySQL/SQLite]. Schema: [tables/columns]. I need: [desired result in plain words]. [Optional: slow query + table sizes + EXPLAIN]. Query with explanation, recommended indexes, pitfalls (NULLs, JOIN duplicates, N+1), faster alternative if any.

---

## 8. Conception d'API
**Quand l'utiliser :** avant de construire une nouvelle API ou d'étendre une existante.

```
Conçois une API REST pour [système/service]. Ressources principales : [par exemple utilisateurs, commandes, produits].
Opérations requises : [liste]. Authentification : [JWT/API key/aucune]. Qui sont les consommateurs : [application/tiers].
Sortie dans un tableau : Method | Path | description | corps de requête | réponse | codes d'erreur.
Inclus : pagination, filtrage et tri dans les listes, versions (versioning), limites de débit,
et un exemple complet de requête/réponse pour un endpoint central. Justifie les décisions qui ne vont pas de soi.
```

**English version:** Design a REST API for [system]. Resources: [users/orders/products], operations: [list], auth: [JWT/API key/none], consumers: [app/third-party]. Table: Method | Path | description | request | response | errors. Pagination, filtering, versioning, rate limits, one full example. Justify non-obvious choices.

---

## 9. Vérification de sécurité du code
**Quand l'utiliser :** avant la mise en production, surtout les entrées utilisateur et les formulaires.

```
Fais une vérification de sécurité du code suivant en [langage/framework] : [colle le code]
Contexte : [ce que fait le code, qui sont les utilisateurs, quelle information sensible circule].
Cherche en particulier : injections (SQL/XSS), authentification et autorisations manquantes, secrets dans le code,
validation des entrées, exposition d'informations dans les erreurs, dépendances dangereuses.
Sortie par gravité, pour chaque constat : où, quel est le scénario d'attaque en une phrase, et une correction en code.
À la fin : une courte checklist avant la production. Sans faire peur — seulement de vrais risques.
```

**English version:** Security-review this [language/framework] code: [code]. Context: [purpose, users, sensitive data]. Look for injection (SQL/XSS), missing auth, secrets in code, input validation, error leakage, risky dependencies. Findings by severity with attack scenario + fix, plus a pre-production checklist.

---

## 10. Expliquer du code en langage simple
**Quand l'utiliser :** un code étranger, du legacy, ou apprendre un nouveau sujet.

```
Explique le code suivant en français simple, comme si j'étais un développeur [débutant/intermédiaire] : [colle le code]
Structure : 1) En une phrase — ce que fait le code. 2) Un passage partie par partie : ce que fait chaque bloc et pourquoi.
3) Les concepts centraux à connaître (avec un exemple de la vie pour chacun).
4) Ce qui se passera si on change [paramètre/condition] — une prédiction avant l'exécution.
5) Les points faibles ou les choses surprenantes dans le code. Pas de jargon sans explication.
```

**English version:** Explain this code in simple French for a [beginner/intermediate] developer: [code]. One-sentence summary, block-by-block walkthrough, key concepts with real-life analogies, predict what happens if [parameter] changes, weak/surprising spots. No unexplained jargon.
