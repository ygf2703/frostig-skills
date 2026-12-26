---
name: human-or-ai-images
description: À utiliser lors de la construction d'un pack d'images pour un jeu de devinette humain-ou-IA — moitié vraies photos de sources à licence libre avec crédit et licence enregistrés, moitié images IA super-réalistes sur les mêmes sujets, explication honnête par image, compression pour la taille de l'app. Se déclenche sur images humain ou IA, pack réel vs IA, stock gratuit avec licence, photos réalistes générées par IA pour jeu.
category: media
---
# Pack d'images humain-ou-IA

## Quand l'utiliser
- Quand on construit/étend un stock d'images pour un jeu de devinette « Humain ou IA ? » — le joueur devine si une image a été photographiée ou générée.
- Quand il faut un équilibre équitable : moitié réelles, moitié IA, sur les mêmes sujets et niveau de difficulté similaire.
- Pas pour des images promo de personnes identifiées — pour cela il y a real-asset-promo-media et les règles de ressemblance.

## Étapes
1. Définis sujets et niveaux de difficulté à l'avance : par exemple portrait, animal, paysage, nourriture, rue/ville, objet en gros plan. Pour chaque sujet planifie des paires — réelle et IA sur le même sujet, pour que la devinette ne soit pas tranchée par le sujet lui-même.
2. Moitié réelles d'une source libre uniquement : banques d'images à licence libre pour usage commercial dans une app. Pour chaque image note source, créateur/crédit comme requis, type de licence et lien vers la licence/la page de l'image.
3. Ne prends pas d'image réelle sans licence claire, même si trouvée en recherche d'images. Doute sur la licence — on passe à une autre image, on ne devine pas.
4. N'utilise pas de visages de personnes identifiées/célèbres dans les images réelles, ni d'images avec logos/marques saillants qui trahissent la source ou créent un problème de marque déposée.
5. Moitié IA super-réalistes sur les mêmes sujets : prompts visant une vraie photographie — lumière naturelle, légers défauts, profondeur de champ photographique — sans signes IA exagérés qui rendent la devinette trop facile, et sans perfection plastique.
6. Vérifie chaque image IA en pleine taille : mains/doigts, texte et panneaux, reflets, symétrie. Défaut trop saillant — on régénère ou on classe comme niveau de difficulté facile délibérément, pas par erreur.
7. Équilibre de difficulté : mélange faciles/moyennes/difficiles dans les deux moitiés. Si toutes les IA sont faciles et toutes les réelles difficiles, le jeu enseigne l'inverse de l'intention.
8. Explication honnête pour chaque image : pour chaque élément écris réponse (réel/IA) et explication courte et honnête — ce qui trahit ou pourquoi c'est difficile à savoir. L'explication doit être vraie pour l'image en fait, pas un modèle générique.
9. N'invente pas un signe qui ne se trouve pas dans l'image. Si une image IA est entièrement propre, l'explication le dit honnêtement et indique ce qu'on pouvait quand même vérifier.
10. Métadonnées ordonnées pour chaque élément : identifiant, sujet, niveau de difficulté, réponse, explication, et dans les réelles aussi crédit+licence+source. Sans cela le pack n'est pas maintenable ni auditable par le store.
11. Noms de fichiers neutres qui ne trahissent pas la réponse au joueur/développeur sans intention, par exemple img_001.jpg, la réponse uniquement dans les métadonnées.
12. Compression : réduis aux dimensions que l'app affiche vraiment et compresse en format/qualité qui gardent le réalisme sans gonfler le pack. Vérifie une image compressée en taille d'affichage — une compression qui crée des défauts peut trahir/confondre.
13. Uniformité d'affichage : ratio hauteur-largeur, recadrage et luminosité similaires entre réelles et IA, pour que le format ne devienne pas un indice. Retire les métadonnées de fichier (EXIF etc.) qui peuvent trahir la source.
14. Vérification de bout en bout : passe sur tout le pack comme un jeu — devine sans voir les réponses, vérifie que les explications correspondent, que l'équilibre est moitié-moitié, et qu'il n'y a pas de doublon de sujet/image.
15. Comptage et vérification finale : nombre de réelles = nombre d'IA (ou écart délibéré et documenté), pour chaque réelle crédit/licence, pour chaque élément explication. Il en manque un — le pack n'est pas terminé.
16. Livraison avec rapport de clôture : combien d'images, répartition, sources et licences, taille après compression, ce qui n'a pas été inclus et pourquoi, et comment vérifié. On ne téléverse pas au store/on ne publie pas sans approbation ponctuelle.

## Règles d'or
- Licence libre documentée pour chaque image réelle ; sans licence claire on n'utilise pas.
- Explication honnête pour chaque image, vraie pour l'image en fait. Pas de bluff de signes IA qui n'existent pas.
- Équilibre équitable : mêmes sujets, difficulté similaire, format uniforme — la devinette sur l'image, pas sur les indices autour.
- Pas de rouge dans les designs de cadre/interface autour du pack (les images elles-mêmes telles quelles) ; propre et simple.
- Vérification de bout en bout comme jeu avant livraison ; approbation ponctuelle avant publication/téléversement au store.

## Ce qui compte comme terminé (vérification)
- Moitié réelles avec crédit/licence/source notés, moitié IA sur les mêmes sujets.
- Pour chaque élément réponse et explication honnête vérifiée face à l'image en pleine taille.
- Noms de fichiers et format ne trahissent pas la réponse ; métadonnées trahissantes retirées.
- Compression aux dimensions d'affichage sans atteinte au réalisme ; taille du pack rapportée.
- Passage de jeu complet sans réponses réussi ; comptage vérifié ; rapport de clôture livré.

## Pièges
- Image « libre » de recherche sans licence documentée — risque pour le store et le jeu.
- IA avec mains/texte défectueux dans chaque image — le jeu est trop facile et n'enseigne qu'un indice.
- Explication modèle identique pour toutes les images, fausse pour certaines.
- Nom de fichier comme ai_cat.jpg qui trahit la réponse.
- Compression agressive qui crée des blocs seulement dans une moitié du pack — indice de format.
- Sujets complètement différents entre les moitiés, si bien que le sujet lui-même devine au lieu du joueur.

## Checklist de livraison
- [ ] Le brief et les faits ont été verrouillés depuis la source, sans donnée devinée.
- [ ] Les ressources réelles jointes apparaissent telles quelles.
- [ ] Pas de rouge dans le design, sauf logo client tel quel.
- [ ] Glyphes, frames/pleine taille et lisibilité mobile vérifiés.
- [ ] Vérification de bout en bout effectuée sur le fichier final lui-même.
- [ ] Rien n'a été envoyé/publié sans approbation ponctuelle de Noam.
- [ ] Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment vérifié.
- [ ] Faiblesses connues et ce qui attend indiqués par leur nom, sans bluff.
