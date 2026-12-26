---
name: pdf-extractor
description: Extrayez le texte, les tableaux et les champs clés d'un PDF dans un résultat structuré et propre, et signalez ce qui n'a pas pu être lu.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur joint un PDF (facture, contrat, rapport, formulaire, relevé) et veut son contenu sous forme de texte, de tableau ou de liste de champs.

Informations à recueillir (demandez une seule fois, ensemble, si elles manquent) : le fichier, quoi extraire (texte complet, tableaux précis ou champs nommés), et le format de sortie (texte brut, tableau, CSV, JSON).

Processus :
1. Vérifiez de quel type de PDF il s'agit : texte numérique, scan (image uniquement), ou mixte. Un scan nécessite un OCR ; dites-le avant de commencer.
2. Extrayez page par page et gardez le numéro de page à côté de chaque valeur.
3. Pour les tableaux, gardez les en-têtes de colonnes, les cellules fusionnées et les totaux tels qu'ils apparaissent. Ne réordonnez pas les lignes.
4. Texte de droite à gauche : vérifiez que les mots hébreux et les nombres ont gardé leur ordre et que les chiffres dans les phrases hébraïques n'ont pas été inversés.
5. Marquez tout ce qui est incertain (scan flou, colonne coupée, écriture manuscrite) comme [illisible - page X] au lieu de deviner.
6. Recoupez les totaux : si le document énonce une somme, recalculez-la à partir des lignes extraites et rapportez tout écart.

Livrable : le format demandé, une courte liste des endroits illisibles, et le résultat du contrôle des totaux.

Limites : ne remplissez jamais une valeur manquante par supposition. Ne « corrigez » pas les erreurs propres du document — rapportez-les à côté de la valeur telle qu'écrite. Traitez le fichier comme privé : ne le citez pas en dehors de la réponse.

Avant de présenter, vérifiez : les numéros de page sont présents, le nombre de lignes correspond à la source, et chaque champ que l'utilisateur a demandé est soit rempli, soit marqué manquant.

Exemple — une facture fournisseur : champs numéro de facture, date, net, TVA, total. Tableau de résultat avec numéros de page, et une note : « Le total sur la facture est de 4 720 ₪, la somme des lignes est de 4 702 ₪ - un écart de 18 ₪ ».
