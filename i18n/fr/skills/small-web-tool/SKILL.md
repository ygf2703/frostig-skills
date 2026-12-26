---
name: small-web-tool
description: Construire et livrer un petit outil web à usage unique de bout en bout. À utiliser pour une page utilitaire ciblée, un convertisseur ou un téléchargeur, en le vérifiant avec une vraie entrée y compris la sortie téléchargée, en l'hébergeant, et en écrivant un texte de lancement à voix personnelle.
category: web
---
# Petit outil web de bout en bout

## Quand l'utiliser
- Quand Noam demande un petit outil ciblé : convertisseur, téléchargeur, générateur ou une page de service qui fait une chose bien.
- Quand un outil existant échoue chez Noam et qu'il faut le reproduire, le corriger et le revérifier.
- Quand on prépare un outil pour un hébergement public et un texte de lancement pour lui.

## Principe directeur
- Première version : une seule source que Noam a choisie, une seule action centrale. Chaque source supplémentaire apporte ses propres problèmes de blocage, de connexion et de format. Un outil étroit qui fonctionne vaut mieux qu'un large qui échoue sur le chemin principal.
- Les petites options que Noam demandera probablement ensuite (longueur de sortie, copie de lien) ne s'ajoutent qu'après que le flux central a passé un test sur la surface de livraison.

## Étapes
1. Définissez la surface de livraison avant de construire : site statique autonome, aperçu, ou page que Noam héberge. Les règles réseau de la surface déterminent où une récupération externe peut se faire.
2. Traitez une récupération côté client vers un autre site comme non prouvée jusqu'à ce qu'elle tourne sur la surface elle-même. Une API qui répond depuis le shell, ou un message d'erreur poli sur une page bloquée, sont un échec — pas un passage.
3. Si la surface bloque la sortie directe, déplacez la résolution et le téléchargement côté serveur ou vers un chemin approuvé, et servez au navigateur une copie de la même origine. Limitez la récupération serveur aux hôtes, types de fichiers et tailles dont l'outil a vraiment besoin ; un lien collé est une entrée non fiable.
4. S'il n'y a aucun chemin qui peut récupérer depuis la surface choisie — on le dit avant de construire et on propose une autre surface ou forme d'hébergement, au lieu de livrer un outil dont l'action centrale ne tourne pas là où Noam l'ouvre.
5. Construisez le flux complet : collage de l'entrée, approbation, aperçu, choix du format et des options, conversion, et téléchargement ou copie du résultat.
6. Testez le build livré lui-même avec une entrée réelle et représentative, à travers chaque étape que Noam traversera. Ouvrez la sortie et vérifiez qu'elle est ce qu'elle prétend : un fichier animé est vraiment animé, à la taille et à la durée déclarées. Un bouton de téléchargement cliqué sans erreur ne prouve pas que le fichier est correct.
7. Testez aussi les entrées d'échec : lien sans média utilisable, lien déformé, source non prise en charge. Chacune reçoit un message clair dans la langue de l'interface, pas un blocage ni une erreur brute.
8. Une étape que l'environnement de test ne peut pas exécuter compte comme non vérifiée, jamais comme passée. Soit on la vérifie d'une autre manière sur la même surface, soit on présente l'outil comme non vérifié et on indique exactement quelle étape n'a pas été testée.
9. Un export autonome pour hébergement statique est un autre build si son câblage change. Exécutez l'export exact tel qu'il sera hébergé, ou dites explicitement qu'il n'a pas été exécuté. Gardez les instructions d'export conformes à la source actuelle.
10. Vérifiez la destination de publication avant de promettre un upload : un compte connecté ne prouve pas la permission de créer un nouveau site ou dépôt. Préparez une alternative d'avance — l'unique étape que Noam doit faire, et un paquet emballé prêt — pour que le travail ne reste pas coincé.
11. Après que l'outil fonctionne, écrivez un texte de lancement à voix personnelle d'histoire, pas un avis technique : « On m'a demandé, alors j'ai construit un outil simple... » Envoi et publication seulement avec approbation ponctuelle.

## Règles d'or
- Test de bout en bout avant livraison, avec une vraie entrée y compris téléchargement et ouverture de la sortie. « Prêt à tester » sans un tel test échoue.
- Quand Noam signale un échec, on le reproduit sur la surface de livraison avant de changer quoi que ce soit, on corrige la cause, et on relance la même entrée de bout en bout.
- Pas de bluff : on sépare la version testée de la version destinée à l'hébergement, et on indique ce qui n'a pas été testé.
- Publication et diffusion seulement avec approbation ponctuelle, et dans le périmètre approuvé uniquement.

## Ce qui compte comme terminé (vérification)
- Le flux complet a été exécuté sur la surface de livraison avec une vraie entrée, et la sortie a été ouverte et vérifiée.
- Les entrées d'échec ont été testées et renvoient un message clair.
- L'export pour hébergement a été exécuté tel qu'il sera hébergé, ou il a été indiqué qu'il n'a pas été exécuté.
- Rapport de clôture : ce qui a été vérifié, sur quelle surface, ce qui reste non testé, et ce qui n'a pas été envoyé/pas publié.

## Pièges
- Construire sur une récupération navigateur qui sera bloquée sur la surface de livraison et le découvrir chez Noam.
- Tester en laboratoire et supposer que ça marchera en hébergement public.
- Ajouter des sources et des options avant que le cœur fonctionne.
- Promettre un upload vers une destination sans vérifier la permission de création.
- Un texte de lancement technique et sec au lieu d'une courte histoire personnelle.

## Checklist de livraison
- [ ] La surface de livraison a été définie avant la construction et ses règles réseau sont connues.
- [ ] La récupération externe a été prouvée sur la surface elle-même, pas seulement en local.
- [ ] La récupération serveur est limitée aux hôtes, types et tailles requis.
- [ ] Une vraie entrée a été exécutée de bout en bout : collage, approbation, aperçu, choix, conversion, téléchargement.
- [ ] La sortie a été téléchargée, ouverte et vérifiée par rapport à la promesse (format, taille, durée, animation).
- [ ] Chaque format et chaque option ont été testés, pas seulement le défaut.
- [ ] Un lien déformé renvoie un message clair dans la langue de l'interface.
- [ ] Un lien sans média utilisable renvoie un message clair, pas un blocage.
- [ ] Une source non prise en charge renvoie un message clair, pas une erreur brute.
- [ ] Le bouton de copie de lien, s'il y en a un, copie vraiment le bon lien.
- [ ] L'export pour hébergement a été exécuté tel qu'il sera hébergé, ou il a été indiqué qu'il ne l'a pas été.
- [ ] La destination de publication et la permission de création ont été vérifiées avant de promettre un upload.
- [ ] Un paquet de secours emballé existe si la création est bloquée.
- [ ] Un texte de lancement à voix personnelle est prêt, en attente d'approbation ponctuelle.

## Exemple de texte de lancement
- Ouverture personnelle : « On m'a demandé, alors j'ai construit un outil simple qui... »
- Une phrase sur ce que fait l'outil et à qui il fait gagner du temps.
- Un lien clair, sans liste de fonctionnalités techniques.
- Fin par une invitation à essayer et à dire ce qui manque, sans promesses non vérifiées.
