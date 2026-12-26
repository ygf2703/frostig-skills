---
name: package-android-aab
description: Emballer un jeu HTML5 en un seul fichier comme Android App Bundle (AAB) signé avec un wrapper WebView léger, targetSdk/minSdk corrects, un keystore d'upload séparé par application, et un versionCode croissant. À utiliser pour préparer un jeu Frostig pour l'upload sur Google Play ou le reconstruire pour une mise à jour.
category: games
---
# Emballage AAB pour Android

## Quand l'utiliser
- Quand le jeu a été approuvé en aperçu en direct et que Noam a approuvé son emballage pour la boutique.
- Quand on sort une version de mise à jour d'un jeu déjà publié.
- Quand il faut vérifier que le paquet est signé, valide et prêt pour l'upload sur Play Console.

## Approche
- Wrapper WebView local et léger autour du fichier du jeu, sans couches superflues.
- Le jeu lui-même reste un fichier unique dans les assets de l'application (`assets`).
- Si un outil d'emballage externe est bloqué (téléchargements, réseau, versions), on passe à un wrapper local et on ne reste pas coincé.
- On ne modifie pas le jeu pendant l'emballage ; une correction de contenu retourne au skill de construction et à un nouveau test.

## Étapes
1. Assurez-vous que le jeu a passé un test headless et le retour de Noam avant de toucher à l'emballage.
2. Fixez un identifiant de paquet stable et unique pour l'application. Après publication, on ne peut pas le changer.
3. Fixez un `minSdk` prudent qui couvre les appareils courants, et un `targetSdk` à jour selon l'exigence de la boutique.
4. Définissez un nom de version lisible par un humain (`versionName`) et un numéro de version entier (`versionCode`).
5. À chaque nouvel upload, on augmente le `versionCode` — même si on n'a changé qu'un texte ou une icône.
6. Construisez le wrapper WebView : chargement du fichier local, JavaScript activé, plein écran.
7. Connectez uniquement des ponts minimaux : publicités, vibration, sauvegarde — chaque pont documenté et encadré.
8. Icône, nom d'application et écran d'ouverture de la vraie marque, sans rouge dans le design.
9. Créez une clé de signature (upload keystore) séparée pour chaque application. On ne partage pas une clé entre jeux.
10. Construisez un AAB signé en mode release, pas debug, et vérifiez son contenu avant l'upload.
11. Installez ou exécutez le paquet autant que l'environnement le permet, et jouez une partie complète.
12. Emballez un paquet de livraison : AAB, graphismes de boutique, textes, et fichier de notes de version.

## Clé de signature — le traitement le plus sensible
- La clé est séparée pour chaque application, avec un mot de passe fort qui n'est écrit ni dans le code ni dans le dépôt.
- On sauvegarde le fichier de clé à deux endroits séparés dès la création, avant le premier upload.
- On n'envoie pas de clé ni de mot de passe par chat, e-mail ou dans un paquet diffusé plus loin.
- Les mises à jour doivent être signées avec la même clé ; la perte d'une clé peut bloquer les mises à jour.
- Dans le rapport, on indique seulement que la clé a été créée et sauvegardée — sans chemins sensibles ni mots de passe.

## Vérifications du paquet
- Le paquet est signé avec la bonne clé et en mode release, et la signature a été vérifiée avec un outil officiel.
- Le `versionCode` est supérieur à la dernière version uploadée, et le `versionName` correspond aux notes.
- Le jeu se charge depuis les assets locaux même sans réseau, et tous les écrans fonctionnent.
- Le retour arrière Android se comporte sensiblement et ne ferme pas le jeu au milieu d'un niveau.
- Rotation de l'écran, passage en arrière-plan et retour ne réinitialisent pas la progression.
- La taille du paquet est raisonnable ; les assets lourds sont compressés ou retirés s'ils ne sont pas utilisés.

## Règles d'or
- Test de bout en bout avant livraison : un paquet qui n'a pas été exécuté n'est pas livré comme « prêt ».
- Pas de bluff : si un build échoue ou s'il manque un outil, on le dit d'avance et on propose une alternative.
- L'upload sur la boutique est une publication — seulement après approbation ponctuelle de Noam.
- Un asset réel joint est le matériel lui-même ; on ne remplace pas un logo ou une musique par un graphisme généré.
- Après 17:00, ce qui n'est pas urgent est reporté à demain.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment cela a été vérifié.

## Ce qui compte comme terminé (vérification)
- Un fichier AAB signé existe, avec version et `versionCode` documentés dans le rapport.
- La clé est sauvegardée à deux endroits, et cela a été vérifié — pas seulement planifié.
- Le jeu a été joué depuis le paquet ou le wrapper, et le résultat a été consigné.
- Ce qui n'a pas été vérifié sur un vrai appareil est indiqué explicitement comme non vérifié.

## Pièges
- Réutiliser un `versionCode` — la boutique rejette l'upload.
- Un `targetSdk` plus ancien que l'exigence actuelle — l'upload est bloqué au dernier moment.
- Une clé pour tous les jeux, ou une clé sans sauvegarde — risque inutile pour tout le catalogue.
- Des permissions superflues dans le manifeste qui soulèvent des questions à la relecture et dans Data safety.
- Une WebView qui charge depuis le réseau au lieu des assets, et casse chez un joueur sans connexion.
- Changer l'identifiant de paquet après publication en pensant que « c'est juste un nom » — c'est une nouvelle application.
