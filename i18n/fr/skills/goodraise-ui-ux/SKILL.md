---
name: goodraise-ui-ux
description: Travaillez sur l'UI/UX et la couche interface de GoodRaise pour les campagnes de collecte de fonds d'organisations à but non lucratif. À utiliser pour les parcours du constructeur de campagne, les types de campagnes ambassadeurs/récompenses/dons, les écrans d'analytique, les rapports de statut et les corrections d'interface poussées pour revue.
category: product
---
# GoodRaise — UI/UX et couche interface

## Quand l'utiliser
- Quand on travaille sur l'interface GoodRaise : constructeur de campagne, écrans de contrôle et d'analytique, page donateur, ou corrections UI/UX.
- Quand il faut une revue produit, un rapport de statut ou des propositions d'amélioration de l'interface.
- Quand on touche aux différences entre les types de campagnes ou aux formulations de paiement et de confiance dans l'interface.

## Ce qu'est le produit et quel est le message
- GoodRaise est un système intelligent de gestion de campagnes de collecte pour les organisations à but non lucratif, que Noam et Ran ont construit.
- Le message central : toute la gestion de la campagne au même endroit, sous les yeux du responsable de campagne — du design à la personnalisation et au suivi des données, jusqu'au soutien analytique à la prise de décision, avec un soutien opérationnel si nécessaire.
- Trois types de campagnes : ambassadeurs, récompenses et page de don. Le responsable choisit un type, et les valeurs et l'analytique changent en conséquence. Les résultats et l'analytique des ambassadeurs et des récompenses diffèrent l'un de l'autre, et le lien entre les types doit être vérifié, pas supposé.
- Le type est choisi dans le constructeur et verrouillé après la création d'un brouillon ; pas de passage entre types. Le côté ambassadeurs se distingue par l'attribution d'ambassadeur, le classement, les groupes, les prix et l'analytique ambassadeurs sans indicateurs de récompenses.

## Répartition du travail
- Ran sur le backend, et il connectera la plateforme à AWS quand elle sera prête. Noam et Lehav sur l'UI/UX et la couche interface.
- On ne construit pas et on ne promet pas une couche backend (donateurs, reçus, autorisations, réinitialisation de mot de passe) dans un travail d'interface ; on marque explicitement la dépendance au backend.
- Une donnée qui ne vient pas du backend ne s'invente pas dans l'interface. On affiche un état vide ou « pas assez de données » au lieu d'un chiffre inventé.

## Étapes
1. Lisez l'état actuel du produit avant un changement : ce qui est en ligne, ce qui est désactivé, ce qui attend le backend. Une base de données désactivée face à l'application produit des statuts contradictoires et une sauvegarde locale — ce ne sont pas nécessairement des défauts du produit, et on ne les rapporte pas comme tels sans vérification auprès de Noam.
2. Revue en lecture seule quand c'est la demande : pas de création, d'édition, de publication ni de paiement. Les identifiants d'accès temporaires se conservent uniquement dans un stockage sécurisé ; un mot de passe envoyé dans le chat ne s'utilise pas et on recommande de le changer.
3. Chaque changement d'interface découle du message central : le responsable de campagne voit-il et gère-t-il tout au même endroit, sous les yeux, dans sa campagne ?
4. Vérifiez chaque type de campagne séparément : champs, KPI, analytique et cas limites (récompense épuisée, campagne terminée, trop peu de dons pour un score de santé).
5. Formulations de paiement et de confiance : paiement sécurisé et directement à l'organisation, en formulation générique sans nom de fournisseur, sauf si Noam a validé un fournisseur effectivement connecté. On n'invente pas une connexion de paiement qui n'existe pas, et on n'affiche pas un logo de fournisseur comme preuve de connexion.
6. Les champs de confiance (article 46, commissions, annulation) s'affichent quand ils sont remplis de données, pas comme une promesse vide. Modèle de tarification sans chiffres inventés.
7. Vérifiez le mobile : débordement des tableaux, formulaires longs, et bouton d'action accessible. Corrigez puis revérifiez sur le même écran.
8. Poussée vers main uniquement dans l'ampleur que Noam a validée. Après la poussée : le build passe, et vérification en direct de ce qui peut être vérifié en direct ; ce qui n'a été vérifié que dans le code est indiqué comme tel.
9. Rapport uniquement dans l'ampleur que Noam a demandée : quand il demande un rapport de statut actuel uniquement — sans mentionner ce qui a été fait, sans extensions. Quand il réduit à « seulement notre partie » — seulement notre partie.

## Règles d'or
- N'inventez rien sur les connexions : une connexion de paiement, un backend ou une donnée en direct non vérifiés — on dit que ce n'est pas vérifié.
- Un exemple de campagne réelle se présente en formulation précise : si la campagne n'a pas tourné sur GoodRaise, on ne prétend pas qu'elle a tourné dessus.
- Validation ponctuelle avant un envoi, une publication ou une poussée au-delà de l'ampleur validée.
- Vérification avant livraison : un écran corrigé est revérifié, mobile et état vide compris.
- Pas de rouge dans les designs, sauf les logos existants auxquels on ne touche pas.

## Ce qui compte comme terminé (vérification)
- Le changement se voit dans l'interface, dans les trois types de campagnes pertinents, ou il est indiqué où il n'a pas été vérifié.
- Pas de nom de fournisseur de paiement ni d'affirmation de connexion non validée ; la formulation est générique et sécurisée-directe-à-l'organisation.
- Le build passe ; la vérification en direct a été faite pour ce qui est possible, et le reste est marqué « vérifié dans le code uniquement ».
- Rapport de clôture dans l'ampleur que Noam a demandée : ce qui a été fait, ce qui n'a pas été envoyé, comment cela a été vérifié — ou un rapport de statut actuel uniquement s'il l'a demandé ainsi.

## Pièges
- Rapporter un défaut produit qui est en fait une base de données désactivée ou une campagne que Noam n'a pas encore fermée.
- Afficher l'analytique récompenses dans une campagne ambassadeurs ou l'inverse.
- Laisser un ancien nom de fournisseur de paiement sur un écran après l'avoir retiré des autres — on scanne toutes les surfaces.
- Promettre une vérification en direct du côté récompenses sans campagne récompenses en direct ; elle dépend d'un premier client avec une liste de récompenses.
- Étendre un rapport au-delà de l'ampleur que Noam a réduite.

## Checklist pour chaque changement d'interface
- [ ] L'état actuel a été lu : ce qui est en ligne, ce qui est désactivé, ce qui attend le backend.
- [ ] Le changement sert le message central : tout au même endroit sous les yeux du responsable.
- [ ] Vérifié en campagne ambassadeurs : attribution, classement, groupes, prix, analytique.
- [ ] Vérifié en campagne récompenses : liste des récompenses, récompense épuisée, revenu des récompenses.
- [ ] Vérifié en page de don : montants, confiance, étape de paiement générique et sécurisée.
- [ ] État vide vérifié : pas de campagnes, campagne terminée, peu de dons.
- [ ] Le score de santé affiche « pas assez de données » quand il n'y a pas de base, pas un chiffre inventé.
- [ ] Les champs article 46, commissions et annulation ne s'affichent que quand ils sont remplis.
- [ ] Mobile vérifié : les tableaux ne débordent pas, formulaire utilisable, bouton accessible.
- [ ] Pas de nom de fournisseur de paiement ni d'affirmation de connexion non validée sur aucun écran.
- [ ] Pas de rouge dans le design, sauf les logos existants.
- [ ] Le build passe ; ce qui a été vérifié en direct et ce qui ne l'a été que dans le code sont séparés dans le rapport.
- [ ] Le rapport dans l'ampleur que Noam a demandée uniquement, sans extensions.

## Formulations de statut
- Correct : « Vérifié dans le code et le build ; la vérification en direct attend une campagne récompenses d'un premier client. »
- Incorrect : « Le côté récompenses fonctionne » quand cela n'a pas été testé sur une campagne en direct.
- Correct : « La donnée ne vient pas du backend, donc l'étiquette ne s'affiche pas. »
- Incorrect : inventer une valeur dans l'interface pour que l'écran ait l'air plein.
