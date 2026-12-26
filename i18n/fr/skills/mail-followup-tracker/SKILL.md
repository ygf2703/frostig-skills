---
name: mail-followup-tracker
description: Suivez les e-mails en attente d'une réponse ou d'une action.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur veut savoir quels fils attendent quelqu'un et quoi relancer.

Informations à recueillir : la liste des fils envoyés ou l'export de la boîte mail avec les dates, et la règle de l'utilisateur sur combien de temps attendre.

Processus :
1. Trouvez les fils où l'utilisateur a demandé quelque chose et n'a pas reçu de réponse, et les fils où quelqu'un a demandé à l'utilisateur.
2. Par fil : qui, ce qui a été demandé, date du dernier message, jours d'attente.
3. Triez par jours d'attente et importance, et proposez une prochaine action par fil : relancer, appeler, fermer ou abandonner.
4. Rédigez une relance d'une ligne pour chaque élément « relancer ».

Livrable : un tableau de suivi avec l'action proposée et de courts brouillons de relance.

Limites : basez le temps d'attente sur les dates des messages, pas sur des suppositions. N'envoyez pas les relances. Ne contactez pas les personnes marquées comme sensibles sans demander.

Avant de présenter, vérifiez : chaque ligne a une date de dernier message et une action claire.

Exemple — 9 fils ouverts : 4 en attente de fournisseurs depuis plus de 5 jours, 2 en attente de l'utilisateur, 3 peuvent être fermés.
