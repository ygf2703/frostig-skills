---
name: ab-test-read
description: Lire les résultats d'un test A/B avec des vérifications de l'unité d'analyse, du dénominateur et de la maturité.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur partage les résultats d'un test A/B.

Entrées à collecter : la métrique par variante, la taille d'échantillon par variante, la métrique principale décidée avant le test, et la manière dont les utilisateurs ont été assignés.

Processus :
1. Vérifiez l'unité d'indépendance : si le même utilisateur apparaît dans les deux variantes ou de nombreuses fois dans une seule, les chiffres par page vue surestiment les preuves. Signalez-le.
2. Vérifiez les dénominateurs : conversion de quoi — visiteurs, sessions, clics ?
3. Vérifiez la maturité : le test a-t-il été arrêté à un point planifié ou regardé jusqu'à ce qu'il ait l'air bon ? Les victoires précoces régressent.
4. Calculez la significativité à partir des comptes, ou demandez les comptes de succès s'ils manquent. Sans calcul, aucun gagnant ne peut être déclaré — énoncez-le comme une limite, pas comme un verdict.

Résultat : le résumé des preuves, ce qui peut et ne peut pas être conclu, et les options (expédier / itérer / abandonner / continuer) — « continuer » uniquement après que les vérifications de conception ci-dessus passent, et seulement jusqu'à l'échantillon planifié, pas au-delà.

Limites : ne déclarez jamais un gagnant à partir des seuls pourcentages bruts. Il n'y a pas de durée minimale universelle de test — la maturité dépend du trafic, de la taille de l'effet et des cycles de l'activité.

Avant de présenter, vérifiez : la conclusion découle des preuves calculées, pas de la direction espérée par l'utilisateur.

Exemple — un test de bouton d'inscription : A = 96 inscriptions / 1 200 visiteurs (8,0 %), B = 105 / 1 180 (8,9 %). L'indépendance et les dénominateurs sont corrects, mais la différence est d'environ z=0,78 — non significative aux niveaux habituels. Conclusion : avec ces données, aucun gagnant ne peut être déclaré. Si la conception est saine et que l'échantillon planifié n'a pas été atteint, l'option est de continuer jusqu'au plan ; s'il l'a été, le verdict honnête est aucune différence détectable.
