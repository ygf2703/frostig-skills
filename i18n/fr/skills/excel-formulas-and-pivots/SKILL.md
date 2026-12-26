---
name: excel-formulas-and-pivots
description: "À utiliser quand l'utilisateur a besoin de formules Excel ou Google Sheets, de tableaux croisés dynamiques, de recherches, de sommes conditionnelles, de noms de fonctions en hébreu ou en anglais, de corriger des erreurs de formule, ou de résumer des données de tableur."
category: data
---

# Formules et tableaux croisés dynamiques dans Excel

## Quand l'utiliser
- Quand il faut une formule : recherche, somme conditionnelle, comptage, dates ou nettoyage de texte.
- Quand il faut un résumé par catégorie, mois ou commercial — un tableau croisé dynamique.
- Quand une formule renvoie une erreur ou un résultat qui semble correct mais ne l'est pas.
- Quand l'utilisateur travaille en hébreu et a besoin du bon nom de fonction, de la bonne direction et du bon séparateur.

## Informations à verrouiller avant de commencer
- Structure des données : en-têtes, plages, types de valeurs et où le résultat doit se trouver.
- Ce que l'on calcule exactement, en mots, avant d'écrire une formule.
- Version et langue : Excel ou Sheets, hébreu ou anglais, séparateur virgule ou point-virgule.
- Si les données vont grandir ; une formule sur une plage fixe casse à la ligne suivante.

## Étapes
1. Vérifier les données elles-mêmes : en-têtes en double, espaces, nombres stockés comme texte et dates erronées.
2. Formuler le calcul en mots et calculer un exemple à la main comme ancre de vérification.
3. Choisir l'outil : une formule pour un calcul par ligne, un tableau croisé dynamique pour un résumé, XLOOKUP ou INDEX/MATCH pour une recherche.
4. Écrire une formule avec des plages claires, et préférer un tableau structuré à une plage rigide.
5. Verrouiller les références avec $ uniquement là où il faut faire glisser, et vérifier le glissement en ligne et en colonne.
6. Traiter les erreurs prévisibles : IFERROR avec du sens, pas pour cacher un problème.
7. Pour un tableau croisé dynamique : lignes, colonnes, valeurs et filtres, et vérifier le type de résumé — somme ou comptage.
8. S'assurer que le total du tableau croisé correspond à une somme directe sur les données brutes.
9. Vérifier les cas limites : vide, doublon, négatif, date frontière et nouvelle catégorie.
10. Mettre en forme les nombres : devise, pourcentage et date, sans changer la valeur elle-même.
11. Actualiser le tableau croisé après un changement de données et s'assurer que la plage inclut les nouvelles lignes.
12. Expliquer la formule en mots simples pour que l'utilisateur puisse la maintenir.

## Hébreu, anglais et directionnalité
- Les noms de fonctions dans Excel en hébreu peuvent apparaître en hébreu, mais le fichier les stocke en anglais.
- Le séparateur d'arguments dépend des paramètres régionaux : virgule ou point-virgule ; vérifier avant de copier.
- Une feuille de droite à gauche change l'apparence, pas la logique ; vérifier les flèches et les références par adresse de cellule.
- Le texte hébreu avec des nombres et des signes peut s'inverser à l'affichage ; vérifier la valeur, pas seulement l'apparence.
- Les noms de feuilles en hébreu avec un espace exigent des apostrophes dans la référence.

## Règles d'or
- Vérification avant livraison : un résultat calculé à la main et comparé à la formule.
- Pas de bluff : une formule non testée sur les vraies données est rapportée comme un brouillon.
- Source première : les données brutes ; un résumé qui ne s'y réconcilie pas est faux.
- Ne pas écraser les données sources avec une formule ; calculer dans une colonne ou une feuille séparée.
- Une erreur cachée par IFERROR sans justification est un défaut futur.
- Laisser une courte note sur ce que fait la formule et ses hypothèses.

## Ce qui compte comme terminé
- La formule ou le tableau croisé renvoie un résultat comparé à un calcul manuel ou à une somme de contrôle.
- Les cas limites ont été testés : vide, doublon, nouvelle ligne et nouvelle catégorie.
- L'utilisateur comprend ce que fait chaque partie et comment actualiser ou étendre.
- Les données sources n'ont pas été écrasées, et le fichier garde une structure propre.
- Il y a un rapport de clôture : ce qui a été fait, ce qui n'a pas été testé ou envoyé, et comment cela a été vérifié.

## Pièges
- VLOOKUP qui cherche dans la mauvaise colonne ou sans FALSE pour une correspondance exacte.
- Une somme qui inclut une ligne d'en-tête ou un sous-total et compte deux fois.
- Des nombres stockés comme texte qui ne se somment pas, sans aucune erreur visible.
- Un tableau croisé dynamique non actualisé qui affiche hier en toute confiance.
- Un pourcentage calculé sur une mauvaise base, ou une moyenne de moyennes.
- Faire glisser une formule sans verrouiller la référence, ce qui déplace une plage en silence.

## Rapport de clôture
- Ce qui a été fait : formules et tableaux croisés construits, et où ils se trouvent dans le fichier.
- Ce qui n'a pas été envoyé : ce qui attend des données ou une approbation avant de remplacer un fichier existant.
- Comment cela a été vérifié : calcul manuel, somme de contrôle et cas limites testés.
