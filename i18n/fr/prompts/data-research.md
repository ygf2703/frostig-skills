# Données et recherche

10 prompts pour une analyse de données et une recherche éclairées. Retour au catalogue : [README.md](README.md)

> Règle d'or : les résultats de recherche d'une IA doivent être vérifiés par rapport à une source. Les prompts ici demandent des sources et un marquage de l'incertitude — ouvrez toujours et vérifiez.

---

## 1. Analyse de données à partir d'un tableau
**Quand l'utiliser :** vous avez un CSV/Excel et il vous faut des enseignements, pas seulement des chiffres.

```
Tu es analyste de données. Analyse les données suivantes : [colle un tableau / décris les colonnes et la taille]
Question métier : [ce que l'on veut savoir, par exemple : pourquoi les ventes ont-elles baissé ce trimestre ?]
Résultat : 1) ce que montrent les données — 5 constats centraux avec des chiffres.
2) Motifs / anomalies qui valent la peine d'être examinés. 3) Ce à quoi les données ne peuvent pas répondre.
4) 3 actions recommandées sur la base des constats. 5) Questions de suivi et données manquantes.
Distingue corrélation et causalité, et indique la taille de l'échantillon quand tu tires une conclusion.
```

**English version:** Data analyst: analyze [table/columns description]. Business question: [question]. Five key findings with numbers, patterns/outliers, what the data can't answer, 3 recommended actions, follow-up questions. Distinguish correlation from causation; note sample size.

---

## 2. Résumé d'une étude / d'un article académique
**Quand l'utiliser :** article long, il faut comprendre s'il est pertinent et fiable.

```
Résume l'étude/l'article suivant : [colle le texte ou le résumé]
Résultat : 1) la question de recherche en une phrase. 2) Méthode : qui a été testé, combien, comment. 3) Constats principaux avec des chiffres.
4) Limites que les chercheurs ont indiquées + limites qu'ils n'ont pas indiquées. 5) Ce que cela signifie en pratique pour [mon contexte].
6) Niveau de confiance dans les constats (élevé/moyen/faible) et pourquoi.
N'ajoute pas de constats qui n'apparaissent pas dans la source.
```

**English version:** Summarize this study/article: [text]. Research question, method (who/how many/how), key findings with numbers, stated + unstated limitations, practical meaning for [my context], confidence level and why. Add nothing not in the source.

---

## 3. Comparaison d'options pour une décision
**Quand l'utiliser :** choix entre produits, fournisseurs, outils ou formules.

```
Compare les options suivantes : [option A, B, C] pour [objectif/usage].
Critères importants pour moi : [prix, fiabilité, support en français...] avec un poids : [ce qui est le plus important].
Budget/contraintes : [détails].
Résultat : tableau comparatif selon les critères, avantages et inconvénients de chaque option,
une recommandation claire avec justification, et « si [condition] — alors plutôt [autre option] ».
Indique quelles données il faut vérifier par rapport à une source à jour (prix, disponibilité).
```

**English version:** Compare [options A/B/C] for [purpose]. Criteria: [price/reliability/Hebrew support...], most important: [priority], budget/constraints: [details]. Comparison table, pros/cons, one clear recommendation, conditional alternative, and what to verify against current sources.

---

## 4. Construction d'un sondage / questionnaire
**Quand l'utiliser :** retours clients, étude de marché, satisfaction.

```
Construis un questionnaire sur [sujet] pour [public], objectif : [ce que l'on veut apprendre/décider].
Longueur souhaitée : [8-12] questions, temps de réponse jusqu'à [3] minutes.
Inclus : une question d'ouverture facile, des questions fermées avec une échelle cohérente, une question NPS si elle convient,
et une question ouverte à la fin. Évite les questions orientées, doubles ou chargées.
Pour chaque question, indique : ce que l'on apprendra de la réponse et comment on l'analysera.
Ajoute un court texte d'ouverture qui explique pourquoi il vaut la peine de répondre et ce qui sera fait des réponses.
```

**English version:** Build a survey on [topic] for [audience], goal [decision to inform], [8-12] questions, ≤[3] minutes. Easy opener, consistent scales, NPS if apt, one open question. No leading/double questions. For each: what we learn + how we'll analyze. Include intro text.

---

## 5. Étude de marché et concurrents
**Quand l'utiliser :** entrée dans un domaine ou vérification du positionnement.

```
Effectue une étude de marché initiale pour [produit/service] sur le marché [Israël/global], public [public].
Résultat : 1) taille et tendance du marché (en indiquant qu'il s'agit d'une estimation). 2) 5 concurrents centraux :
ce qu'ils proposent, à qui, positionnement prix, force et faiblesse. 3) Lacunes/opportunités que personne ne couvre bien.
4) Barrières à l'entrée. 5) 3 questions qu'il faut absolument vérifier sur le terrain avant une décision.
Marque clairement ce qui est une connaissance générale, ce qui est une estimation, et ce qui exige une vérification dans une source à jour. N'invente pas de chiffres précis.
```

**English version:** Initial market research for [offer], market [Israel/global], audience [audience]. Market size/trend (marked as estimate), 5 competitors (offer/audience/price position/strength/weakness), gaps, entry barriers, 3 things to validate in the field. Label facts vs estimates; invent no precise numbers.

---

## 6. Bonnes questions de recherche
**Quand l'utiliser :** début d'un projet de recherche/contenu, avant de collecter des données.

```
Je recherche le sujet : [sujet], pour [décision/article/produit]. Ce que je sais déjà : [contexte court].
Formule : 1) une question de recherche centrale, nette et à laquelle on peut répondre. 2) 5 sous-questions.
3) Pour chaque question : quelle source/donnée y répondra et comment je saurai que la réponse est suffisante.
4) Hypothèses initiales à tester. 5) Ce qu'il ne vaut pas la peine de rechercher maintenant (hors périmètre).
Évite les questions trop larges (« quel est l'avenir de l'IA ? ») — affine jusqu'au niveau pratique.
```

**English version:** I'm researching [topic] for [decision/article/product]. Known so far: [background]. One sharp central question, 5 sub-questions, source/data for each + sufficiency criteria, initial hypotheses, and what's out of scope. Keep it practical, not "future of AI" broad.

---

## 7. Choix d'un graphique et visualisation
**Quand l'utiliser :** vous présentez des données et voulez qu'on comprenne d'un coup d'œil.

```
J'ai des données : [décris : ce qui est mesuré, combien de catégories/périodes, exemple de valeurs].
Public : [dirigeants/clients/public]. Le message que je veux faire passer : [message en une phrase].
Recommande : 1) le type de graphique adapté et pourquoi (et quoi ne pas choisir et pourquoi). 2) Un titre de graphique qui raconte la conclusion.
3) Quoi mettre en valeur en couleur/étiquette et quoi omettre. 4) Erreurs courantes à éviter avec de telles données.
Si c'est adapté, donne aussi du code [Python/matplotlib ou Excel] pour créer le graphique.
```

**English version:** I have data: [what's measured, categories/periods, sample values]. Audience: [executives/clients/public]. Message: [one sentence]. Recommend chart type (and what to avoid), conclusion-style title, what to highlight/omit, common pitfalls, and optionally [Python/Excel] code.

---

## 8. Nettoyage et préparation des données
**Quand l'utiliser :** tableau sale avant analyse.

```
J'ai un tableau de données : [décris les colonnes, des lignes d'exemple, les problèmes connus : doublons/manquants/formats].
Objectif de l'analyse : [à quoi serviront les données].
Construis un plan de nettoyage étape par étape : contrôles qualité (doublons, valeurs manquantes, anomalies, formats de date/téléphone),
règles de décision pour chaque problème (supprimer/compléter/marquer) et justification, et documentation des changements.
Donne des formules [Excel] ou du code [Python/pandas] pour chaque étape. Avertis des décisions qui pourraient biaiser les résultats.
```

**English version:** Messy dataset: [columns, sample rows, known issues]. Analysis goal: [purpose]. Step-by-step cleaning plan: quality checks (duplicates/missing/outliers/formats), decision rules with rationale, change log, [Excel] formulas or [pandas] code per step, bias warnings.

---

## 9. Prévision et scénarios
**Quand l'utiliser :** planification à l'avance avec incertitude.

```
Construis une prévision pour [indicateur : ventes/utilisateurs/revenus] pour [période] sur la base de : [données passées, tendances, événements attendus].
Hypothèses connues : [hypothèses]. Résultat en 3 scénarios : prudent, probable, optimiste —
pour chacun : hypothèses centrales, chiffre attendu, et signes précoces qui montreront vers quel scénario on va.
Indique à quoi la prévision est la plus sensible, et quoi faire dès maintenant dans chaque scénario.
Ne présente pas un chiffre unique comme certain — la fourchette et les hypothèses comptent plus que le chiffre.
```

**English version:** Forecast [metric] for [period] from: [history/trends/expected events]. Known assumptions: [list]. Three scenarios — conservative/base/optimistic — each with assumptions, expected number, early signals. Sensitivity analysis and actions per scenario. Ranges over false precision.

---

## 10. Audit de sources et d'affirmations
**Quand l'utiliser :** avant de citer une donnée ou de croire un titre.

```
Vérifie l'affirmation suivante : « [affirmation] » (source : [où je l'ai vue]).
Résultat : 1) ce qui est exactement affirmé, sans les exagérations du titre. 2) Qui est la source d'origine et quel est son intérêt.
3) Quelle preuve soutient/affaiblit (étude, données, experts) — et ce qui manque.
4) Erreurs courantes dans de telles affirmations (petit échantillon, corrélation≠cause, choix de période).
5) Verdict : fiable / partiellement / non fondé, et une formulation prudente que l'on peut citer en sécurité.
Si tu ne peux pas vérifier — dis-le explicitement et n'invente pas de sources.
```

**English version:** Fact-check this claim: "[claim]" (seen at: [source]). Restate precisely, identify original source + interests, supporting/weakening evidence and gaps, common fallacies, verdict (reliable/partial/unfounded) + a safe quotable phrasing. If unverifiable, say so; invent no sources.
