---
name: admob-gentle-ads
description: Intégrer des publicités AdMob douces dans un jeu Frostig — publicités bonus récompensées que le joueur choisit et un seul interstitiel aux transitions de chapitre uniquement, pas de bannières, avec le consentement UMP et un pont AndroidAds WebView. À utiliser pour ajouter, brancher ou vérifier la monétisation dans un jeu.
category: games
---
# AdMob doux

## Quand l'utiliser
- Quand on ajoute des publicités à un nouveau jeu ou qu'on branche des publicités à un jeu existant.
- Quand on vérifie pourquoi une publicité ne se charge pas, ne s'affiche pas ou n'accorde pas de bonus.
- Après la publication en boutique, quand on relie l'application AdMob à la page de la boutique.

## La politique — non négociable
- Publicités douces uniquement : bonus au choix du joueur + transition de chapitre/monde. Pas de bannière.
- Pas de publicité au milieu d'un niveau, au milieu d'un morceau ou au milieu d'une action.
- Pas de publicité obligatoire pour continuer à jouer ; le jeu est complet même sans regarder aucune publicité.
- Fréquence limitée : une transition de chapitre est un événement rare, pas chaque écran de résultat.

## Types de publicités
- Rewarded : le joueur clique volontairement sur « bonus » et reçoit des pièces/un indice/une continuation en échange.
- Interstitial : une seule à une transition de chapitre ou de monde, à un point d'arrêt naturel.
- Pas de bannière, pas de publicité d'ouverture, pas de publicité dans les menus.

## Étapes
1. Créez une application AdMob séparée pour chaque jeu, avec des unités publicitaires séparées pour chaque type.
2. Des noms d'unités clairs selon le rôle, par exemple bonus-pièces et transition-chapitre.
3. Intégrez les identifiants de l'application et des unités dans la configuration de l'enveloppe, pas éparpillés dans le code du jeu.
4. Construisez un pont `AndroidAds` entre le jeu et l'enveloppe : demande de bonus, demande de transition, et réponse en retour.
5. Le jeu demande si une publicité est prête avant d'afficher un bouton bonus actif.
6. Le bonus n'est accordé qu'après un vrai événement de récompense du SDK, pas au clic ni à une fermeture anticipée.
7. Préchargement de la publicité suivante après l'affichage, sans bloquer le jeu en attente.
8. Échec de chargement ou pas d'inventaire : le bouton est désactivé en silence ou masqué, sans message d'erreur pour le joueur.
9. Activez UMP pour le consentement de confidentialité dans les régions requises, avant la première demande de publicité.
10. Testez en mode test avec des unités de test avant chaque version qui sort.
11. Mettez à jour la politique de confidentialité et Data safety dans la même version où les publicités entrent.
12. Après la publication en boutique, reliez l'application AdMob à la page officielle de la boutique.

## Expérience du joueur
- Le bouton bonus explique exactement ce qu'on reçoit, avant le clic.
- Après le visionnage, le bonus entre immédiatement et s'affiche clairement sur l'écran de résultat.
- Fermer une publicité de transition ramène exactement à l'endroit d'où l'on est parti, sans perdre de progression.
- Le son du jeu est coupé pendant une publicité et revient après.
- Pas de design trompeur qui fait cliquer sur une publicité par erreur.

## Tests
- Les unités de test se chargent et s'affichent, et la récompense n'arrive qu'une seule fois.
- Une fermeture anticipée d'une Rewarded n'accorde pas de bonus et ne casse pas l'écran.
- Une transition de chapitre affiche au maximum une publicité, et pas à chaque niveau.
- Sans réseau, le jeu fonctionne entièrement, et le bouton bonus ne se bloque pas.
- L'écran UMP apparaît là où c'est requis, et le choix est enregistré.
- Ce qui n'a pas été vérifié sur un vrai appareil avec un vrai inventaire est indiqué comme non vérifié.

## Règles d'or
- Publicités douces uniquement : bonus au choix + transition de chapitre, sans bannière. Toujours.
- Test de bout en bout avant livraison, y compris l'échec réseau et la fermeture anticipée.
- Pas de baratin : si l'inventaire n'est pas vérifié, on le dit et on ne promet pas de revenus.
- Changement de politique publicitaire ou ajout d'un nouveau type — uniquement avec l'approbation ponctuelle de Noam.
- Les identifiants publicitaires et les clés n'entrent pas dans les rapports publics ni dans un dépôt ouvert.
- Rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé, comment cela a été vérifié.

## Ce qui compte comme terminé (vérification)
- Les deux unités publicitaires fonctionnent en mode test, et le bonus n'est accordé que sur une vraie récompense.
- Pas de bannière et pas de publicité au milieu du jeu — vérifié dans le code et à l'usage.
- UMP, politique de confidentialité et Data safety sont à jour et cohérents.
- Après publication : le lien vers la boutique a été fait et vérifié dans la console AdMob.

## Pièges
- Accorder le bonus au clic au lieu de l'événement de récompense — économie cassée et falsification facile.
- Un Interstitial à chaque écran de résultat qui transforme la « transition de chapitre » en nuisance.
- Cliquer sur sa propre publicité lors de tests en direct — risque pour le compte.
- Oublier UMP ou une déclaration de données qui contredit le SDK en réalité.
- Un pont qui ne renvoie pas de réponse quand la publicité échoue, et le jeu attend pour toujours.
- Relier AdMob à la boutique avant que la page soit en ligne, ou à la mauvaise application.
