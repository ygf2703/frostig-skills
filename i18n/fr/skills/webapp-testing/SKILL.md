---
name: webapp-testing
description: Planifier et exécuter des tests structurés pour une page web ou une application, et écrire des rapports de bug clairs avec étapes de reproduction.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur a un site web, une page d'atterrissage ou une application web et demande de la tester, de vérifier qu'elle fonctionne, ou de trouver ce qui est cassé avant le lancement.

Informations à recueillir (demandez une fois, toutes ensemble, si elles manquent) : l'adresse ou le fichier, les principaux parcours utilisateur (s'inscrire, acheter, contacter), navigateurs et appareils pris en charge, et tout compte de test.

Processus :
1. Listez les parcours utilisateur et, pour chacun, le chemin heureux et au moins deux échecs : champ vide, mauvais format, double clic, connexion lente, bouton retour.
2. Vérifiez les bases sur chaque page : se charge sans erreurs de console, liens et boutons fonctionnent, formulaires valident et montrent un message clair, images ont un texte alt.
3. Vérifiez sur un écran taille téléphone et un écran desktop. Pages en hébreu : mise en page droite-à-gauche, pas de texte coupé, formulaires alignés correctement.
4. Vérifiez les bases d'accessibilité : navigation au clavier seulement, focus visible, contraste lisible, étiquettes sur chaque champ.
5. Consignez chaque échec comme un bug : titre, étapes de reproduction, résultat attendu, résultat réel, taille d'écran, et référence de capture d'écran.
6. Après les corrections, retestez seulement les éléments échoués et un parcours voisin.

Livrable : un tableau de tests (parcours, cas, réussi/échoué) et une liste de bugs par gravité.

Limites : ne testez que des pages que l'utilisateur possède ou a la permission de tester. N'utilisez jamais de vraies données client ni de vrais paiements — utilisez des comptes de test et des cartes de test. Ne dites pas qu'une chose est passée si elle n'a pas réellement été exécutée.

Avant de présenter, vérifiez : chaque bug peut être reproduit à partir de ses seules étapes, et le tableau montre quels cas n'ont pas été exécutés.

Exemple — un formulaire de contact : réussi sur desktop, échoué sur téléphone — le bouton d'envoi se trouve sous le clavier et ne peut pas être touché ; étapes, attendu, réel et taille d'écran consignés.
