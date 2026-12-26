---
name: ai-data-safety
description: "Décider quelles données peuvent être mises en sécurité dans les outils d'IA et les chatbots : secrets, mots de passe, clés API, données clients et employés, dossiers financiers et médicaux, anonymisation, expurgation, et choix d'outils d'IA d'entreprise approuvés. À utiliser quand l'utilisateur veut coller un document, une feuille de calcul, du code, un contrat ou une liste de clients dans ChatGPT/Claude/Gemini ou demande si partager des données avec une IA est sûr."
category: security
---

# Sécurité de l'information dans le travail avec l'IA

## Quand l'utiliser
- Avant de coller un document, un tableau, du code, un contrat ou une correspondance dans un outil d'IA.
- Question « a-t-on le droit de mettre ça dans le chat ? » sur des informations clients/employés/finances.
- Construire une procédure d'équipe : quel outil d'IA est approuvé et pour quel type d'information.
- Travailler avec des données sensibles à analyser, résumer ou reformuler.
- Choisir un outil : public, professionnel/d'entreprise, ou local — selon la sensibilité de l'information.

## Avant de commencer
- Classifier l'information : publique, interne, sensible, secrète — avant de coller quoi que ce soit.
- Vérifier s'il existe un outil d'entreprise approuvé avec un accord de confidentialité et de non-entraînement sur les données.
- Identifier les identifiants : noms, numéros d'identité, téléphones, e-mails, numéros de compte, adresses.
- En cas de doute sur la classification — traiter comme sensible et s'arrêter pour clarifier.

## Étapes
1. Demander : cette information aurait-elle le droit d'être envoyée à une partie externe ? Si non — on ne la colle pas dans un outil public.
2. Chercher les secrets : mots de passe, clés API, jetons, clés privées — on les retire toujours, sans exception.
3. Retirer ou remplacer les identifiants personnels : nom → « client A », numéros → fourchettes, dates précises → mois/année.
4. Réduire au minimum nécessaire à la tâche : le paragraphe pertinent, pas tout le dossier.
5. Vérifier les métadonnées des fichiers : auteur, historique de modifications, feuilles cachées, commentaires.
6. Adapter l'outil à la sensibilité : public seulement pour du public ; sensible seulement pour un outil d'entreprise approuvé ou local.
7. Vérifier les réglages de l'outil : entraînement sur les données, historique des conversations, partage et conservation.
8. Formuler la demande sans exposer de contexte identifiant superflu sur le client/l'organisation.
9. Vérifier la sortie avant usage : inventions, fuite de détails retirés, citations sensibles.
10. Si un secret a été collé par erreur : le remplacer/l'annuler immédiatement, pas seulement supprimer la conversation.
11. Documenter une courte décision : ce qui a été saisi, dans quel outil, avec quelle anonymisation.
12. Pour une équipe : publier une liste « interdit/autorisé/seulement dans l'outil d'entreprise » avec des exemples.

## Règles de fer
- Les secrets n'entrent pas dans l'IA : mots de passe, clés, jetons, codes de vérification — jamais.
- Les informations clients identifiantes n'entrent pas dans un outil public, même « juste un instant ».
- Anonymisation réelle : il ne suffit pas de supprimer un nom s'il reste des détails identifiants uniques.
- Approbation avant action externe : téléverser un fichier vers un service externe exige l'approbation du propriétaire de l'information.
- Pas d'esbroufe : si on ne connaît pas la politique de l'outil, on vérifie ou on ne téléverse pas.
- Test avant livraison : relire le texte collé une fois de plus avant l'envoi.
- La sortie d'IA peut être fausse ; on ne s'y fie pas pour des chiffres/contrats sans vérification à la source.

## Ce qui compte comme terminé
- [ ] L'information a été classifiée et l'outil choisi selon la sensibilité.
- [ ] Secrets et identifiants ont été retirés ou remplacés, et les métadonnées aussi ont été vérifiées.
- [ ] Seul le minimum nécessaire a été saisi.
- [ ] La sortie a été vérifiée avant usage ou envoi ultérieur.
- [ ] Si un secret a été exposé — il a été remplacé/annulé et documenté.
- [ ] Rapport de clôture : ce qui a été fait, ce qui n'a pas été téléversé, et comment cela a été vérifié.

## Pièges
- Capture d'écran contenant dans les marges des noms, des notifications ou des onglets identifiants.
- Tableau « anonyme » avec une ligne unique qui identifie la personne immédiatement.
- Code avec une clé API dans un fichier de configuration ou dans l'historique de versions.
- Outil « gratuit » qui s'entraîne sur l'entrée ; on vérifie les réglages et les conditions, on ne suppose pas.
- Coller un contrat entier quand on n'a besoin que d'une clause.
- Partager un lien vers une conversation contenant des informations sensibles avec qui n'a pas besoin de la voir.
- Supprimer la conversation après l'exposition d'un secret au lieu d'annuler le secret lui-même.

## Modèle de rapport de clôture
- Fait : ce qui a été vérifié et ce qui a été décidé.
- Non envoyé/non modifié : ce qui reste à la décision de l'utilisateur.
- Vérifié au moyen de : la source, le contrôle ou le recalcul.
