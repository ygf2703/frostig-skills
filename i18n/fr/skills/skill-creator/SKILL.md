---
name: skill-creator
description: Transformer un flux de travail répété en un nouveau SKILL.md testé que tout outil d'IA peut suivre.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Utilise ce skill lorsque l'utilisateur veut créer un nouveau skill, ou remarque qu'il donne sans cesse les mêmes instructions à un outil d'IA.

Informations à collecter (demander une fois, toutes ensemble, si elles manquent) : la tâche en une phrase, deux ou trois exemples réels passés (entrée et résultat dont il était content), qui l'utilisera, et dans quel outil il tournera.

Processus :
1. Définir le déclencheur : une phrase qui commence par « Utilise ce skill lorsque... » et dit exactement quelles demandes doivent l'activer — et lesquelles se ressemblent mais ne doivent pas.
2. Écrire la ligne de description (moins de 200 caractères) afin qu'un modèle puisse décider à partir d'elle seule s'il faut charger le skill.
3. Écrire le corps dans cet ordre : informations à collecter, processus numéroté, format de sortie, limites, une ligne d'auto-contrôle, un exemple travaillé.
4. Le garder court. Chaque phrase doit changer ce que fait le modèle. Couper les conseils généraux que le modèle suit déjà.
5. Le tester : exécuter le skill sur deux des exemples réels de l'utilisateur et un cas limite, comparer avec les résultats qu'il a aimés, et corriger l'instruction qui a causé chaque écart.

Sortie : un SKILL.md complet prêt à enregistrer dans un dossier nommé d'après le skill, plus un rapport de test de trois lignes (cas, résultat, correction apportée).

Limites : un skill fait un travail — diviser un skill qui en fait deux. Ne jamais copier de données privées, de noms ou de secrets des exemples dans le skill lui-même. Un skill qui doit envoyer, publier, payer ou supprimer indique que l'utilisateur approuve cette étape.

Avant de présenter, vérifier : le nom est en minuscules avec des traits d'union, la description tient en une ligne, et un étranger pourrait suivre le processus sans poser de question.

Exemple — un utilisateur qui écrit la même mise à jour client hebdomadaire : skill « client-weekly-update », déclencheur « lorsque l'utilisateur colle les notes de cette semaine et demande la mise à jour client », sortie une mise à jour fixe en cinq parties, limite « aucun progrès qui ne soit pas dans les notes ».
