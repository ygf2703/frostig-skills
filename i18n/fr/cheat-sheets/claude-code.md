# Fiche mémo : Claude Code

Agent de code dans le terminal : il lit le dépôt, modifie des fichiers, exécute des commandes et réalise des tâches de bout en bout selon une instruction en langage naturel.

## Démarrage

| Commande | Ce qu'elle fait |
|---|---|
| `claude` | Ouvrir une session interactive dans le dossier du projet |
| `claude "tâche"` | Exécuter une seule tâche et quitter |
| `claude -c` | Continuer la dernière session |
| `claude -r` | Choisir une session précédente à continuer |
| `claude --help` | Toutes les options |
| `/init` | Créer un fichier `CLAUDE.md` avec le contexte du projet |
| `/help` | Liste des commandes dans la session |

## Commandes dans la session

| Commande | Utilisation |
|---|---|
| `/clear` | Effacer le contexte et repartir à zéro |
| `/compact` | Compresser le contexte quand on approche de la limite |
| `/model` | Changer de modèle |
| `/cost` | Coût/utilisation dans la session |
| `/review` | Revue de code des changements |
| `Esc` | Arrêter une action en cours |
| `Esc Esc` | Revenir à un message précédent / recommencer la conversation |
| `Shift+Tab` | Passer d'un mode d'approbation à l'autre (normal / édition automatique / planification) |
| `!commande` | Exécuter une commande shell directement |
| `@fichier` | Joindre un fichier au contexte |

## Le fichier CLAUDE.md — la mémoire du projet

On le place à la racine du dépôt. Chaque session le lit automatiquement. Quoi écrire :

```markdown
# Le projet
[Une phrase : ce que c'est, quelle stack]
## Commandes
- Build : `npm run build` | Tests : `npm test` | Lancement : `npm run dev`
## Règles
- [Conventions de code, noms, ce qu'il ne faut pas toucher]
- Hébreu dans l'interface, anglais dans le code et les commentaires
```

## Bien travailler avec l'agent

- **Une tâche claire par session.** « Corrige le bug de connexion » vaut mieux que « améliore l'application ».
- **Planification avant exécution** pour les grandes tâches : demandez un plan, approuvez, puis « exécute ».
- Donnez un critère de fin : « les tests passent + capture d'écran de l'écran ».
- Demandez une auto-vérification : « lance les tests et montre-moi la sortie ».
- Grand changement ? Une branche git séparée, pour pouvoir revenir en arrière.
- Session longue et confuse ? `/clear` et on repart proprement avec un court résumé.
- N'approuvez pas les commandes aveuglément — lisez ce que l'agent s'apprête à exécuter, surtout la suppression et le push.

## Prompts utiles

```
Explique comment fonctionne [module] — fichiers principaux et flux de données, sans modifier le code.
Trouve pourquoi [test] échoue. D'abord l'explication, après mon approbation corrige.
Ajoute [fonctionnalité] selon le modèle existant dans [fichier d'exemple]. Écris aussi un test.
Passe en revue le dernier diff : bugs, sécurité, cas limites. Sans compliments.
```
