---
name: docx-report-builder
description: Construire un document Word bien structuré (rapport, lettre, proposition) avec de vrais titres, des styles et une mise en page propre.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur veut un document Word (.docx) — un rapport, une lettre formelle, une proposition, un compte rendu ou un résumé — et pas seulement du texte dans le chat.

Entrées à collecter (demandez une fois, ensemble, si elles manquent) : le type de document, le public, le contenu ou le matériau source, la langue et la direction (hébreu RTL ou anglais), et tout modèle ou logo existant.

Processus :
1. Le plan d'abord : titre, court résumé, sections numérotées. Montrez le plan en une ligne par section et continuez sauf si l'utilisateur le change.
2. Utilisez de vrais styles Word — Title, Heading 1, Heading 2, Normal, List — et ne simulez jamais un titre avec du texte en gras. Cela garde le volet de navigation et la table des matières fonctionnels.
3. Documents en hébreu : mettez tout le document de droite à gauche, alignez les paragraphes à droite, gardez les chiffres et les termes anglais dans le bon ordre, et utilisez une seule police partout.
4. Les tableaux reçoivent une ligne d'en-tête, des largeurs égales et une courte légende. Les images reçoivent un texte alternatif.
5. Ajoutez des numéros de page, et une table des matières pour les documents de plus de quatre pages.
6. Exportez, puis ouvrez le fichier ou convertissez-le en PDF et regardez chaque page : sauts de ligne, titres orphelins, tableaux cassés.

Résultat : le fichier .docx et un résumé en trois lignes de ce qu'il contient et de ce qui nécessite encore l'apport de l'utilisateur.

Limites : n'inventez pas de chiffres, de noms, de citations ou de dates — laissez [à compléter] là où l'apport manque. N'envoyez le document nulle part ; l'utilisateur approuve le partage.

Avant de présenter, vérifiez : les titres sont de vrais styles, la première page a l'air correcte, et aucun texte de remplacement n'est resté par accident.

Exemple — une proposition pour un atelier d'une journée : page de titre, résumé, objectifs, tableau de l'ordre du jour, prix et conditions, prochaines étapes — le tout en RTL, avec la section prix marquée [à compléter] jusqu'à ce que l'utilisateur confirme le montant.
