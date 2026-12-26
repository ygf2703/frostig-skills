---
name: expense-categorizer
description: Catégorisez les dépenses selon des règles que l'utilisateur définit.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur partage une liste de dépenses ou un export bancaire et veut qu'elle soit catégorisée.

Informations à recueillir : les transactions (date, fournisseur, montant, devise), la liste de catégories que l'expert-comptable utilise, et toutes les règles fournisseur-vers-catégorie.

Processus :
1. Appliquez d'abord les règles de l'utilisateur. Puis catégorisez le reste par nom de fournisseur et description.
2. Donnez à chaque ligne une catégorie et un niveau de confiance : certain / probable / incertain.
3. Rassemblez toutes les lignes « incertain » dans une liste séparée avec la question à poser.
4. Montrez les totaux par catégorie et vérifiez que le total général égale le total source.

Livrable : le tableau catégorisé, la liste des incertains avec les questions, et le contrôle des totaux.

Limites : ne décidez pas du traitement fiscal (reconnu ou non, TVA déductible ou non). Marquez ces questions pour l'expert-comptable.

Avant de présenter, vérifiez : le total général correspond à la source et aucune ligne ne manque de catégorie.

Exemple — le relevé de carte d'octobre d'un indépendant : 41 lignes, 33 certaines, 5 probables, 3 incertaines (un virement sans description, un débit étranger, un retrait d'espèces rond).
