---
name: password-and-2fa-hygiene
description: "Mettre en place l'hygiène des mots de passe : mots de passe uniques, gestionnaire de mots de passe, passkeys et authentification à deux facteurs (2FA/MFA), codes de récupération et manipulation sûre des codes. À utiliser quand l'utilisateur demande au sujet de mots de passe faibles ou réutilisés, du choix d'un gestionnaire de mots de passe, de l'activation du 2FA, des applications d'authentification, des codes SMS, des passkeys, ou de la sécurisation d'un compte après une fuite."
category: security
---

# Hygiène des mots de passe et authentification à deux facteurs

## Quand l'utiliser
- L'utilisateur utilise le même mot de passe à plusieurs endroits ou un mot de passe faible/prévisible.
- Choix d'un gestionnaire de mots de passe et migration des comptes vers lui.
- Activation de l'authentification à deux facteurs (2FA) ou passage aux clés d'accès (passkeys).
- Après une fuite de données, un soupçon de piratage ou une alerte de connexion depuis un nouvel appareil.
- Ordre de priorité : e-mail principal, banque, réseaux sociaux, comptes de travail.

## Avant de commencer
- On ne demande pas et on ne reçoit pas de mots de passe ni de codes d'authentification par chat — en aucune circonstance.
- On cartographie les comptes par sensibilité, sans consigner les mots de passe eux-mêmes dans aucun fichier.
- On s'assure de l'accès à l'e-mail principal et au téléphone de récupération, avant de changer quoi que ce soit.
- On décide d'un seul gestionnaire de mots de passe et d'un mot de passe maître fort et unique pour lui.

## Étapes
1. Choisissez un gestionnaire de mots de passe reconnu, installez-le sur le téléphone et l'ordinateur, et activez le verrouillage biométrique.
2. Créez un mot de passe maître long (phrase de passe) qu'on retient par cœur ; on ne l'utilise nulle part ailleurs.
3. Commencez par l'e-mail principal : mot de passe unique long créé dans le gestionnaire + authentification à deux facteurs.
4. Préférez une application d'authentification ou une passkey au SMS, quand c'est possible ; le SMS vaut mieux que rien.
5. Conservez les codes de récupération dans un endroit sûr et pas seulement sur le téléphone — impression dans un coffre/tiroir verrouillé.
6. Passez compte par compte par priorité : banque, travail, réseaux, achats, services.
7. Pour chaque compte : mot de passe unique du gestionnaire, 2FA, et vérification des détails de récupération à jour.
8. Supprimez les mots de passe enregistrés dans le navigateur/sur des notes après que le gestionnaire fonctionne et a été vérifié.
9. Activez dans le gestionnaire la vérification des mots de passe faibles, doublés et divulgués, et traitez les constats.
10. Fixez un rappel trimestriel : revue des nouveaux comptes et des permissions, sans remplacement routinier inutile.
11. Pratiquez une connexion depuis le début pour vous assurer que le gestionnaire et le 2FA fonctionnent vraiment.
12. Résumez ce qui est terminé et ce qui reste, selon la liste des comptes.

## Règles d'or
- Un mot de passe par compte ; pas de réutilisation, même avec un petit changement.
- On ne partage les codes d'authentification avec personne — même pas avec un « représentant », une « banque » ou un « support ».
- On n'envoie pas de mots de passe par chat, e-mail ou capture d'écran.
- Approbation avant action externe : un changement de mot de passe/réglage dans un compte ne se fait qu'avec l'approbation de l'utilisateur.
- Vérification avant livraison : connexion réelle après chaque changement, avant de passer à la suite.
- Pas de bluff : si un compte ne prend pas en charge le 2FA, on le dit et on renforce ce qu'on peut.
- Le mot de passe maître n'est pas consigné dans un fichier ordinaire et n'est pas conservé dans le cloud sans protection.

## Ce qui compte comme terminé
- [ ] Gestionnaire de mots de passe actif et synchronisé sur tous les appareils.
- [ ] E-mail principal et banque avec mot de passe unique + 2FA.
- [ ] Codes de récupération conservés dans un endroit sûr et accessible en urgence.
- [ ] Pas de mots de passe doublés ou faibles dans le rapport du gestionnaire, ou il y a un plan de traitement.
- [ ] Une vraie connexion à au moins un compte central a été testée.
- [ ] Rapport de clôture : ce qui a été fait, ce qui n'a pas été changé, et comment cela a été vérifié.

## Pièges
- Changer tous les mots de passe en un jour et se verrouiller hors des comptes ; on travaille par étapes.
- 2FA par SMS seulement quand le téléphone peut être volé ou le numéro subir un SIM swap.
- Codes de récupération conservés seulement sur le même téléphone perdu.
- Gestionnaire de mots de passe sans sauvegarde/récupération — un mot de passe maître oublié verrouille tout.
- Un « mot de passe fort » court et compliqué au lieu d'un long et unique du gestionnaire.
- Approuver une demande de connexion 2FA que l'utilisateur n'a pas initiée — on marque comme fraude et on change le mot de passe.
- Partager un compte familial avec le même mot de passe au lieu d'un coffre partagé dans le gestionnaire.

## Modèle de rapport de clôture
- Fait : ce qui a été vérifié et ce qui a été décidé.
- Pas envoyé/pas changé : ce qui reste à la décision de l'utilisateur.
- Vérifié au moyen de : la source, le test ou le compte de retour.
