# Fiche mémo : ingénierie de prompts

## La formule de base : rôle + tâche + contexte + format + contraintes

```
Tu es [rôle : correcteur / analyste de données / conférencier en...].
La tâche : [un verbe clair + un livrable].
Contexte : [pour qui c'est, quel est le contexte, ce qu'on a déjà essayé].
Format : [tableau / liste numérotée / jusqu'à 200 mots / JSON].
Contraintes : [sans... / doit inclure... / ton...].
```

## Des techniques qui fonctionnent

| Technique | Comment | Quand |
|---|---|---|
| Un exemple (Few-shot) | « Voici un bon exemple : ... maintenant fais pareil pour... » | Style, format fixe |
| Réflexion étape par étape | « Réfléchis étape par étape, puis donne une réponse finale » | Calcul, logique, décision |
| Découpage en tâches | « D'abord une liste d'étapes, mon approbation, puis l'exécution » | Grande tâche |
| Autocritique | « Maintenant critique ta réponse et corrige 3 faiblesses » | Premier brouillon |
| Questions de clarification | « Avant de commencer, pose-moi jusqu'à 3 questions qui te manquent » | Demande floue |
| Alternatives | « Donne 3 versions : courte, détaillée, audacieuse » | Titres, idées |
| Rôle inverse | « Tu es le client sceptique. Qu'est-ce qui te dérangera dans cette proposition ? » | Tester une proposition/un texte |

## Règles empiriques

- **Le spécifique bat le poli.** « Écris un post » est faible ; « post LinkedIn, 120 mots, pour des responsables RH, avec un chiffre » est fort.
- Donnez le matériau brut, pas sa description. Collez le texte, le tableau, le message d'erreur complet.
- Définissez ce qu'il ne faut **pas** faire : « sans buzzwords, sans emoji, sans introduction ».
- Demandez un format précis quand il faut copier plus loin : tableau, JSON, checklist.
- Réponse trop longue ? « Raccourcis de moitié, garde tous les chiffres ».
- Réponse générique ? Il manque du contexte. Ajoutez : public, objectif, exemple.
- Hébreu : demandez explicitement « en hébreu, au masculin/féminin, ton direct » — sinon on obtient du traduit.
- Tâche récurrente ? Enregistrez le prompt qui a fonctionné comme modèle avec des `[variables]`.

## Modèles rapides

**Résumé :** `Résume le texte suivant en 5 points, chaque point une phrase, avec chiffres et dates. À la fin : décisions et tâches s'il y en a.`

**Réécriture :** `Réécris le texte suivant : 30 % plus court, ton [direct/chaleureux/professionnel], garde tous les faits. Donne une seule version.`

**Analyse de données :** `Voici un tableau : [colle]. Trouve 3 enseignements, une anomalie et une recommandation. Présente dans un tableau.`

**Apprentissage :** `Explique [sujet] à [niveau] avec un exemple tiré de la vie, puis pose-moi une question de vérification.`

**Décision :** `Compare [A] et [B] selon [critères]. Tableau + recommandation argumentée en une phrase.`

## Erreurs fréquentes

| Erreur | Correction |
|---|---|
| « Écris quelque chose de bien sur X » | Objectif + public + longueur + ton |
| Tout dans une seule énorme demande | Découpage en étapes avec approbation au milieu |
| Ne pas donner d'exemple de style | Un exemple vaut dix descriptions |
| Prendre le premier brouillon pour final | Au moins un tour de critique et d'amélioration |
| Des secrets dans le prompt | On ne colle pas de mots de passe, de clés, d'informations identifiantes de clients |
