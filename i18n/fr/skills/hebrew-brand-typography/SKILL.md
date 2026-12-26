---
name: hebrew-brand-typography
description: Construire un système typographique hébreu pour un brand book - rôles de Heebo et Assistant, échelle, graisses et règles de mélange du latin.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill pour le chapitre typographie d'un brand book hébreu, ou chaque fois que les matériaux d'une marque mélangent polices, tailles et graisses sans méthode.

Entrées à collecter (demande une fois, ensemble, si manquantes) : où la marque apparaît principalement (site, print, présentations, social), s'il y a de longs textes de lecture (articles, rapports), et toute police que le propriétaire aime ou déteste.

Rôles des polices (système par défaut - on ne change qu'avec justification documentée) :
- Heebo est la police des titres et de l'affichage : graisses 700-900 pour les titres, 500 pour les sous-titres. Elle est géométrique, stable, et se lit avec autorité en grandes tailles.
- Assistant est la police du texte : 400 pour le corps, 600 pour les accents, 300 uniquement pour texte grand et calme. Ses formes légères et humanistes restent lisibles en longs paragraphes et petites tailles.
- Les deux polices couvrent hébreu et latin, donc une phrase bilingue siège dans la même famille sans couture visible. On garde le latin dans la même famille, sauf si le brand book fixe un appariement latin délibéré.
- Charge les deux depuis Google Fonts avec subset hébreu ; en CSS définis les replis : font-family:'Heebo',Arial,sans-serif.

Échelle de tailles - un ratio pour toute la marque. Défaut : échelle modulaire de 1.25 depuis corps 18px : légende 14px, corps 18px, H4 à 22px, H3 à 28px, H2 à 35px, H1 à 44px, affichage 55px et plus. Documente l'échelle choisie dans le dossier avec un exemple vivant pour chaque niveau, en vrais mots de la marque - jamais de lorem ipsum.

Règles spécifiques à l'hébreu (c'est là que la plupart des marques hébraïques cassent) :
- Hauteur de ligne : 1.6-1.75 pour texte courant, 1.15-1.25 pour titres. Les lettres hébraïques sont denses et compactes ; des lignes serrées en texte courant deviennent des bandes.
- Jamais d'espacement de lettres en hébreu (letter-spacing). Un espacement qui semble raffiné en latin casse les formes de mots en hébreu. Besoin d'air ? Augmente taille ou graisse.
- Le gras existe - utilise Heebo 700/900 ou Assistant 600/700. Ne simule jamais le gras avec contour ou double impression.
- Chiffres et séquences latines dans un texte hébreu restent LTR : enveloppe-les dans un span avec class nommé .ltr (direction:ltr; unicode-bidi:embed) ou dans bdi, pour que « מבצע 50% עד 30.11 » ne s'inverse pas.
- La ponctuation appartient à la phrase hébraïque : un point en fin de phrase siège au bout gauche de la ligne en RTL, guillemets en style hébreu, et le tiret entre chiffres - on décide et on documente dans le dossier.
- Alignement : texte hébreu aligné à droite ou centré - jamais justified avec de grands écarts de mots, et jamais texte courant aligné à gauche dans une page RTL.

Processus :
1. Attribue les rôles des polices et documente en tableau : niveau / police / graisse / taille / hauteur de ligne.
2. Construis le spécimen d'échelle avec de vraies phrases de la marque.
3. Écris les règles spécifiques à l'hébreu comme liste à faire/à ne pas faire de la marque, chaque règle avec petit exemple visuel.
4. Ajoute les exemples de texte mixte dont la marque a vraiment besoin : prix, dates, numéros de téléphone, noms de produits en anglais.

Sortie : le chapitre typographie - tableau des rôles, spécimen d'échelle complet, règles de l'hébreu avec exemples, et extrait CSS qui implémente le système (dir="rtl", propriétés logiques comme margin-inline-start, et la class nommée .ltr).

Limites : au plus deux familles de polices dans le système. Chaque taille dans le dossier doit venir de l'échelle documentée - sans tailles uniques. Si un médium ne peut vraiment pas utiliser Heebo ou Assistant (client e-mail, plateforme fermée), définis l'alternative de repli (Arial Hebrew ou system sans) dans le dossier au lieu de la laisser dériver.

Avant de présenter, vérifie : chaque niveau du tableau apparaît dans le spécimen, aucun texte hébreu n'a d'espacement de lettres, et au moins une ligne d'exemple mélange hébreu avec chiffres et un mot en anglais sans casser la direction.

Exemple - marque de conseil financier : H1 « הכסף שלך, בסדר » en Heebo 800 à 44px et hauteur de ligne 1.2, corps en Assistant 400 à 18px et hauteur de ligne 1.7, et le chiffre « 12.4% » enveloppé dans .ltr à l'intérieur de la phrase hébraïque.
