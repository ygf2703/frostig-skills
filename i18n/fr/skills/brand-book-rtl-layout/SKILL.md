---
name: brand-book-rtl-layout
description: Structure et design du document de charte de marque lui-même en RTL complet - ordre des chapitres, grille, couverture et pages d'échantillons.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand vous assemblez le document de charte de marque après que les chapitres stratégie, couleur, typographie et logo sont prêts, ou quand une charte de marque existante ressemble à la traduction d'un modèle anglais.

Entrées à collecter (demandez une fois, ensemble, si elles manquent) : les chapitres approuvés (positionnement, voix, couleur, typographie, logo), le format final (PDF pour e-mail, impression, ou page web), et la taille de page (A4 paysage est le défaut recommandé pour la lecture à l'écran).

Ordre des chapitres (le flux standard - on ne s'en écarte qu'avec une raison) :
1. Couverture : nom de la marque, le logo, promesse en une ligne, couleurs de la marque - et rien d'autre.
2. Double page d'ouverture : histoire de la marque en 5-7 lignes, dans la voix de la marque elle-même.
3. Stratégie : positionnement, promesse, valeurs, personas, personnalité.
4. Logo : versions, espace libre, tailles minimales, mauvais usage.
5. Couleur : rôles de la palette, proportions, tableau de contraste.
6. Typographie : rôles des polices, échantillon de l'échelle, règles de l'hébreu.
7. Langage visuel supplémentaire : style photographique, règles d'illustration ou motif graphique, icônes.
8. Voix : règles de ton et réécritures avant/après.
9. Applications : l'identité au travail sur de vrais points de contact.
10. Page de clôture : coordonnées, liste des fichiers, version et date.

Règles de construction en RTL (le cœur du skill) :
- La direction n'est pas un réglage d'alignement. On construit le document avec dir="rtl" / reliure à droite dès la première page : le logo sur la couverture se place là où l'œil du lecteur hébreu atterrit en premier (en haut à droite), l'histoire se lit de droite à gauche, et les doubles pages s'ouvrent du côté gauche.
- La grille reflète les conventions du LTR : les marges extérieures dans un livre hébreu sont à gauche, les marges de reliure à droite. On utilise les propriétés logiques en CSS (margin-inline-start, padding-inline-end) ou des règles en miroir dans le logiciel de mise en page - jamais un fichier anglais inversé.
- Numéros de page, titres courants et flux de lecture se déplacent de droite à gauche ; les onglets de chapitres se placent sur le bord extérieur (le gauche).
- Diagrammes, chronologies et flèches dans la charte coulent dans le sens hébreu : un diagramme de processus commence à droite et coule vers la gauche.
- Sur les pages à contenu mixte (codes hex, noms de fichiers en anglais, noms de polices) on garde les séquences latines en LTR dans le flux hébreu - on les isole dans un span avec .ltr ou un bdi pour que les valeurs ne se renversent pas.

Design de la charte elle-même : la charte doit porter la marque qu'elle décrit. On la conçoit dans les polices et la palette de la marque, mais avec retenue - la charte est une vitrine, pas un carnaval : un élément de mise en valeur par double page, un espace blanc généreux, et des échantillons plus grands que l'interprétation.

Pages d'échantillons : les pages couleur présentent des échantillons en taille réelle avec hex/RGB/nom ; les pages typographie présentent chaque niveau à sa taille réelle avec une vraie phrase de la marque ; les pages logo présentent le diagramme d'espace libre avec le x mesuré.

Export : PDF avec polices incorporées, RGB pour un document écran (on note les valeurs CMYK séparément si la marque imprime), nom de fichier au format brand-book-<brand>-v1.pdf, et la version et la date sur la page de clôture.

Résultat : la charte de marque assemblée dans le format choisi, RTL complet, portant la marque, avec les dix chapitres dans l'ordre.

Limites : pas d'éléments décoratifs qui ne font pas partie du langage de la marque elle-même. Ne réduisez pas les échantillons pour compresser plus de texte - raccourcissez le texte. Si un chapitre n'est pas encore approuvé, laissez-le dehors et marquez la charte comme brouillon au lieu d'envoyer un substitut.

Avant la présentation, vérifiez : ouvrez le fichier exporté et feuilletez-le comme un lecteur - chaque double page se lit de droite à gauche, aucune valeur latine ne s'est renversée, chaque échantillon est à sa taille réelle, et la charte n'utilise que les polices et couleurs de la marque elle-même.

Exemple - couverture de charte d'une marque de café : l'icône en haut à droite, « Un café de bon matin » comme ligne de promesse dans le Heebo 800 de la marque, une seule bande terracotta en bas, et le numéro de version petit sur la page arrière.
