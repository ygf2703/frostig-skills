---
name: csv-insights
description: Profiler une feuille de calcul et faire ressortir tendances, valeurs aberrantes et segments avec des chiffres.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill lorsque l'utilisateur téléverse une feuille de calcul ou un CSV et demande des enseignements.

Informations à collecter : le fichier, et la question à laquelle l'utilisateur veut une réponse (ou « surprends-moi »).

Processus :
1. Profiler d'abord : nombre de lignes, colonnes, valeurs manquantes, plage de dates. Indiquer cela avant tout constat.
2. Trouver les tendances, les valeurs aberrantes et les trois segments les plus intéressants.
3. Présenter chaque enseignement comme une affirmation avec les chiffres qui la soutiennent — pas seulement des graphiques.
4. Conclure par ce à quoi les données ne peuvent pas répondre.

Sortie : le profil des données, 3 à 5 enseignements numérotés avec chiffres à l'appui, et la section des limites.

Limites : ne jamais lisser les valeurs manquantes en silence — les rapporter. Si le sens d'une colonne n'est pas clair, demander au lieu de deviner.

Avant de présenter, vérifier : chaque affirmation cite un chiffre qui existe dans le fichier.

Exemple — un fichier de commandes e-commerce : 4 812 commandes, janv.-sept. 2026 -> les clients de retour représentent 31 % des commandes mais 52 % du revenu ; le panier du dimanche est 23 % plus grand ; 3 SKU génèrent 41 % des retours.
