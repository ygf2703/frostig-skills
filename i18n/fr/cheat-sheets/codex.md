# Fiche mémo : Codex

L'agent de code d'OpenAI : il travaille dans le terminal (CLI), dans le cloud, ou dans un éditeur. Il reçoit une tâche en langage naturel, lit le dépôt, modifie des fichiers et lance des tests dans un environnement isolé.

## Démarrage (CLI)

| Commande | Ce qu'elle fait |
|---|---|
| `codex` | Session interactive dans le dossier du projet |
| `codex "tâche"` | Tâche avec une instruction prête |
| `codex exec "tâche"` | Exécution non interactive (scripts/CI) |
| `codex resume` | Reprendre une session précédente |
| `codex --help` | Toutes les options |

## Modes d'approbation et autorisations

| Mode | Signification | Quand |
|---|---|---|
| Lecture seule | L'agent lit et propose uniquement | Exploration, revue |
| Approbation pour chaque action | Demande avant une modification/une commande | Travail normal, code sensible |
| Automatique dans le dossier | Modifie et exécute dans le projet sans demander | Tâches de routine, branche séparée |
| Accès complet | Sans limites de sandbox | Uniquement dans un environnement isolé et en connaissance de cause |

Règle empirique : commencer par l'approbation pour chaque action, passer à l'automatique uniquement quand on fait confiance à la tâche et que la branche est isolée.

## Le fichier AGENTS.md — les instructions pour l'agent

À la racine du dépôt (possible aussi dans des sous-dossiers). Quoi y écrire :

```markdown
# Instructions pour l'agent
## Le projet
[ce que c'est, stack, structure des dossiers]
## Commandes
- Tests : `npm test` | Lint : `npm run lint` | Build : `npm run build`
## Règles
- Changements petits et ciblés ; ne pas réécrire des fichiers entiers sans nécessité
- Lancer les tests après chaque changement et rapporter la sortie
- Ne pas toucher à : [fichiers de secrets, migrations, ...]
```

## Bien travailler

- **Tâche = livrable + critère.** « Ajouter un bouton d'export CSV dans l'écran des rapports ; les tests passent ».
- Découper une grande tâche : plusieurs petites tâches valent mieux qu'une énorme.
- Travailler sur une branche séparée ; relire le diff avant fusion, comme le code d'un développeur humain.
- Donner à l'agent le message d'erreur complet, pas sa description.
- Demander un résumé à la fin : ce qui a changé, quels fichiers, ce qui a été testé, ce qui reste ouvert.
- Dans le cloud : on peut lancer plusieurs tâches en parallèle sur différents dépôts/branches et relire les PR.

## Claude Code vs Codex — choix rapide

| | Claude Code | Codex |
|---|---|---|
| Fichier d'instructions | `CLAUDE.md` | `AGENTS.md` |
| Environnement | Terminal local | Terminal + cloud + éditeur |
| Force typique | Conversation longue, édition guidée | Tâches autonomes, parallélisme |
| Astuce | Bon pour réfléchir ensemble | Bon pour « prends une tâche et reviens avec une PR » |

On peut garder les deux fichiers d'instructions dans le dépôt — même contenu, deux noms.
