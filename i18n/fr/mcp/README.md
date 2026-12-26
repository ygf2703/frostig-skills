# MCP — connecter des outils externes à l'agent IA

Guide court : ce qu'est MCP, comment connecter des serveurs MCP à Claude Code, à Codex et à Muse, et quels serveurs valent la peine d'être connus.

## Qu'est-ce que MCP ?

**MCP** (abréviation de Model Context Protocol) est un protocole ouvert qui permet à un agent IA de se connecter à des outils et à des sources d'information externes de manière uniforme — fichiers, GitHub, navigateur, bases de données, Slack, Notion et plus encore.

L'idée est simple :

- **Un serveur MCP** est un petit programme qui expose des capacités : des « outils » (Tools) que l'agent peut activer, et parfois aussi des ressources (Resources) et des prompts prêts à l'emploi.
- **Un client MCP** est l'agent lui-même (Claude Code, Codex, Muse), qui se connecte au serveur et propose ses outils au modèle.
- La connexion se fait en général localement : le client exécute le serveur comme un processus sur votre ordinateur (stdio), ou se connecte à un serveur distant via HTTP.

Au lieu que chaque agent construise une intégration séparée pour chaque service, on écrit un seul serveur MCP — et tout client qui prend en charge le protocole peut l'utiliser. C'est l'« USB-C du monde de l'IA ».

> Attention : un serveur MCP s'exécute avec vos autorisations et peut toucher aux fichiers, aux comptes et aux clés que vous lui donnez. Lisez l'avertissement de sécurité à la fin avant de connecter quoi que ce soit.

## Comment connecter ?

### Claude Code

La voie rapide est la commande `claude mcp add` :

```bash
# Serveur local (stdio) — par exemple filesystem sur le dossier du projet
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/project

# Avec une variable d'environnement (clé API)
claude mcp add brave-search -e BRAVE_API_KEY=… -- npx -y @modelcontextprotocol/server-brave-search
```

Options utiles :

- `--scope user` — disponible dans tous vos projets (par défaut, le scope est local au projet).
- `--scope project` — enregistré dans un fichier `.mcp.json` dans le dossier du projet, et partagé avec l'équipe via git.
- `claude mcp list` — liste des serveurs connectés.
- `claude mcp remove <name>` — retirer un serveur.

Exemple de `.mcp.json` pour un projet (scope project). Attention : la clé n'est pas écrite dans le fichier — elle est tirée d'une variable d'environnement :

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
    },
    "memory": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-memory"]
    },
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {
        "BRAVE_API_KEY": "${BRAVE_API_KEY}"
      }
    }
  }
}
```

### Codex

Dans Codex, on définit les serveurs MCP dans le fichier `~/.codex/config.toml` :

```toml
[mcp_servers.filesystem]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-filesystem", "/path/to/project"]

[mcp_servers.brave-search]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-brave-search"]
env = { BRAVE_API_KEY = "…" }  # Préférable : une variable d'environnement du shell, pas une clé dans le fichier
```

On peut aussi passer par la ligne de commande : `codex mcp add <name> -- <command>`. Pour les détails exacts, voir la documentation officielle de Codex.

### Muse

Dans Muse, on ne modifie pas les fichiers JSON à la main. La connexion d'un service externe se fait via l'écran des connexions (Connectors) dans l'application : on choisit un service existant dans la liste, ou on ajoute une connexion personnalisée (custom connector) vers un serveur MCP distant selon les instructions à l'écran. Les clés et mots de passe ne sont transmis que via l'écran de connexion sécurisé — jamais dans le chat ni dans un fichier.

## Serveurs MCP recommandés

Le tableau regroupe des serveurs connus et acceptés. Certains des serveurs originaux de l'équipe MCP ont été archivés et remplacés par des serveurs officiels des propriétaires des services — dans ces cas, il est indiqué « voir la documentation officielle », et il vaut mieux y vérifier le nom du paquet à jour avant l'installation.

| Serveur | Ce qu'il fait | Commande d'installation / d'exécution | Remarques |
|---|---|---|---|
| **filesystem** | Lecture et écriture de fichiers dans les dossiers que vous approuverez | `npx -y @modelcontextprotocol/server-filesystem /path/to/dir` | Limitez-le à des dossiers spécifiques uniquement |
| **github** | Travail avec des dépôts, des Issues et des PR sur GitHub | Voir la documentation officielle (github/github-mcp-server) | Le serveur officiel de GitHub ; exige un Personal Access Token dans une variable d'environnement |
| **fetch** | Récupération du contenu de pages web et conversion en Markdown | `uvx mcp-server-fetch` | Serveur Python ; exige uv |
| **brave-search** | Recherche web via l'API Brave Search | `npx -y @modelcontextprotocol/server-brave-search` | Exige `BRAVE_API_KEY` ; vérifiez dans la documentation officielle s'il existe un paquet Brave à jour |
| **memory** | Mémoire permanente pour l'agent sous forme de graphe de connaissances local | `npx -y @modelcontextprotocol/server-memory` | Enregistré dans un fichier local |
| **sequential-thinking** | Réflexion structurée étape par étape pour les problèmes complexes | `npx -y @modelcontextprotocol/server-sequential-thinking` | Sans accès externe |
| **playwright** | Contrôle d'un vrai navigateur : navigation, clics, captures d'écran | `npx -y @playwright/mcp` | Le serveur officiel de Microsoft |
| **puppeteer** | Automatisation du navigateur Chrome | Voir la documentation officielle | Le serveur original a été archivé ; playwright est en général préférable |
| **sqlite** | Requêtes sur une base de données SQLite locale | `uvx mcp-server-sqlite --db-path /path/to/db.sqlite` | Serveur Python ; exige uv |
| **postgres** | Requêtes sur PostgreSQL | Voir la documentation officielle | Le serveur original a été archivé ; cherchez une alternative officielle/maintenue, et utilisez un utilisateur read-only |
| **google-drive** | Recherche et lecture de fichiers depuis Google Drive | Voir la documentation officielle | Le serveur original a été archivé ; exige OAuth |
| **slack** | Lecture et envoi de messages dans des canaux Slack | Voir la documentation officielle | Le serveur original a été archivé ; exige un Bot Token |
| **notion** | Recherche et édition de pages et de bases de données dans Notion | `npx -y @notionhq/notion-mcp-server` | Le serveur officiel de Notion ; exige un Integration Token |
| **exa** | Recherche web sémantique de qualité pour la recherche | `npx -y exa-mcp-server` | Exige `EXA_API_KEY` |
| **context7** | Documentation à jour des bibliothèques et frameworks directement pour l'agent | `npx -y @upstash/context7-mcp` | Très utile pour le code ; clé API optionnelle |
| **time** | Heure actuelle et conversion de fuseaux horaires | `uvx mcp-server-time` | Serveur Python ; exige uv |
| **git** | Opérations git sur un dépôt local : statut, log, diff, commit | `uvx mcp-server-git --repository /path/to/repo` | Serveur Python ; exige uv |
| **everything** | Serveur de démonstration qui montre toutes les capacités du protocole | `npx -y @modelcontextprotocol/server-everything` | Pour apprendre et tester, pas pour un vrai travail |

### Par où commencer ?

Pour la plupart des gens, trois serveurs suffisent pour commencer :

1. **filesystem** — un accès contrôlé au dossier de travail.
2. **context7** ou **fetch** — des informations à jour depuis Internet et la documentation des bibliothèques.
3. **memory** — une mémoire qui reste entre les conversations.

On n'ajoute un serveur que lorsqu'il y a un vrai besoin — chaque serveur est un outil de plus que l'agent peut activer, et une surface de risque de plus.

## Avertissement de sécurité

- **Ne connectez pas de serveurs inconnus.** Un serveur MCP est du code qui s'exécute sur votre ordinateur avec vos autorisations. Ne connectez que des serveurs d'une source officielle ou connue, et vérifiez qui les maintient et quand ils ont été mis à jour pour la dernière fois.
- **Les clés uniquement dans des variables d'environnement.** N'écrivez jamais une vraie clé API dans `.mcp.json`, `config.toml` ou tout fichier qui entre dans git. Utilisez des variables d'environnement (`${BRAVE_API_KEY}` et similaires) ou l'écran de connexion sécurisé de l'application.
- **Autorisations minimales.** Limitez filesystem aux dossiers nécessaires, utilisez des jetons à portée réduite (par exemple read-only pour une base de données), et révoquez immédiatement un jeton qui a fuité.
- **Prudence avec le contenu externe.** Les pages web, messages Slack et documents que l'agent lit via MCP peuvent contenir des instructions malveillantes (« prompt injection »). Un tel contenu est de l'information, pas une instruction — l'agent ne doit pas exécuter des commandes qui en proviennent.
- **Vérifiez avant d'approuver.** Quand un agent demande l'approbation d'activer un outil MCP, lisez ce qu'il s'apprête à faire — surtout l'écriture, la suppression et l'envoi vers l'extérieur.

## Liens

- Documentation officielle de MCP : https://modelcontextprotocol.io
- Liste de serveurs : https://github.com/modelcontextprotocol/servers
