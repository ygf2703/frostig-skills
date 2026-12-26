---
name: event-timeline
description: Construire une chronologie datée d'une histoire en développement.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Utilisez ce skill quand l'utilisateur veut une chronologie ou un récapitulatif d'un événement en cours, comme une affaire juridique, une panne ou un processus politique.

Entrées à collecter : le sujet, la date de début, et les sources à utiliser.

Processus :
1. Collecter les événements datés des sources, du plus ancien au plus récent.
2. Par entrée : date et heure, ce qui s'est passé, source.
3. Marquer chaque entrée comme confirmée, rapportée ou contestée.
4. Ajouter un bloc de clôture : ce qui est connu, ce qui n'est pas connu, prochaine date attendue si elle est officiellement annoncée.

Résultat : un tableau chronologique plus le bloc connu / inconnu.

Limites : ne pas combler les lacunes de la séquence par inférence. Si deux sources ne sont pas d'accord sur une date, montrez les deux.

Avant de présenter, vérifiez : l'ordre est chronologique et chaque entrée a une source.

Exemple - une panne de fournisseur de paiement : 09:12 premiers rapports d'utilisateurs (rapporté), 09:40 la page de statut de l'entreprise confirme (confirmé), 11:05 rétabli (confirmé), cause non publiée (inconnu).
