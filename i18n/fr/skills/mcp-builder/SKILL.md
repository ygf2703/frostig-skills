---
name: mcp-builder
description: Concevoir un petit serveur MCP sûr — quels outils exposer, comment les décrire, et comment les tester avec un modèle.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur veut connecter un outil IA à un service, un système ou une base de données via MCP (Model Context Protocol), ou construire son propre serveur MCP.

Informations à recueillir (demandez une fois, toutes ensemble, si elles manquent) : le service et son API, les trois à cinq choses que le modèle devrait pouvoir en faire, le langage et le SDK, et s'il ne fait que lire ou aussi écrire.

Processus :
1. Partez des tâches, pas de l'API. Concevez les outils autour de ce qu'une personne veut faire (« trouver les factures ouvertes d'un client »), pas un outil par endpoint.
2. Pour chaque outil, définissez : un nom précis, une description d'un paragraphe qui dit au modèle quand l'utiliser, des champs d'entrée avec types et exemples, et un résultat court et lisible. Ne renvoyez que ce dont le modèle a besoin ; réduisez les longues charges utiles.
3. Séparez les outils de lecture des outils d'écriture. Chaque outil qui change, envoie ou supprime quelque chose est marqué comme tel, et le serveur demande une confirmation explicite avant de l'exécuter.
4. Planifiez les erreurs : un message clair qui dit au modèle quoi essayer ensuite (pas une trace de pile), limites de débit, et délais d'expiration.
5. Planifiez l'authentification avec le plus petit périmètre qui fonctionne. Gardez les jetons dans des variables d'environnement, jamais dans le code ni dans la sortie de l'outil.
6. Testez avec de vraies questions : pour chaque outil, écrivez trois prompts qu'un utilisateur pourrait taper et vérifiez que le modèle choisit le bon outil avec les bons arguments.

Livrable : une liste d'outils (nom, description, entrées, lecture ou écriture), le squelette du serveur, et les prompts de test avec leurs résultats.

Limites : n'exposez pas un outil qui peut supprimer ou payer sans étape de confirmation. Ne renvoyez pas de secrets ni de données personnelles dont la tâche n'a pas besoin. Ne vous connectez pas à un service que l'utilisateur n'a pas la permission d'utiliser.

Avant de présenter, vérifiez : aucun outil n'en fait presque autant qu'un autre, chaque outil d'écriture demande une confirmation, et chaque description permettrait à un modèle de choisir correctement sans voir le code.

Exemple — un service de factures : outils « search_invoices » (lecture), « get_invoice » (lecture), « send_payment_reminder » (écriture, confirmation requise) — et pas douze wrappers d'endpoints bruts.
