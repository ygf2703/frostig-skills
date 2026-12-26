# Fiche mémo : commandes Git

## Au quotidien

| Commande | Ce qu'elle fait |
|---|---|
| `git status` | Ce qui a changé, ce qui attend |
| `git add <fichier>` / `git add .` | Préparer les changements pour le commit |
| `git commit -m "message"` | Enregistrer une version |
| `git pull` | Récupérer les mises à jour du serveur |
| `git push` | Pousser les commits vers le serveur |
| `git log --oneline -10` | Historique court |
| `git diff` | Changements non ajoutés |
| `git diff --staged` | Changements ajoutés et en attente |

## Branches

| Commande | Ce qu'elle fait |
|---|---|
| `git branch` | Liste des branches |
| `git switch -c <nom>` | Nouvelle branche et bascule dessus |
| `git switch main` | Bascule vers la branche principale |
| `git merge <branche>` | Fusionner une branche dans l'actuelle |
| `git branch -d <branche>` | Supprimer une branche fusionnée |
| `git push -u origin <branche>` | Pousser une nouvelle branche vers le serveur |

## Démarrage et clonage

```bash
git clone <adresse-dépôt>       # cloner un dépôt existant
git init                        # nouveau dépôt dans le dossier actuel
git remote add origin <adresse> # connexion au serveur
git remote -v                   # vérifier les connexions
```

## Corriger les erreurs

| Situation | Commande |
|---|---|
| Annuler un changement dans un fichier (pas encore ajouté) | `git restore <fichier>` |
| Retirer du staging (le changement est conservé) | `git restore --staged <fichier>` |
| Corriger le message du dernier commit | `git commit --amend -m "nouveau"` |
| Annuler le dernier commit, changements conservés | `git reset --soft HEAD~1` |
| Annuler un commit déjà poussé | `git revert <hash>` |
| Mettre de côté temporairement | `git stash` puis `git stash pop` |
| Ce qu'il y avait dans un fichier dans une version précédente | `git show <hash>:<fichier>` |

## Conflits de fusion

1. `git status` — quels fichiers sont en conflit.
2. Ouvre le fichier, cherche `<<<<<<<`, choisis/fusionne manuellement, supprime les marqueurs.
3. `git add <fichier>` puis `git commit`.
4. Tu as changé d'avis au milieu : `git merge --abort`.

## Bons messages de commit

```
feat: ajout de l'export CSV à l'écran des rapports
fix: correction d'un plantage au chargement d'une grande image
docs: mise à jour des instructions d'installation
refactor: découpage du module de paiements
```
Verbe à l'impératif/présent, première ligne jusqu'à 50 caractères, corps seulement s'il faut expliquer pourquoi.

## Règles empiriques

- **Petits commits fréquents** valent mieux qu'un énorme une fois par semaine. Chaque commit = un changement logique.
- `git pull` avant de commencer à travailler ; `git push` en fin de journée.
- Une branche par fonctionnalité/correction ; main fonctionne toujours.
- **Ne** commite **pas** de secrets : clés, mots de passe, `.env`. Ajoute-les à `.gitignore` dès le premier jour.
- `git push --force` seulement sur ta propre branche, et seulement quand tu comprends pourquoi. Sur main — jamais.
- Avant `reset --hard`, arrête-toi et respire : cela supprime le travail non enregistré.
- Bloqué ? `git status` et `git log --oneline` répondent à la plupart des questions.
