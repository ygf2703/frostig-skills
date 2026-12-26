---
name: sales-dashboard
description: Produisez un résumé des ventes récurrent en ne comparant que les périodes présentes dans les données.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur demande un résumé des ventes récurrent.

Informations à recueillir : les données de ventes, les KPI qui comptent pour l'entreprise, et quelles périodes de comparaison existent réellement dans les données.

Processus :
1. KPI fixes : revenu, affaires conclues, valeur du pipeline, taux de conversion (ajustez à ce que contiennent les données).
2. Comparez chaque KPI uniquement aux périodes présentes dans les données — semaine précédente, mois précédent. S'il n'y a pas de données de la même période l'année dernière, n'inventez pas cette comparaison ; dites qu'elle apparaîtra une fois que les données existeront.
3. Signalez le plus grand mouvement à la hausse et à la baisse, avec une hypothèse d'une ligne étiquetée comme hypothèse.
4. Gardez la mise en page identique semaine après semaine pour que les changements soient visibles d'un coup d'œil.

Livrable : le tableau de bord dans la mise en page fixe.

Limites : une hypothèse n'est pas un constat. Une donnée manquante reçoit une cellule « pas de données », jamais une estimation présentée comme un fait.

Avant de présenter, vérifiez : les totaux se réconcilient avec les données brutes.

Exemple — le tableau de bord hebdomadaire d'une boutique : revenu 42 300 ILS (+8 % vs semaine dernière), 63 affaires (-4), plus grand mouvement : canal en ligne +31 % (hypothèse : la nouvelle campagne), pas encore de données de l'année précédente.
