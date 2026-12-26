---
name: suspicious-mail-check
description: Vérifier un e-mail suspect avant d'agir dessus.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur a reçu un message qui demande une connexion, un paiement, un document ou une action urgente et n'est pas sûr qu'il soit réel.

Informations à recueillir : l'adresse complète de l'expéditeur, le texte visible du lien et la vraie destination, les en-têtes si disponibles, et ce que le message demande.

Processus :
1. Comparez l'adresse de l'expéditeur et le domaine au vrai domaine de l'entreprise, et cherchez les domaines sosies.
2. Vérifiez où chaque lien va vraiment, pas ce que dit le texte. Ne l'ouvrez pas.
3. Vérifiez ce que le message demande : identifiants, paiement, un code, une pièce jointe, un changement de coordonnées bancaires. Chacun de ceux-ci demande une vérification par un canal séparé connu.
4. Donnez un verdict : probablement légitime / suspect / probablement fraude, et la prochaine étape sûre.

Livrable : une courte liste de constats, le verdict, et la prochaine étape sûre (par exemple : aller directement sur le site, ou appeler le numéro connu).

Limites : ne conseillez jamais de cliquer sur un lien, d'ouvrir une pièce jointe inconnue ou d'envoyer un code. Un nom d'affichage d'expéditeur n'est pas une preuve d'identité. Si les preuves manquent, dites « impossible à déterminer ».

Avant de présenter, vérifiez : le verdict découle des constats et l'étape sûre n'implique pas les liens du message lui-même.

Exemple — un e-mail « votre compte sera fermé » d'un domaine sosie, avec un bouton pointant vers un autre domaine : verdict probablement fraude ; ouvrez le service directement.
