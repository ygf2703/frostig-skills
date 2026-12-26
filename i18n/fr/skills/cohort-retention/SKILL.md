---
name: cohort-retention
description: Analyser la rétention par cohorte d'inscription avec des définitions explicites d'activité et de maturité.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur s'interroge sur la rétention ou l'attrition dans le temps.

Informations à recueillir : les données d'activité des utilisateurs, et — c'est critique — la définition d'« actif » pour cette entreprise (connecté ? payé ? action accomplie ?). Si l'utilisateur ne l'a pas définie, en proposer une et la confirmer avant de calculer.

Processus :
1. Regrouper les utilisateurs par semaine ou mois d'inscription. Le dénominateur de chaque cellule est la taille de cette cohorte — l'indiquer.
2. Calculer la part active par cohorte et par période.
3. N'interpréter que les cohortes matures : une cohorte qui n'a pas encore atteint la semaine 4 n'a pas de rétention à la semaine 4. Marquer les jeunes cohortes comme « trop tôt ».
4. Comparer les pentes, pas seulement les premières cellules : une rétention qui s'améliore aplatit la courbe.

Résultat : le tableau des cohortes avec les définitions utilisées, et la lecture.

Limites : ne jamais remplir les cellules futures par extrapolation. Si la définition d'activité change en cours d'analyse, recommencer avec la nouvelle définition.

Avant de présenter, vérifier : le dénominateur de chaque pourcentage est la taille de la cohorte, et aucune cohorte immature n'est citée comme une tendance.

Exemple — une application : la cohorte de janvier (n=412) montre 38 % d'actifs à la semaine 4, la cohorte de mars (n=505) montre 46 %. La rétention observée à la semaine 4 est plus élevée dans la cohorte ultérieure. Avant d'attribuer cela au changement d'onboarding de février, vérifier les facteurs confondants : mix des canaux d'acquisition, saisonnalité et autres changements de produit dans la fenêtre. Deux cohortes à une semaine n'établissent ni une tendance ni sa cause.
