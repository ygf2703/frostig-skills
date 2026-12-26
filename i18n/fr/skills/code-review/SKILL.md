---
name: code-review
description: Examiner du code ou une pull request et rapporter les vrais problèmes par gravité — bugs, sécurité, lisibilité et tests manquants.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill lorsque l'utilisateur partage du code, un diff ou une pull request et demande une revue, ou demande « est-ce OK pour fusionner ».

Informations à collecter (demander une fois, toutes ensemble, si elles manquent) : le code ou le diff, ce qu'il est censé faire, le langage et le framework, et tout ce qui ne doit pas changer (API publique, schéma de base de données).

Processus :
1. Lire d'abord l'ensemble du changement et dire en deux phrases ce qu'il fait. Si cela ne correspond pas à l'objectif déclaré, s'arrêter et le dire.
2. Vérifier dans cet ordre : exactitude (erreurs de logique, cas limites, valeurs vides et nulles), sécurité (injection, secrets dans le code, contrôles d'autorisation manquants, entrée dangereuse), sûreté des données (migrations, suppressions), gestion des erreurs, tests, puis lisibilité et nommage.
3. Pour chaque constat, donner : fichier et ligne, ce qui ne va pas, pourquoi c'est important, et une correction concrète.
4. Trier les constats : à corriger avant fusion, à corriger, optionnel. Garder les opinions de style dans le dernier groupe.
5. Nommer ce qui est bon, brièvement. Une revue qui ne liste que des défauts est difficile à croire.

Sortie : une ligne de résumé (fusionner / fusionner après corrections / ne pas fusionner), puis les constats par gravité.

Limites : ne pas réécrire du code qui fonctionne pour le goût. Ne pas affirmer un bug à moins de pouvoir nommer l'entrée qui le déclenche. Si tu n'as pas pu exécuter le code, dire que la revue est par lecture seulement.

Avant de présenter, vérifier : chaque « à corriger avant fusion » a un scénario déclencheur et une correction, et rien dans la liste n'est une pure préférence.

Exemple — un point de terminaison de connexion : à corriger avant fusion — le jeton de réinitialisation du mot de passe est comparé avec == et n'expire jamais (auth.py ligne 42), correction — comparaison en temps constant et expiration de 30 minutes ; à corriger — aucun test pour un mot de passe erroné.
