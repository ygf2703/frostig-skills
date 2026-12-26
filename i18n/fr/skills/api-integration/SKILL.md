---
name: api-integration
description: "À utiliser lors de la connexion à une API externe ou à un webhook : lecture de la documentation de l'API, authentification et clés API, endpoints, gestion des erreurs, retries, pagination et limites de débit, ou débogage d'une intégration en échec."
category: dev
---

# Connexion à une API

## Quand l'utiliser
- Quand on connecte un service externe : paiements, e-mailing, cartes, IA, CRM ou toute autre API.
- Quand une connexion existante casse, renvoie des erreurs ou se heurte à une limite de débit.
- Avant de choisir un fournisseur, pour vérifier si son API fait vraiment ce qu'il faut.
- Pas quand il existe une connexion intégrée et approuvée qui fait déjà le travail ; on la préfère.

## Informations à verrouiller avant de commencer
- Ce qui doit se passer concrètement : lecture, écriture, synchronisation ou notification, et à quelle fréquence.
- La documentation officielle du fournisseur, la version de l'API et l'environnement de test s'il existe.
- Comment on se connecte : clé, OAuth ou signature, et qui est le propriétaire du compte.
- Les limites : volume attendu, coût par appel, et ce qu'il est interdit d'envoyer à l'extérieur.

## Étapes
1. Lisez la documentation officielle des endpoints concernés, pas seulement des exemples trouvés sur le web.
2. Vérifiez l'authentification, les autorisations et l'environnement Sandbox avant de toucher à des données réelles.
3. Faites un seul petit appel de test et lisez la réponse complète, en-têtes compris.
4. Cartographiez les champs : ce qui est envoyé, ce qui revient, ce qui est obligatoire, et ce qui se passe quand un champ manque.
5. Gérez la pagination jusqu'au bout ; la première page n'est pas l'ensemble des données.
6. Construisez la gestion des erreurs par type : authentification, entrée invalide, introuvable, serveur, limite de débit.
7. Lisez les limites de débit dans la documentation et respectez-les : file d'attente, attente et retry avec backoff.
8. Sur un 429, arrêtez et attendez selon les instructions du fournisseur ; ne réessayez ni immédiatement ni plus vite.
9. Journalisez sans secrets : heure, endpoint, statut et identifiant de requête.
10. Pour une écriture externe, ajoutez une clé d'idempotence quand c'est possible, pour ne pas créer de doublons.
11. Testez de bout en bout avec une entrée réelle en environnement de test, cas limites et échecs compris.
12. Documentez la connexion : endpoints, limites, coûts et que faire quand ça tombe.

## Clés et secrets
- Une clé se conserve uniquement dans le mécanisme de secrets approuvé ou dans les variables d'environnement, jamais dans le code.
- Ne collez pas une clé dans le chat, un log, une capture d'écran ou un fichier qui sera transmis.
- Une clé distincte par environnement, avec uniquement les autorisations minimales requises.
- Une clé qui a fuité se remplace immédiatement ; la supprimer du code ne suffit pas.
- Côté client, on ne met pas de clé secrète ; un appel sensible passe par un serveur.

## Règles d'or
- Source primaire : la documentation officielle et la réponse réelle, pas un vieux post ou un souvenir.
- Pas d'invention : un endpoint non testé est rapporté comme non testé.
- Vérification avant livraison : un appel réel, une erreur simulée et une limite de débit ont été testés.
- N'envoyez pas de données d'utilisateurs à un fournisseur sans besoin et autorisation explicites.
- On n'avale pas une erreur en silence ; l'utilisateur reçoit un message clair et le log reçoit les détails.
- Coûts et limites se vérifient avant l'activation, pas après la facture.

## Ce qui compte comme terminé
- La connexion fonctionne de bout en bout dans le bon environnement, avec une entrée réelle et des cas d'échec.
- Erreurs, pagination et limite de débit sont gérées et documentées.
- Aucun secret dans le code, le log ou un document ; la clé uniquement à l'endroit approuvé.
- On sait clairement ce que ça coûte, quelle est la limite et ce qui se passe quand le fournisseur tombe.
- Il y a un rapport de clôture : ce qui a été fait, ce qui n'a pas été envoyé ou activé, et comment cela a été vérifié.

## Pièges
- Construire sur un exemple trouvé sur le web, issu d'une ancienne version d'API déjà retirée.
- Ignorer la pagination et découvrir qu'il manque la moitié des données seulement chez le client.
- Un retry agressif sur un 429 qui aggrave le blocage et met le compte en danger.
- Supposer qu'un champ revient toujours ; les fournisseurs changent leurs réponses sans demander.
- Ne tester que le succès, pas l'échec, l'expiration du token ou une entrée partielle.
- Mettre une clé côté client parce que « c'est juste pour tester » et la laisser là.

## Rapport de clôture
- Ce qui a été fait : endpoints connectés, environnement et tests réussis.
- Ce qui n'a pas été envoyé : ce qui n'a pas été activé en production et ce qui attend une validation ou une clé.
- Comment cela a été vérifié : appels de test, erreurs testées et log sans secrets.
