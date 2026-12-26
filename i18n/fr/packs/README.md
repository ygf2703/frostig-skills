# Packs — packs par profession

8 packs prêts : chacun rassemble du dépôt les skills, agents, prompts et le workflow qui valent le plus pour une profession — pour commencer à travailler sans fouiller dans 175 skills.

## Le catalogue

| Pack | Pour qui | Installation |
|---|---|---|
| [lecturer.md](lecturer.md) — conférencier | Conférenciers, animateurs d'ateliers et consultants qui enseignent | `./install.sh --pack lecturer` |
| [entrepreneur.md](entrepreneur.md) — entrepreneur | Fondateurs et créateurs de produits | `./install.sh --pack entrepreneur` |
| [developer.md](developer.md) — développeur | Développeurs de logiciels et d'applications | `./install.sh --pack developer` |
| [marketer.md](marketer.md) — marketeur | Responsables marketing et contenu | `./install.sh --pack marketer` |
| [manager.md](manager.md) — manager | Managers d'équipes et de projets | `./install.sh --pack manager` |
| [teacher.md](teacher.md) — enseignant | Enseignants et formateurs | `./install.sh --pack teacher` |
| [freelancer.md](freelancer.md) — indépendant | Freelances et entreprises d'une seule personne | `./install.sh --pack freelancer` |
| [nonprofit.md](nonprofit.md) — association | Responsables d'associations et de campagnes de collecte | `./install.sh --pack nonprofit` |

## Ce qu'il y a dans chaque pack

- 10–15 skills recommandés avec un lien direct vers le fichier `SKILL.md`
- 3–4 agents recommandés
- 5 prompts de la bibliothèque [`../prompts/`](../prompts/README.md)
- Un workflow recommandé pour commencer, depuis [`../workflows/`](../workflows/README.md)
- Une seule commande d'installation

On peut mélanger les packs — un indépendant qui est aussi conférencier installera `freelancer` et `lecturer` ensemble.
