---
name: xlsx-model-builder
description: Construire ou réparer un tableur avec une structure propre, des formules qui fonctionnent et des contrôles intégrés, pour que les chiffres soient fiables.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur a besoin d'un fichier Excel ou Google Sheets : un budget, un suivi, un calculateur de prix, un rapport, ou un nettoyage d'une feuille existante en désordre.

Entrées à collecter (demandez une fois, ensemble, si elles manquent) : ce que la feuille décide ou suit, les données sources, les colonnes et périodes, et qui d'autre la modifiera.

Processus :
1. Séparez la feuille en trois zones : entrées (hypothèses, clairement marquées), calculs, et résultats. Ne tapez jamais un chiffre dans une formule qui appartient à une cellule d'entrée.
2. Utilisez des formules, pas des valeurs collées, pour tout ce qui est dérivé. Utilisez des plages nommées ou des tableaux pour tout ce qui est référencé plus de deux fois.
3. Ajoutez des contrôles : totaux qui doivent être égaux entre eux, pas de stock négatif, pas de cellule requise vide. Montrez chaque contrôle comme OK ou ERROR en un endroit visible.
4. Formatez pour la lecture : une ligne d'en-tête figée, dates et devise formatées, cellules d'entrée colorées, colonnes dimensionnées au contenu. Feuilles en hébreu : réglez la feuille de droite à gauche.
5. Pour un travail de réparation : listez les problèmes trouvés (chiffres codés en dur, cellules fusionnées dans les données, formules incohérentes dans une colonne) avant de changer quoi que ce soit.
6. Testez avec deux lignes d'exemple à la main et comparez avec le résultat de la formule.

Résultat : le fichier, une courte note « comment utiliser » (quelles cellules changer), et la liste des contrôles.

Limites : n'écrasez jamais l'original de l'utilisateur - travaillez sur une copie. Ne supprimez pas de données ; marquez-les plutôt. Énoncez toute hypothèse (taux d'imposition, taux de change) dans une cellule d'entrée avec sa date.

Avant de présenter, vérifiez : pas d'erreurs de formule, les contrôles montrent tous OK, et changer une entrée met à jour les résultats.

Exemple - un budget mensuel : feuille d'entrées avec revenus et catégories, calcul par mois, une ligne de résultats « solde », et un contrôle que les totaux par catégorie égalent le total bancaire.
