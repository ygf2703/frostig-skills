---
name: website-preview-qa
description: Auditer un aperçu de site avant de le présenter pour jugement ou remplacement. À utiliser pour un QA systématique par clics sur ordinateur et mobile, liens cassés, boutons morts, révélations au survol/toucher, formulaires, téléchargements, et rapport de défauts.
category: web
---
# Vérification d'aperçu de site (QA avant jugement)

## Quand l'utiliser
- Avant de présenter un aperçu de site à Noam pour jugement, comparaison avec une autre version ou approbation du remplacement d'un site en ligne.
- Après la construction d'une nouvelle page, un changement de navigation, ou l'ajout de boutons et de liens.
- Quand Noam dit « vérifie chaque bouton et lien avant que je juge » — c'est ce skill.
- Un aperçu qui semble terminé mais contient des boutons morts gaspille le jugement demandé. On vérifie avant, pas après.

## Étapes
1. Cartographier tous les éléments interactifs de chaque page dans le périmètre : navigation, boutons, cartes, logos, images qui fonctionnent comme lien, filtres, menus, formulaires, téléchargements, lecteurs média, et révélations au survol/clic.
2. Cliquer réellement sur chaque élément dans l'aperçu rendu, en largeur ordinateur et en largeur téléphone. La seule lecture du code ne prouve pas qu'un bouton fonctionne — couches, scripts et mise en page responsive cassent un lien qui semble valide.
3. Vérifier que chaque bouton arrive à la destination que son étiquette promet : pages internes et ancres, sites externes, pages de produits, documents, vidéos et actions de contact (e-mail, téléphone, message).
4. Les formulaires et liens de contact se vérifient par destination, pas par envoi. On n'envoie qu'avec des données de test que Noam a approuvées pour cette destination. Un formulaire non envoyé compte comme « destination vérifiée uniquement », pas « livraison vérifiée ».
5. Vérifier chiffres et titres face au contenu : un titre qui promet un nombre d'éléments, d'étapes ou de produits doit correspondre à ce qui est affiché.
6. Vérifier les révélations au survol sur ordinateur et leur équivalent au clic sur mobile. Un contenu qui n'apparaît qu'au survol doit être accessible au toucher, et un clic ne doit pas activer par erreur le lien en dessous.
7. Pendant les clics, marquer tout ce qui est coupé, chevauchant, sans rapport ou visuellement cassé dans l'une des largeurs. Un défaut visuel trouvé lors de la vérification fait partie du résultat, pas une tâche séparée.
8. Corriger chaque défaut dans le périmètre approuvé, puis cliquer de nouveau sur les boutons corrigés. Les éléments que Noam a marqués comme intouchables (logos de tiers et leurs couleurs) ne se changent pas — on rapporte un défaut là au lieu de corriger.
9. Si l'aperçu est censé remplacer un site en ligne, comparer bouton par bouton avec le site en ligne. Un bouton qui fonctionnait en ligne et est cassé dans l'aperçu est une régression, même si le design est meilleur.
10. S'assurer que la voie d'action principale de la page est visible et cliquable depuis chaque section, pas seulement depuis le titre.

## Règles d'or
- Vérification de bout en bout avant livraison. On ne livre pas un aperçu à la vérification de Noam avant de l'avoir vérifié nous-mêmes.
- Pas de bluff : on ne prétend pas « tout fonctionne » à partir d'une vérification partielle. On indique les pages, largeurs ou boutons non vérifiés et pourquoi.
- Travail sur copie/aperçu uniquement ; on ne touche pas au site en ligne sans approbation ponctuelle.
- Envoi d'un formulaire, d'un message ou d'un e-mail dans le cadre d'un test — uniquement avec approbation ponctuelle et avec des données de test.

## Ce qui compte comme terminé (vérification)
- Un rapport en chiffres auxquels on peut se fier : combien de boutons cliqués, combien ont échoué, ce qui a été corrigé et revérifié, ce qui échoue encore ou n'a pas pu être vérifié.
- Chaque bouton vérifié dans les deux largeurs, ou indiqué explicitement où non.
- Liens cassés, destinations erronées et révélations au survol/clic documentés et corrigés ou rapportés comme ouverts.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, et comment vérifié.

## Pièges
- Se contenter de lire le HTML et déclarer que les liens sont valides.
- Vérifier seulement sur ordinateur et manquer menu, survol ou débordement de tableau sur mobile.
- Envoyer un vrai formulaire à un client comme « test ».
- Corriger le logo d'un client ou sa couleur de marque pour « aligner » le design.
- Rapporter « vérifié » sur une page qui ne s'est pas ouverte, ou compter un bouton vu mais non cliqué.
- Oublier téléchargements et fichiers : un bouton de téléchargement cliqué sans erreur ne prouve pas que le fichier est le bon — on l'ouvre.

## Checklist de clics
- [ ] Menu principal : chaque élément, y compris sous-menus, sur ordinateur et mobile.
- [ ] Boutons d'action : chaque bouton de chaque section arrive à la destination que l'étiquette promet.
- [ ] Cartes et images-liens : clic sur toute la surface de la carte, pas seulement sur le texte.
- [ ] Logos : survol sur ordinateur, clic sur mobile, sans activer le lien en dessous.
- [ ] Filtres et recherche : chaque option renvoie du contenu ou un état vide clair.
- [ ] Formulaires : destination vérifiée, champs obligatoires marqués, erreur claire en hébreu.
- [ ] Téléchargements : le fichier se télécharge, s'ouvre, et c'est le fichier que l'étiquette promet.
- [ ] Liens e-mail, téléphone et message : bonne destination, sans envoi réel.
- [ ] Ancres internes : défilement vers la bonne section, sans masquage sous un en-tête fixe.
- [ ] Liens externes : s'ouvrent à la bonne destination et pas sur une page d'erreur.
- [ ] Les chiffres dans les titres correspondent au nombre d'éléments affichés.
- [ ] Pas de texte coupé, de chevauchement ou de débordement horizontal sur mobile.
- [ ] Comparaison avec le site en ligne quand l'aperçu est censé le remplacer.

## Modèle de rapport
- Vérifiés : X boutons et liens, sur Y pages, sur ordinateur et mobile.
- Échecs : Z — détail court pour chacun.
- Corrigé et revérifié : détail.
- Encore ouvert ou impossible à vérifier : détail et raison.
- Non envoyé : formulaires et messages non envoyés dans le cadre du test.
