---
name: netlify-deploy
description: Déployer un site statique ou un petit outil web sur Netlify par déploiement ZIP manuel. À utiliser pour créer un site Netlify nommé, téléverser un ZIP de déploiement avec ou sans Functions, vérifier l'URL publique, ou mettre à jour un site d'aperçu existant sans toucher aux autres sites.
category: web
---
# Déploiement Netlify manuel

## Quand l'utiliser
- Quand on met en ligne un petit outil web, une page d'aperçu ou un site statique en hébergement public sur Netlify.
- Quand on met à jour un site d'aperçu existant avec une version corrigée.
- Quand l'outil a besoin de Functions côté serveur, par exemple la résolution d'un lien ou un téléchargement que le navigateur ne peut pas effectuer directement.

## Avant de commencer
- Vérifiez l'accès au compte Netlify de Noam par la voie qu'il a approuvée pour cette tâche. Ne supposez pas une connexion existante et ne demandez pas de mot de passe dans le chat.
- Vérifiez si le site existe déjà et sous quel nom. Un nouveau site reçoit un nom clair et convenu ; on ne crée pas de site en double pour le même outil sans nécessité.
- On ne touche pas aux autres sites du compte : pas de suppression, pas de changement de réglages, pas de transfert de domaine, sans approbation ponctuelle explicite.

## Étapes
1. Construisez le produit final localement et vérifiez-le tel qu'il sera hébergé : fichiers statiques, chemins relatifs, et page d'entrée correcte. L'export pour hébergement est une construction séparée — exécutez-le avant le téléversement.
2. S'il y a des Functions, placez-les dans la structure que le ZIP attend à côté des fichiers statiques, et vérifiez que chaque chemin de fonction est appelé depuis l'interface au bon chemin. Limitez chaque fonction de récupération aux hôtes, types de fichiers et tailles dont l'outil a besoin ; l'entrée utilisateur n'est pas fiable.
3. Emballez un ZIP de déploiement propre : uniquement les fichiers du site et les fonctions, sans fichiers sources superflus, sans secrets, clés ni fichiers d'environnement. Vérifiez le contenu du ZIP avant le téléversement.
4. Créez un nouveau site au nom convenu, ou choisissez le site d'aperçu existant à mettre à jour. Assurez-vous deux fois que c'est le bon site avant le déploiement — déployer sur le mauvais site écrase un site en production.
5. Effectuez le déploiement manuel du ZIP et attendez la fin du déploiement, pas seulement du téléversement. Une erreur de construction ou de fonction est un échec, même si les fichiers sont montés.
6. Vérifiez publiquement à l'adresse du site : ouvrez l'URL en visiteur externe, exécutez le flux central avec une vraie entrée, téléchargement et ouverture du résultat compris, et vérifiez sur mobile et sur ordinateur.
7. Testez au moins une entrée en échec à l'adresse publique, pas seulement localement. Ce qui fonctionne localement et est bloqué en hébergement est un échec de livraison.
8. Si le déploiement a échoué ou si la vérification a échoué, corrigez et redéployez sur le même site, puis revérifiez le même flux à l'adresse publique.
9. Rapportez à Noam : nom du site, adresse publique, ce qui a été déployé, ce qui a été vérifié à l'adresse en production, et ce qui n'a pas été testé. Publication de l'adresse plus loin ou diffusion — uniquement avec approbation ponctuelle.

## Règles d'or
- On ne touche pas aux autres sites du compte. Le périmètre du déploiement est un seul site indiqué.
- Contrôle de bout en bout avant livraison : une adresse publique qui n'a pas été exécutée avec une vraie entrée n'est pas « en ligne et prête ».
- Pas de bluff : un déploiement terminé sans erreur ne prouve pas que l'outil fonctionne ; la vérification à l'adresse en production le prouve.
- Aucun secret dans le ZIP : pas de clés, pas de jetons, pas de fichiers d'environnement. Si une fonction a besoin d'un secret, il se définit dans les réglages du site avec l'approbation de Noam, il ne s'emballe pas dans un fichier.
- Nom de site et adresse rapportés exactement tels qu'ils sont, sans raccourcir ni deviner.

## Ce qui compte comme terminé (vérification)
- Le déploiement s'est terminé avec succès sur le bon site, et l'adresse publique s'ouvre.
- Le flux central a été exécuté à l'adresse en production avec une vraie entrée, et le résultat a été téléchargé et ouvert.
- Les Functions, s'il y en a, répondent à l'adresse en production et pas seulement localement.
- Les autres sites du compte n'ont pas été modifiés.
- Compte rendu de clôture : ce qui a été fait, ce qui n'a pas été envoyé/diffusé, et comment cela a été vérifié.

## Pièges
- Déployer sur le mauvais site et écraser le site en production d'un autre outil.
- Emballer tout un dossier de projet avec secrets et fichiers sources au lieu d'un produit propre.
- Déclarer « en ligne » sur la base d'un message de déploiement sans ouvrir l'adresse publique.
- Des Functions qui fonctionnent localement mais dont le chemin dans le ZIP est faux, de sorte qu'en hébergement elles renvoient 404.
- Créer un nouveau site à chaque correction au lieu de mettre à jour le site d'aperçu existant, et perdre l'adresse que Noam teste déjà.
- Partager l'adresse à l'extérieur avant l'approbation ponctuelle de Noam.

## Checklist de déploiement
- [ ] Accès au compte vérifié par la voie que Noam a approuvée pour la tâche.
- [ ] Bon site identifié : nouveau au nom convenu ou existant à mettre à jour.
- [ ] Les autres sites du compte ne seront pas touchés.
- [ ] Produit vérifié localement tel qu'il sera hébergé, page d'entrée et chemins compris.
- [ ] Functions dans la bonne structure du ZIP et leurs chemins correspondent à l'interface.
- [ ] Récupération serveur limitée aux hôtes, types et tailles requis.
- [ ] Contenu du ZIP vérifié : uniquement fichiers du site et fonctions, sans secrets ni sources superflues.
- [ ] Déploiement terminé avec succès, pas seulement le téléversement.
- [ ] Adresse publique s'ouvrant en visiteur externe.
- [ ] Flux central exécuté à l'adresse en production avec une vraie entrée.
- [ ] Résultat téléchargé depuis l'adresse en production, ouvert et vérifié.
- [ ] Entrée en échec testée à l'adresse en production et renvoyant un message clair.
- [ ] Vérifié sur mobile et ordinateur.
- [ ] Compte rendu prêt : nom du site, adresse exacte, ce qui a été vérifié, ce qui n'a pas été diffusé.

## Traitement d'un échec de déploiement
1. Lisez l'erreur de déploiement ou de fonction telle quelle, sans deviner.
2. Corrigez la cause dans le produit ou dans la structure du ZIP.
3. Redéployez uniquement sur le même site.
4. Revérifiez le même flux à l'adresse publique avant de rapporter un succès.
