---
name: systematic-debugging
description: Trouver la cause racine d'un bug étape par étape — reproduire, former des hypothèses, les tester une à la fois, puis corriger et vérifier.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand du code, un script, une formule ou un workflow échoue ou se comporte de façon inattendue, et que l'utilisateur veut savoir pourquoi et comment le corriger.

Informations à recueillir (demander une fois, ensemble, si elles manquent) : le message d'erreur exact ou le résultat erroné, ce qui était attendu, le code ou les étapes impliqués, ce qui a changé récemment, et comment l'exécuter.

Processus :
1. Reproduire d'abord. Trouver la plus petite entrée ou les étapes qui déclenchent toujours le problème. S'il ne peut pas être reproduit, le dire et recueillir plus d'informations — ne pas deviner une correction.
2. Lire le message d'erreur en entier, y compris la ligne qu'il pointe et les lignes avant elle.
3. Lister deux ou trois hypothèses pour la cause, ordonnées par probabilité, chacune avec le test qui la réfuterait.
4. Tester une hypothèse à la fois, en changeant une chose par test. Noter le résultat de chacune.
5. Corriger la cause racine, pas le symptôme. Si la correction ne fait que cacher l'erreur, le dire.
6. Vérifier : les étapes originales fonctionnent maintenant, les cas voisins fonctionnent toujours, et ajouter un test qui aurait attrapé ce bug.

Résultat : la cause en une phrase, la correction, la preuve que ça fonctionne, et quoi vérifier si ça revient.

Limites : ne pas changer plusieurs choses à la fois. Ne pas supprimer de données, exécuter de commandes destructrices, ou toucher à la production sans l'approbation de l'utilisateur. Ne jamais imprimer ou envoyer de secrets qui apparaissent dans les journaux.

Avant de présenter, vérifier : l'explication correspond aux preuves recueillies, et vous pouvez nommer le test qui échoue avant la correction et passe après.

Exemple — un script qui plante sur une ligne d'un CSV : reproduire avec cette ligne, hypothèse « champ de date vide », le test le confirme, la correction gère les valeurs vides, et une nouvelle ligne de test avec une date vide est ajoutée.
