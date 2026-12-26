---
name: account-security-audit
description: "Auditer la sécurité des comptes e-mail, banque, réseaux sociaux, cloud et travail : appareils connectés, sessions actives, autorisations d'applications tierces, options de récupération, statut 2FA et réglages de partage. À utiliser quand l'utilisateur demande de vérifier la sécurité des comptes, de voir qui a accès, de nettoyer les autorisations, de trouver des appareils inconnus, ou de sécuriser les comptes après une frayeur."
category: security
---

# Audit de sécurité des comptes

## Quand l'utiliser
- Revue périodique des comptes centraux : e-mail, banque, cloud, réseaux, travail.
- Soupçon d'intrusion étrangère, alerte nouvel appareil ou activité inconnue.
- Après changement de téléphone/ordinateur, départ d'un employé ou fin de collaboration.
- Avant de connecter un nouveau service ou d'accorder une autorisation à une application externe.
- Quand l'utilisateur ne sait pas qui a accès à quoi.

## Avant de commencer
- Liste des comptes par sensibilité ; on commence par l'e-mail principal, clé de récupération.
- On ne demande pas mots de passe ou codes ; l'utilisateur se connecte lui-même et rapporte ce qu'il voit.
- On définit le périmètre : quels comptes on vérifie maintenant et lesquels plus tard.
- On conserve une documentation des constats sans secrets : compte, constat, action, statut.

## Étapes
1. Pour chaque compte : vérifie que l'authentification à deux facteurs est active et son type ; absente — on l'active selon le skill des mots de passe.
2. Vérifie appareils connectés et sessions actives ; appareil inconnu — déconnexion immédiate.
3. Vérifie applications tierces et autorisations OAuth ; on retire ce qui n'est pas utilisé.
4. Vérifie les informations de récupération : e-mail et téléphone à jour, codes de récupération conservés en sécurité.
5. Vérifie règles de transfert/filtres dans l'e-mail — un transfert caché est un signe classique de piratage.
6. Vérifie les partages : fichiers, dossiers, calendriers et documents partagés « à quiconque a le lien ».
7. Vérifie les autorisations administrateur/propriétaire dans les comptes professionnels ; on retire qui n'en a plus besoin.
8. Vérifie alertes de sécurité et historique des connexions : lieux et horaires anormaux.
9. Classe les constats : critique (accès étranger), important (pas de 2FA), maintenance (ancienne autorisation).
10. Traite le critique immédiatement : déconnexion des sessions, changement de mot de passe, activation 2FA, vérification des dégâts.
11. Fixe une date pour le prochain audit et une liste de suivi pour ce qui a été reporté.
12. Résume en tableau court : compte, état, actions effectuées, ce qui reste ouvert.

## Règles d'or
- Approbation avant action externe : déconnexion d'appareil, retrait d'autorisation ou changement de réglage — uniquement avec l'approbation de l'utilisateur.
- On ne touche pas à un compte qui n'est pas celui de l'utilisateur ou qu'il n'a pas l'autorisation de vérifier.
- Pas de bluff : un constat non vérifié est marqué « non vérifié », pas « correct ».
- Vérification avant livraison : après déconnexion/retrait, on s'assure que le changement a bien été enregistré.
- Sans secrets dans la documentation : on ne note pas mots de passe, codes ou liens de récupération.
- Soupçon de piratage actif avant tout : on arrête l'audit et on traite l'incident.
- On ne supprime pas de preuves avant documentation s'il y a soupçon d'acte criminel.

## Ce qui compte comme terminé
- [ ] Chaque compte du périmètre vérifié : 2FA, appareils, autorisations, récupération, partages.
- [ ] Appareils et autorisations inconnus déconnectés/retirés ou marqués pour décision.
- [ ] Constats classés avec responsable et date de traitement.
- [ ] Changements vérifiés dans les réglages après leur exécution.
- [ ] Date d'audit répété fixée.
- [ ] Rapport de clôture : ce qui a été fait, ce qui n'a pas été vérifié/changé, et comment cela a été vérifié.

## Pièges
- Vérifier les réseaux sociaux et oublier l'e-mail principal — il contrôle la récupération de tout.
- Retirer une autorisation d'application qui casse une intégration professionnelle active ; vérifier avant.
- Déconnecter l'appareil de l'utilisateur lui-même et l'enfermer dehors.
- Ignorer les règles de transfert dans l'e-mail et les signatures/modèles modifiés.
- Partage « à quiconque a le lien » dans un document sensible oublié depuis longtemps.
- Audit unique sans suivi ; les autorisations s'accumulent à nouveau.
- Marquer « sécurisé » sur la base d'un sentiment au lieu de vérifier réellement les réglages.

## Modèle de rapport de clôture
- Fait : ce qui a été vérifié et décidé.
- Non envoyé/non changé : ce qui reste à la décision de l'utilisateur.
- Vérifié au moyen de : la source, le contrôle ou le compte revérifié.
