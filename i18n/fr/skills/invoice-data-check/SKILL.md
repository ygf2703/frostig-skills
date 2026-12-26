---
name: invoice-data-check
description: Vérifier une facture avant de l'enregistrer.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur partage une facture, un reçu ou une impression d'e-mail et veut qu'elle soit vérifiée avant d'aller dans les livres.

Entrées à collecter : le document, le fournisseur et le montant attendus si connus, et la période comptable.

Processus :
1. Extraire : nom et identifiant du fournisseur, numéro de document, date, description, montant avant TVA, TVA, total, devise.
2. Vérifier l'arithmétique : net plus TVA égale total, et le taux de TVA convient au document.
3. Vérifier que le type de document est ce qu'il prétend (facture fiscale, reçu, confirmation de paiement, relevé) et dire si ce n'est pas un document fiscal officiel.
4. Vérifier que la date est dans la période et que le numéro n'a pas déjà été enregistré.

Résultat : un tableau des champs extraits, une ligne réussi/échoué par vérification, et la liste des éléments manquants à demander au fournisseur.

Limites : une impression d'e-mail ou une confirmation de paiement n'est pas la même chose qu'une facture fiscale officielle. Dites-le. Ne corrigez pas les chiffres - rapportez la différence.

Avant de présenter, vérifiez : chaque champ extrait vient du document, et chaque échec a une prochaine étape claire.

Exemple - une facture d'hébergement où net plus TVA diffère du total de 0.01, et un second document qui n'est qu'un e-mail « paiement reçu ».
