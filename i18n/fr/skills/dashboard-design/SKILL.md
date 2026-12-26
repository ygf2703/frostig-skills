---
name: dashboard-design
description: "À utiliser lors de la conception d'un tableau de bord, d'une vue KPI, d'une page de métriques, d'un rapport de ventes ou d'opérations, du choix de graphiques et d'indicateurs, ou de la revue d'un tableau de bord pour sa clarté et ses visuels trompeurs."
category: data
---

# Conception de tableau de bord

## Quand l'utiliser
- Quand on construit un écran de métriques pour un manager, un client ou une équipe d'opérations.
- Quand il y a beaucoup de données mais qu'on ne sait pas ce qui est important et ce qui exige une action.
- Quand un tableau de bord existant est surchargé, trompeur ou que personne ne l'ouvre.
- Pas comme substitut à un rapport approfondi ; un tableau de bord répond vite et renvoie à l'investigation.

## Informations à verrouiller avant de commencer
- Qui est le lecteur, quelle décision prend-il, et à quelle fréquence regarde-t-il.
- Les questions auxquelles l'écran doit répondre, formulées comme des questions et non comme une liste de graphiques.
- Sources de données, actualisation, propriété de la définition de chaque métrique et limites connues.
- Ce qui compte comme une anomalie exigeant une action, et ce qui n'est que du bruit quotidien.

## Étapes
1. Écrire 3 à 5 questions clés et les classer par importance pour la décision.
2. Pour chaque question, définir une métrique principale : nom, formule, période et source.
3. Ajouter du contexte à chaque chiffre : face à la période précédente, à un objectif ou à un repère.
4. Choisir l'affichage selon le type de question : tendance en ligne, comparaison en colonnes, composition en peu de catégories.
5. Mettre le plus important en haut et en grand ; détail et tableaux en bas.
6. Limiter le premier écran à des métriques balayables en une demi-minute.
7. Marquer les anomalies par la couleur et le texte, pas par la couleur seule, et avec une explication de quoi faire.
8. Ajouter l'heure de dernière mise à jour et la source de données visibles sur l'écran.
9. Tester avec des données réelles, y compris une période faible et anormale, pas seulement une bonne semaine.
10. Laisser un vrai utilisateur essayer de répondre aux questions sans explication, et corriger.
11. Documenter les définitions des métriques à un seul endroit, afin que deux personnes ne calculent pas différemment.
12. Fixer un propriétaire et un rythme de contrôle : une métrique que personne ne regarde descend de l'écran.

## Choisir des graphiques sans tromper
- L'axe des valeurs commence à zéro dans les colonnes ; couper l'axe gonfle les petites différences.
- Pas de graphique en camembert avec plus de cinq parts ; on passe à des colonnes triées.
- Deux axes dans le même graphique seulement quand il n'y a pas le choix, et avec des étiquettes claires.
- La moyenne est accompagnée d'une médiane ou d'une dispersion quand la distribution est asymétrique.
- Un pourcentage affiche aussi la base : 50 % de 4 n'est pas 50 % de 4 000.
- Une ligne de tendance ne relie pas les points manquants en silence ; l'absence de données est marquée.

## Règles de fer
- Chaque métrique répond à une question et mène à une action possible ; sinon c'est de la décoration.
- Source primaire : la définition de la métrique et la donnée brute sont vérifiées, pas une vieille capture d'écran.
- Pas d'esbroufe : une métrique qui ne peut pas être calculée de façon fiable est marquée comme manquante, pas estimée en silence.
- Test avant livraison : les chiffres du tableau de bord se rapprochent de la source de données.
- On ne cache pas une période faible par le choix d'une plage flatteuse sans le signaler.
- Couleur à signification fixe dans tout l'écran, et accessible aussi aux daltoniens.

## Ce qui compte comme terminé
- Le lecteur répond aux questions clés en une demi-minute et sait ce qui exige une action.
- Chaque métrique a une définition, une source, une période et un contexte de comparaison.
- Aucun graphique trompeur : axes, bases et absences de données sont visibles.
- L'heure de mise à jour et le propriétaire sont connus, et les métriques mortes ont été retirées.
- Il y a un rapport de clôture : ce qui a été fait, ce qui n'a pas été connecté ou envoyé, et comment cela a été vérifié.

## Pièges
- Vingt métriques de même taille, de sorte que rien n'est vraiment important.
- Un grand beau chiffre sans comparaison : bon ou mauvais, par rapport à quoi.
- Une métrique d'activité au lieu d'une métrique de résultat, parce qu'elle est plus facile à mesurer.
- Un objectif choisi après avoir vu les résultats, pour toujours paraître en vert.
- Une actualisation silencieuse qui se casse et l'écran affiche les données de la semaine dernière comme aujourd'hui.
- Copier le tableau de bord d'une autre entreprise sans ses questions et ses décisions.

## Rapport de clôture
- Ce qui a été fait : questions, métriques, affichages et sources connectés.
- Ce qui n'a pas été envoyé : métriques manquantes, connexions en attente et approbations requises.
- Comment cela a été vérifié : rapprochement face à la source, test d'anomalies et essai utilisateur.
