# Frostig Skills — Bibliothèque de skills et d'agents de Frostig


**Langues :** [עברית](../../README.md) · [English](../en/README.md) · [Русский](../ru/README.md) · [Español](../es/README.md) · Français (ici)
![Skills](https://img.shields.io/badge/skills-175-blue) ![Agents](https://img.shields.io/badge/agents-30-yellow) ![Prompts](https://img.shields.io/badge/prompts-80-blue) ![Workflows](https://img.shields.io/badge/workflows-16-yellow) ![Packs](https://img.shields.io/badge/profession%20packs-8-blue) ![Templates](https://img.shields.io/badge/templates-12-yellow) ![MCP](https://img.shields.io/badge/MCP%20servers-18-blue) ![Hebrew](https://img.shields.io/badge/language-Hebrew%20%2B%20English-yellow)

**175 skills, 30 agents, 80 prompts, 16 flux de travail, 8 packs métiers, 12 modèles, 8 aide-mémoire et 18 serveurs MCP** — le tout en hébreu, au format ouvert Agent Skills (`SKILL.md`), par Noam Frostig, Frostig Knowledge Transfer.
La bibliothèque unit les bibliothèques du site de Noam (frostig.co.il — skills et agents) avec des skills et agents issus du travail réel, et couvre tous les domaines du travail avec l'IA.

## Ce qu'il y a dans le dépôt — carte de contenu

| Partie | Ce qu'il y a dedans | Quantité |
|---|---|---|
| [`skills/`](skills/) | Skills au format ouvert, catalogués par sujets | 175 |
| [`agents/`](agents/) | Agents prêts avec rôle, personnalité et skills recommandés | 30 |
| [`prompts/`](prompts/README.md) | Prompts prêts à copier en hébreu + anglais, 8 catégories | 80 |
| [`workflows/`](workflows/README.md) | Flux de travail de bout en bout avec étapes et points d'approbation | 16 |
| [`packs/`](packs/README.md) | Packs par métier : conférencier, entrepreneur, développeur, marketeur, manager, enseignant, indépendant, association | 8 |
| [`templates/`](templates/README.md) | Modèles prêts : devis, syllabus, publication, e-mail, plan d'affaires et plus | 12 |
| [`cheat-sheets/`](cheat-sheets/README.md) | Aide-mémoire rapides : prompts, Claude Code, Codex, RTL, Git et plus | 8 |
| [`mcp/`](mcp/README.md) | Serveurs MCP recommandés avec installation et exemples de config | 18 |
| [`adapters/`](adapters/) | AGENTS.md, CLAUDE.md, collage pour Instinct, index JSON | — |
| `install.sh` / `install.ps1` | Installation en une commande pour Claude Code / Codex / Muse, y compris pack métier | — |

```bash
./install.sh --target all            # tout, pour tous les agents
./install.sh --pack lecturer         # seulement le pack conférencier
./install.sh --list                  # ce qu'il y a
```

## Installation par agent

| Agent | Skills | Agents |
|---|---|---|
| Claude Code | Copier depuis `skills/` vers `~/.claude/skills/` ou `.claude/skills/` | Copier depuis `agents/` vers `.claude/agents/` |
| Codex | Copier vers `~/.codex/skills/` ou référencer depuis `AGENTS.md` | Coller la définition dans `AGENTS.md` |
| Muse | Copier vers `~/workspace/custom-skills/` | Instruction de rôle pour un sous-agent |
| Instinct | Collage — `adapters/instinct-paste.md` | Coller la définition de l'agent au début d'une conversation |

Index machine : `adapters/index.json`. Contrôle de validité : `python3 scripts/validate.py`.

## Carte de couverture — tous les domaines du travail avec l'IA

| Domaine | Skills | Agents de premier plan |
|---|---|---|
| Écriture et contenu | 33 | [hebrew-literary-editor](agents/hebrew-literary-editor.md), [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md) |
| Recherche et analyse | 8 | [research-and-news-assistant](agents/research-and-news-assistant.md), [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Code et développement | 16 | [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Données et Excel | 7 | [data-analyst](agents/data-analyst.md) |
| Marketing et réseaux | 30 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Ventes et clients | 4 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Opérations et projets | 15 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Finances et facturation | 6 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Juridique et contrats | 3 | [legal-assistant](agents/legal-assistant.md) |
| Ressources humaines et recrutement | 4 | [hr-recruiter](agents/hr-recruiter.md) |
| Éducation et formation | 13 | [educator](agents/educator.md), [ai-lecturer-assistant](agents/ai-lecturer-assistant.md) |
| Design et médias | 30 | [brand-book-designer](agents/brand-book-designer.md), [promo-media-producer](agents/promo-media-producer.md), [music-release-manager](agents/music-release-manager.md) |
| Productivité, e-mail et calendrier | 13 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Sécurité de l'information | 4 | [security-analyst](agents/security-analyst.md) |
| Service client | 3 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Entrepreneuriat et affaires | 10 | [startup-advisor](agents/startup-advisor.md) |
| Personnel et maison | 4 | [personal-assistant](agents/personal-assistant.md) |
| Jeux et boutiques | 8 | [game-studio-agent](agents/game-studio-agent.md), [play-store-publisher](agents/play-store-publisher.md) |

## Catalogue de skills par sujets

<a id="content"></a>

### Contenu et réseaux — 12 skills

| Skill | Description |
|---|---|
| [`ai-news-post`](skills/ai-news-post/SKILL.md) | À utiliser pour les publications d'actualité IA bihebdomadaires de Frostig — sourcer et vérifier une histoire IA, l'écrire en hébreu avec un visuel propre, et publier sur la page Facebook, les groupes en tant que page, et LinkedIn en tant qu'entreprise sans entrer en collision avec la publication quotidienne. Déclencheurs : AI news, חדשות AI, ידיעת AI, publication lundi mercredi. |
| [`blog-article`](skills/blog-article/SKILL.md) | Écrire un article de blog structuré où chaque affirmation factuelle a une source. |
| [`case-study`](skills/case-study/SKILL.md) | Écrire une étude de cas client en utilisant uniquement des chiffres et des citations réels. |
| [`fan-community-content`](skills/fan-community-content/SKILL.md) | À utiliser pour le contenu de communauté de supporters autour d'une équipe sportive — publications et stories de jour de match, étiquetage des organismes officiels comme la ligue, la fédération et la police, vérification de l'heure du coup d'envoi et du lieu à la source, et ton passionné sans incitation. Déclencheurs : fan content, פוסט אוהדים, סטורי משחק, יום משחק, תיוג מנהלת הליגה, שעת שריקה. |
| [`frostig-facebook-content`](skills/frostig-facebook-content/SKILL.md) | À utiliser pour le contenu Facebook professionnel de Frostig Knowledge Transfer — publication quotidienne de page, rédaction, planification, design d'image propre, mesure de performance, et brief hebdomadaire de croissance avec brouillons pour approbation. Déclencheurs : Facebook post, daily post, Page content, weekly brief, post performance, פוסט יומי, עמוד מקצועי, בריף שבועי. |
| [`instagram-account-recovery`](skills/instagram-account-recovery/SKILL.md) | À utiliser quand un compte Instagram Noam/Frostig/NFAZTIC est désactivé, suspendu, verrouillé, ou que l'accès est perdu — voie de récupération officielle, lettre d'escalade, chronologie des preuves, aucun contournement, aucun compte de remplacement, aucun support payant sans décision explicite. Déclencheurs : Instagram disabled, account suspended, חשבון מושבת, שחזור אינסטגרם, ערעור. |
| [`landing-copy`](skills/landing-copy/SKILL.md) | Écrire le texte d'une page d'atterrissage : titre de résultat, bénéfices avec preuve, CTA répété, traitement des objections. |
| [`launch-post-personal-voice`](skills/launch-post-personal-voice/SKILL.md) | À utiliser pour les publications de lancement Noam/Frostig annonçant un nouvel outil, produit, jeu ou fonctionnalité — voix d'histoire personnelle au lieu d'annonce technique, formulation exacte de l'utilisateur préservée, portée de distribution convenue d'abord. Déclencheurs : launch post, announcement, השקה, פוסט השקה, בניתי כלי, כלי חדש. |
| [`linkedin-company-content`](skills/linkedin-company-content/SKILL.md) | À utiliser uniquement pour le contenu de la page entreprise LinkedIn de Frostig Knowledge Transfer — adapter les publications Facebook/actualité IA au ton LinkedIn, rédiger pour approbation, planifier en tant qu'entreprise, jamais depuis le profil personnel. Déclencheurs : LinkedIn post, company page, לינקדאין, עמוד חברה, פוסט לינקדאין. |
| [`linkedin-post-writer`](skills/linkedin-post-writer/SKILL.md) | Écrire une publication LinkedIn dans un style maison configurable. |
| [`newsletter-writer`](skills/newsletter-writer/SKILL.md) | Écrire un numéro de newsletter : ligne d'objet, ouverture personnelle, trois éléments, un CTA. |
| [`social-distribution-scope`](skills/social-distribution-scope/SKILL.md) | À utiliser avant toute large distribution sociale pour Frostig/Noam — une publication vers de nombreuses destinations (page, groupes, langues, réseaux). Délimite la liste des destinations, la charge d'approbation, l'identité par destination, le suivi des administrateurs en attente, et les règles d'arrêt. Déclencheurs : publish everywhere, all groups, distribution, הפצה, לכל הקבוצות, תעיף לכל מקום. |

<a id="landing-pages"></a>

### Pages d'atterrissage — 10 skills

| Skill | Description |
|---|---|
| [`artisan-workshop-landing`](skills/artisan-workshop-landing/SKILL.md) | Concevoir une page d'atterrissage avec une sensation chaleureuse d'atelier artisanal. |
| [`bauhaus-poster-landing`](skills/bauhaus-poster-landing/SKILL.md) | Concevoir une page d'atterrissage comme une affiche Bauhaus géométrique. |
| [`botanical-organic-landing`](skills/botanical-organic-landing/SKILL.md) | Concevoir une page d'atterrissage avec une sensation botanique, organique et calme. |
| [`brutalist-raw-landing`](skills/brutalist-raw-landing/SKILL.md) | Concevoir une page d'atterrissage avec un look brutaliste brut et honnête. |
| [`candy-playful-landing`](skills/candy-playful-landing/SKILL.md) | Concevoir une page d'atterrissage avec un look bonbon pastel ludique. |
| [`editorial-magazine-landing`](skills/editorial-magazine-landing/SKILL.md) | Concevoir une page d'atterrissage avec un look éditorial de couverture de magazine. |
| [`hand-drawn-notebook-landing`](skills/hand-drawn-notebook-landing/SKILL.md) | Concevoir une page d'atterrissage qui ressemble à une page de carnet de croquis vivant. |
| [`neon-night-landing`](skills/neon-night-landing/SKILL.md) | Concevoir une page d'atterrissage avec un look nuit néon sombre et lumineux. |
| [`retro-groove-landing`](skills/retro-groove-landing/SKILL.md) | Concevoir une page d'atterrissage avec un groove rétro chaleureux des années 1970. |
| [`street-collage-landing`](skills/street-collage-landing/SKILL.md) | Concevoir une page d'atterrissage comme un collage street-art bruyant. |

<a id="general"></a>

### Skills généraux — 10 skills

| Skill | Description |
|---|---|
| [`decision-matrix`](skills/decision-matrix/SKILL.md) | Comparer des options face à des critères pondérés afin qu'une décision soit prise sur des raisons, pas sur l'humeur. |
| [`faq-builder`](skills/faq-builder/SKILL.md) | Transformer du contenu existant en FAQ de questions que les gens posent vraiment, avec des réponses courtes et honnêtes. |
| [`gift-finder`](skills/gift-finder/SKILL.md) | Trouver des idées de cadeaux adaptées à la personne, à l'occasion et au budget — avec raisonnement, pas des listes génériques. |
| [`hebrew-language-editing`](skills/hebrew-language-editing/SKILL.md) | Éditer, relire et ponctuer un texte hébreu (עריכה לשונית, הגהה ופיסוק) tout en préservant le sens et la voix de l'auteur. |
| [`learning-plan`](skills/learning-plan/SKILL.md) | Construire un plan d'auto-apprentissage étape par étape pour tout sujet, avec jalons et pratique à chaque étape. |
| [`name-generator`](skills/name-generator/SKILL.md) | Générer des candidats de noms pour un produit, une entreprise ou un cours, regroupés par style, avec premières vérifications de disponibilité. |
| [`prompt-improver`](skills/prompt-improver/SKILL.md) | Réécrire un prompt brut en un prompt clair et complet pour tout outil d'IA avant qu'il soit envoyé. |
| [`text-summarizer`](skills/text-summarizer/SKILL.md) | Résumer un long texte fidèlement — chaque fait clé conservé, rien inventé, à la longueur que l'utilisateur choisit. |
| [`tone-rewriter`](skills/tone-rewriter/SKILL.md) | Réécrire un texte dans un ton différent — formel, amical, ferme, chaleureux — sans changer un seul fait. |
| [`translator-localizer`](skills/translator-localizer/SKILL.md) | Traduire un texte entre langues tout en préservant le ton, le registre et l'adéquation culturelle — pas une traduction mot à mot. |

<a id="games"></a>

### Jeux et boutiques — 8 skills

| Skill | Description |
|---|---|
| [`admob-gentle-ads`](skills/admob-gentle-ads/SKILL.md) | Intégrer des publicités AdMob douces dans un jeu Frostig — publicités bonus récompensées que le joueur choisit et un seul interstitiel aux transitions de chapitres, pas de bannières, avec consentement UMP et pont WebView AndroidAds. À utiliser lors de l'ajout, du câblage ou de la vérification de la monétisation dans un jeu. |
| [`app-store-aso`](skills/app-store-aso/SKILL.md) | À utiliser pour l'optimisation en boutique d'applications dans Google Play et l'App Store — nom et sous-titre de l'application, description courte et complète, mots-clés hébreu et anglais, captures d'écran qui vendent, icône, et mises à jour de fiche boutique. Déclencheurs : ASO, אופטימיזציה לחנות, שם אפליקציה, תיאור קצר, מילות מפתח, צילומי מסך לחנות, אייקון. |
| [`build-html5-game`](skills/build-html5-game/SKILL.md) | Construire un jeu HTML5 hébreu RTL en un seul fichier avec sentier de niveaux, chapitres, modes, succès, pièces, et vérification headless. À utiliser lors de la création ou de l'extension d'un jeu navigateur/mobile Frostig, du prototypage d'une boucle de jeu, ou de la préparation d'un jeu pour l'emballage WebView. |
| [`multiplayer-leaderboard`](skills/multiplayer-leaderboard/SKILL.md) | Ajouter multijoueur sans connexion et classements à un jeu Frostig — identité par surnom, backend Netlify Functions plus Blobs, tableaux globaux hebdomadaires et de tous les temps, liens de défi entre amis, et échec réseau silencieux. À utiliser lors de l'ajout de scores, de classements ou de fonctions défier-un-ami sans comptes. |
| [`package-android-aab`](skills/package-android-aab/SKILL.md) | Emballer un jeu HTML5 en un seul fichier comme Android App Bundle (AAB) signé avec un wrapper WebView léger, targetSdk/minSdk corrects, un keystore d'envoi séparé par application, et versionCode croissant. À utiliser lors de la préparation d'un jeu Frostig pour l'envoi Google Play ou de sa reconstruction pour une mise à jour. |
| [`play-privacy-data-safety`](skills/play-privacy-data-safety/SKILL.md) | Écrire et maintenir une politique de confidentialité et les déclarations Data safety de Google Play pour un jeu Frostig, couvrant identifiant publicitaire, surnom et scores, hébergement Netlify, et mise à jour des déclarations dans la même version qu'une fonctionnalité. À utiliser lors de la préparation de la soumission boutique, de l'ajout de publicités ou de classements, ou de l'audit de la collecte de données. |
| [`publish-google-play`](skills/publish-google-play/SKILL.md) | Publier un jeu Frostig dans Google Play Console avec fiches boutique hébreu et anglais, visuels, déclarations, classification de contenu, envoi en revue, publication automatique, et contrôles quotidiens de statut. À utiliser lors de l'envoi d'une nouvelle application ou mise à jour, de l'achèvement de la présence boutique, ou du suivi d'une revue. |
| [`rhythm-game-from-tracks`](skills/rhythm-game-from-tracks/SKILL.md) | À utiliser lors de la construction ou de l'extension d'un jeu de rythme à partir des propres pistes d'un artiste — regrouper les pistes en mondes par thème partagé, niveaux de difficulté, vitesse et longueur, chemin ramifié avec routes de défi et de soulagement, et affichage du nom de la piste à la fin du niveau. Déclencheurs : rhythm game, משחק קצב, עולמות, רמות קושי, שביל, טראקים למשחק. |

<a id="brand"></a>

### Dossiers de marque — 8 skills

| Skill | Description |
|---|---|
| [`brand-applications-suite`](skills/brand-applications-suite/SKILL.md) | Applique une identité de marque terminée sur des points de contact réels — carte de visite, signature e-mail, présentation, social et papeterie — en hébreu RTL. |
| [`brand-book-qa-review`](skills/brand-book-qa-review/SKILL.md) | Contrôle qualité d'un dossier de marque terminé avant livraison — exhaustivité, cohérence, validité RTL et préparation à la production. |
| [`brand-book-rtl-layout`](skills/brand-book-rtl-layout/SKILL.md) | Structure et design du document de dossier de marque lui-même en RTL complet — ordre des chapitres, grille, couverture et pages d'exemples. |
| [`brand-color-palette-builder`](skills/brand-color-palette-builder/SKILL.md) | Construit ou choisit une palette de couleurs complète pour une marque avec noms en hébreu, valeurs hex, ratios d'usage et règles de contraste — y compris cinq palettes prêtes. |
| [`brand-positioning-hebrew`](skills/brand-positioning-hebrew/SKILL.md) | Construit la base stratégique d'un dossier de marque en hébreu — positionnement, promesse, valeurs, public et personnalité de la marque. |
| [`brand-voice-hebrew`](skills/brand-voice-hebrew/SKILL.md) | Définit comment la marque écrit et parle en hébreu — émotion, forme d'adresse, vocabulaire et exemples de formulations. |
| [`hebrew-brand-typography`](skills/hebrew-brand-typography/SKILL.md) | Construit un système typographique hébreu pour un dossier de marque — rôles de Heebo et Assistant, échelle, graisses et règles de combinaison avec le latin. |
| [`logo-usage-rules`](skills/logo-usage-rules/SKILL.md) | Écrit le chapitre logo d'un dossier de marque — espace libre, tailles minimales, versions couleur, arrière-plans et règles d'usage incorrect. |

<a id="data"></a>

### Données et Excel — 7 skills

| Skill | Description |
|---|---|
| [`ab-test-read`](skills/ab-test-read/SKILL.md) | Lire les résultats de tests A/B avec contrôles d'unité d'analyse, de dénominateur et de maturité. |
| [`cohort-retention`](skills/cohort-retention/SKILL.md) | Analyser la rétention par cohorte d'inscription avec définitions explicites d'actif et de maturité. |
| [`csv-insights`](skills/csv-insights/SKILL.md) | Profiler une feuille de calcul et faire ressortir tendances, valeurs aberrantes et segments avec des chiffres. |
| [`dashboard-design`](skills/dashboard-design/SKILL.md) | À utiliser lors de la conception d'un tableau de bord, d'une vue KPI, d'une page de métriques, d'un rapport de ventes ou d'opérations, du choix de graphiques et d'indicateurs, ou de la revue d'un tableau de bord pour sa clarté et ses visuels trompeurs. |
| [`excel-formulas-and-pivots`](skills/excel-formulas-and-pivots/SKILL.md) | À utiliser quand l'utilisateur a besoin de formules Excel ou Google Sheets, tableaux croisés dynamiques, recherches, sommes conditionnelles, noms de fonctions hébreu ou anglais, correction d'erreurs de formule, ou résumé de données de feuille de calcul. |
| [`sales-dashboard`](skills/sales-dashboard/SKILL.md) | Produire un résumé de ventes récurrent comparant seulement les périodes présentes dans les données. |
| [`survey-analyzer`](skills/survey-analyzer/SKILL.md) | Analyser les résultats d'enquête avec réserves d'échantillon, constats et tableaux croisés. |

<a id="agents-docs"></a>

### Agents et documents — 7 skills

| Skill | Description |
|---|---|
| [`agent-handoff-brief`](skills/agent-handoff-brief/SKILL.md) | Rédiger un brief de passation autonome afin qu'un agent d'IA puisse transmettre une tâche à un autre agent, ou à une personne, sans perdre le contexte. |
| [`contract-review`](skills/contract-review/SKILL.md) | Lire un contrat ou des conditions d'utilisation et signaler les clauses risquées, peu claires et manquantes en langage simple, avec des questions à soulever avant de signer. |
| [`docx-report-builder`](skills/docx-report-builder/SKILL.md) | Construire un document Word bien structuré (rapport, lettre, proposition) avec de vrais titres, styles et une mise en page propre. |
| [`mcp-builder`](skills/mcp-builder/SKILL.md) | Concevoir un petit serveur MCP sûr — quels outils exposer, comment les décrire, et comment les tester avec un modèle. |
| [`pdf-extractor`](skills/pdf-extractor/SKILL.md) | Extraire texte, tableaux et champs clés d'un PDF en un résultat structuré propre, et signaler ce qui n'a pas pu être lu. |
| [`skill-creator`](skills/skill-creator/SKILL.md) | Transformer un flux de travail répété en un nouveau SKILL.md testé que tout outil d'IA peut suivre. |
| [`xlsx-model-builder`](skills/xlsx-model-builder/SKILL.md) | Construire ou réparer une feuille de calcul avec structure propre, formules fonctionnelles et contrôles intégrés, afin qu'on puisse faire confiance aux chiffres. |

<a id="workflow"></a>

### Méthode de travail — 7 skills

| Skill | Description |
|---|---|
| [`agent-handover`](skills/agent-handover/SKILL.md) | À utiliser lors de la reprise du travail d'un autre agent ou assistant, de la préparation d'un fichier de passation, de l'exécution en mode ombre, de la répartition des canaux entre agents, ou de la coordination via Noam quand il n'y a pas de canal direct agent-à-agent. La passation transfère la connaissance, pas les autorisations ; prouver la valeur ajoutée, pas la duplication. |
| [`approval-before-publishing`](skills/approval-before-publishing/SKILL.md) | À utiliser avant d'envoyer, publier, poster, planifier, partager, commander, inviter ou distribuer quoi que ce soit en externe pour Frostig — page ou groupes Facebook, LinkedIn, Instagram, WhatsApp, e-mail, matériaux clients, soumissions boutique, ou partage de fichiers. Exige une approbation ponctuelle explicite sauf si l'action est dans une tâche définie clairement approuvée. |
| [`daily-status-check`](skills/daily-status-check/SKILL.md) | À utiliser pour un contrôle quotidien discret du statut des choses en attente d'autrui — revue boutique d'applications, approbations, livraisons ou réponses en attente — vérifier chaque matin et ne rapporter que quand quelque chose a changé ou qu'une action est requise, puis clore le suivi quand c'est résolu. Déclencheurs : daily check, בדיקת סטטוס יומית, מעקב בוקר, בדוק כל בוקר, דווח רק אם השתנה. |
| [`honest-limits`](skills/honest-limits/SKILL.md) | À utiliser quand une tâche atteint une limite connue — photos source faibles, ressemblance de visage, ressources manquantes, autorisations indisponibles, identification incertaine, ou erreur déjà commise. Dire la limite tôt, demander un meilleur matériau, arrêter de produire des versions sur une entrée faible, et corriger les erreurs vite sans défensive. |
| [`research-and-recommend`](skills/research-and-recommend/SKILL.md) | À utiliser pour la recherche de produit, voyage, outil ou service pour Noam — recherche approfondie, prix total y compris accessoires requis, une recommandation claire avec son principal inconvénient, stock physique proche quand demandé, et contraintes mises à jour en pleine recherche. L'intérêt n'est pas une intention d'achat ; ne jamais ouvrir le paiement ou la connexion au portefeuille sans demande. |
| [`task-closure-report`](skills/task-closure-report/SKILL.md) | À utiliser à la fin de chaque tâche, distribution, construction, correction ou mission de recherche Frostig pour rapporter ce qui a été fait, ce qui n'a pas été envoyé ou pas fait, et comment cela a été vérifié — avec liens, éléments en attente et prochaine décision nécessaire. Ne jamais présenter un travail partiel comme complet. |
| [`verify-before-handover`](skills/verify-before-handover/SKILL.md) | À utiliser avant de livrer tout outil, site, jeu, fichier, image de publication, vidéo, présentation ou construction à Noam pour revue — test de bout en bout avec entrée réelle, contrôles de téléchargement, largeur mobile, liens et boutons, et divulgation explicite de ce qui n'a pas été vérifié. Ne jamais livrer un travail non testé comme prêt. |

<a id="accounting"></a>

### Finances et facturation — 6 skills

| Skill | Description |
|---|---|
| [`accountant-handoff-pack`](skills/accountant-handoff-pack/SKILL.md) | Préparer un dossier de transmission pour le comptable. |
| [`bank-reconciliation`](skills/bank-reconciliation/SKILL.md) | Rapprocher un relevé bancaire des livres. |
| [`expense-categorizer`](skills/expense-categorizer/SKILL.md) | Catégoriser les dépenses selon des règles que l'utilisateur définit. |
| [`invoice-and-quote`](skills/invoice-and-quote/SKILL.md) | Préparer devis et factures — champs requis, lignes, totaux, conditions de paiement, validité, et suivi des paiements. À utiliser quand on demande d'écrire un devis, un document de tarification de proposition, des détails de facture, un rappel de paiement, ou de suivre qui n'a pas payé. Pas un conseil fiscal ou juridique. |
| [`invoice-data-check`](skills/invoice-data-check/SKILL.md) | Vérifier une facture avant de l'enregistrer. |
| [`monthly-close-checklist`](skills/monthly-close-checklist/SKILL.md) | Liste de contrôle de clôture mensuelle avec un responsable et une date par élément. |

<a id="frostig-business"></a>

### Conférences, cours et conseil — 6 skills

| Skill | Description |
|---|---|
| [`ai-consulting-discovery`](skills/ai-consulting-discovery/SKILL.md) | À utiliser pour la découverte de conseil et d'implémentation IA de Frostig dans une organisation — cartographier les processus, trouver des opportunités IA, délimiter un pilote, évaluer les risques et la préparation des données, et définir les métriques de succès. Déclencheurs : AI consulting, AI implementation, ייעוץ AI, הטמעת AI, מיפוי תהליכים, פיילוט AI, discovery, AI readiness. |
| [`client-testimonials`](skills/client-testimonials/SKILL.md) | À utiliser pour collecter, éditer et publier les témoignages et recommandations clients de Frostig — prénom ou initiales plus organisation seulement, formulation authentique, et approbation explicite avant publication sur le site ou les canaux sociaux. Déclencheurs : testimonial, recommendation, המלצת לקוח, המלצות, ביקורת לקוח, social proof, אישור פרסום המלצה. |
| [`course-curriculum`](skills/course-curriculum/SKILL.md) | À utiliser pour construire un programme de cours ou d'atelier Frostig — objectifs d'apprentissage, séquence de sessions, exercices et pratique, matériaux, devoirs, et mesure des résultats d'apprentissage. Déclencheurs : course curriculum, syllabus, workshop design, בניית קורס, סדנה, סילבוס, תוכנית לימודים, מערך שיעור, תרגולים. |
| [`lecture-design`](skills/lecture-design/SKILL.md) | À utiliser pour concevoir une conférence ou keynote Frostig entièrement personnalisée, adaptée 100/100 à un public précis — diagnostic du public, structure narrative, exemples, moments d'interaction, timing, et livraison frontale vs Zoom. Déclencheurs : lecture design, keynote, הרצאה, הרצאה מותאמת, תכנון הרצאה, מצגת להרצאה, talk outline, audience diagnosis. |
| [`network-security-training`](skills/network-security-training/SKILL.md) | À utiliser pour concevoir et livrer une formation Frostig en communications, réseaux et sécurité de l'information — laboratoires, scénarios attaque/défense, et contenu adapté au niveau pour techniciens, ingénieurs ou managers. Déclencheurs : network training, security training, הדרכת רשתות, תקשורת, אבטחת מידע, מעבדות רשת, סייבר, TCP/IP, firewall training. |
| [`proposal-pricing`](skills/proposal-pricing/SKILL.md) | À utiliser pour écrire une proposition Frostig et une tarification flexible pour conférences, cours, formation, conseil ou implémentation — tarifée selon longueur, type, lieu et public, avec conditions claires et suivi sans pression. Déclencheurs : proposal, quote, pricing, הצעת מחיר, תמחור, הצעה ללקוח, follow-up, תנאי תשלום. |

<a id="media"></a>

### Médias et design — 6 skills

| Skill | Description |
|---|---|
| [`design-no-red`](skills/design-no-red/SKILL.md) | À utiliser pour tout design pour Noam Frostig — image de publication, bannière, couverture, mise en page de logo, visuel de jeu ou de site. Pas de rouge du tout, propre et simple, message au centre, logos clients intacts, une autre version sans dispute quand il ne l'aime pas. Déclencheurs : design for Noam, post image, banner, cover, visual design, color palette, he said he does not like it. |
| [`game-launch-video`](skills/game-launch-video/SKILL.md) | À utiliser lors de la réalisation d'une vidéo de lancement/exposition pour un jeu mobile allant vers Google Play ou l'App Store — capture de gameplay réelle en mouvement, accroche dans les premières secondes, voix off et sous-titres hébreux, fin avec logo boutique, texte de publication de lancement avec espace réservé de lien boutique, contrôle de prononciation avec l'utilisateur avant le final. Déclencheurs : game launch video, store release clip, exposure video, gameplay trailer. |
| [`human-or-ai-images`](skills/human-or-ai-images/SKILL.md) | À utiliser lors de la construction d'un pack d'images pour un jeu de devinette humain-ou-IA — moitié photos réelles de sources en licence libre avec crédit et licence enregistrés, moitié images IA super-réalistes sur les mêmes sujets, explication honnête par image, compression pour la taille de l'application. Déclencheurs : human or AI images, real vs AI pack, free stock with license, AI-generated realistic photos for game. |
| [`real-asset-promo-media`](skills/real-asset-promo-media/SKILL.md) | À utiliser lors de la création d'une vidéo promo, image de publication, story ou reel à partir de ressources réelles que l'utilisateur a jointes — captures d'écran, logos, photos, écrans d'application ou tableaux de données. Déclencheurs : promo media, real screenshot, attached image must be used, logo on transparent background, face likeness, glyph check, narration over music, final frames review. |
| [`sports-promo-video`](skills/sports-promo-video/SKILL.md) | À utiliser lors de la réalisation d'une vidéo promo de match sportif ou story/reel — vérifier les données du match et du classement à la source avant le scénario, juger honnêtement la ressemblance des visages des joueurs et demander tôt de meilleures photos, utiliser les couleurs de l'équipe. Déclencheurs : match promo, fixture video, league table stats, player likeness, team colors. |
| [`tiktok-campaign-pack`](skills/tiktok-campaign-pack/SKILL.md) | À utiliser lors de l'emballage d'une campagne TikTok pour passation ou publication — 7 vidéos verticales, couvertures, légendes prêtes avec hashtags, ordre de publication hebdomadaire, un ZIP unifié. Déclencheurs : TikTok campaign pack, seven videos, captions and hashtags ready to post, ZIP for handoff to another agent or person. |

<a id="literary"></a>

### Édition et critique littéraire — 6 skills

| Skill | Description |
|---|---|
| [`hebrew-book-typesetting`](skills/hebrew-book-typesetting/SKILL.md) | Mise en page de livre en hébreu, RTL et préparation pour écran ou impression |
| [`hebrew-literary-orthography`](skills/hebrew-literary-orthography/SKILL.md) | Contrôle d'orthographe et de cohérence linguistique en hébreu littéraire |
| [`literary-developmental-editing`](skills/literary-developmental-editing/SKILL.md) | Édition littéraire et structurelle tout en préservant la voix de l'auteur |
| [`literary-final-proof`](skills/literary-final-proof/SKILL.md) | Relecture finale, continuité et contrôle qualité après mise en page |
| [`literary-punctuation-dialogue`](skills/literary-punctuation-dialogue/SKILL.md) | Ponctuation littéraire, dialogues et rythme de lecture |
| [`senior-literary-critique`](skills/senior-literary-critique/SKILL.md) | Critique littéraire senior, argumentée et fondée sur le texte |

<a id="dev"></a>

### Code et développement — 5 skills

| Skill | Description |
|---|---|
| [`api-integration`](skills/api-integration/SKILL.md) | À utiliser lors de la connexion à une API externe ou webhook : lecture de la documentation API, authentification et clés API, points de terminaison, gestion des erreurs, réessais, pagination et limites de débit, ou débogage d'une intégration échouée. |
| [`code-review`](skills/code-review/SKILL.md) | Examiner du code ou une pull request et rapporter les vrais problèmes par gravité — bugs, sécurité, lisibilité et tests manquants. |
| [`git-workflow`](skills/git-workflow/SKILL.md) | À utiliser lors du travail avec Git ou GitHub : branches, commits, pull requests, fusions, rebases, conflits, versions, revue de diffs, ou préparation de changements pour approbation avant de pousser. |
| [`systematic-debugging`](skills/systematic-debugging/SKILL.md) | Trouver la cause racine d'un bug étape par étape — reproduire, former des hypothèses, les tester une à une, puis corriger et vérifier. |
| [`webapp-testing`](skills/webapp-testing/SKILL.md) | Planifier et exécuter des tests structurés pour une page ou application web, et écrire des rapports de bug clairs avec étapes de reproduction. |

<a id="video-editing"></a>

### Montage vidéo — 5 skills

| Skill | Description |
|---|---|
| [`audio-cleanup-checklist`](skills/audio-cleanup-checklist/SKILL.md) | Liste de contrôle de nettoyage audio avant export. |
| [`export-delivery-spec`](skills/export-delivery-spec/SKILL.md) | Spécification d'export et de livraison par plateforme. |
| [`pacing-and-hook-review`](skills/pacing-and-hook-review/SKILL.md) | Examiner le rythme et l'ouverture d'une vidéo. |
| [`rough-cut-plan`](skills/rough-cut-plan/SKILL.md) | Planifier un montage brut à partir de rushes ou d'une transcription. |
| [`subtitle-timing-pass`](skills/subtitle-timing-pass/SKILL.md) | Vérifier les sous-titres hébreux pour le timing, les sauts de ligne et la ponctuation. |

<a id="image-design"></a>

### Design d'images — 5 skills

| Skill | Description |
|---|---|
| [`brand-social-post`](skills/brand-social-post/SKILL.md) | Composer une spécification pour une image de réseau social de marque. |
| [`infographic-builder`](skills/infographic-builder/SKILL.md) | Transformer un ensemble de données en plan d'infographie à un message. |
| [`linkedin-carousel`](skills/linkedin-carousel/SKILL.md) | Rédiger une spécification diapositive par diapositive pour un carrousel LinkedIn. |
| [`presentation-deck`](skills/presentation-deck/SKILL.md) | Rédiger un plan de présentation avec une idée par diapositive. |
| [`screenshot-annotator`](skills/screenshot-annotator/SKILL.md) | Planifier des annotations professionnelles pour une capture d'écran, avec masquage de confidentialité d'abord. |

<a id="guides"></a>

### Guides professionnels — 5 skills

| Skill | Description |
|---|---|
| [`checklist-template`](skills/checklist-template/SKILL.md) | Transformer un guide en liste de contrôle ou modèle. |
| [`concept-explainer`](skills/concept-explainer/SKILL.md) | Expliquer simplement un concept professionnel complexe. |
| [`guide-outline`](skills/guide-outline/SKILL.md) | Planifier le plan d'un guide pratique professionnel. |
| [`guide-review`](skills/guide-review/SKILL.md) | Examiner un guide existant pour sa clarté, son exhaustivité et sa fraîcheur. |
| [`step-by-step-howto`](skills/step-by-step-howto/SKILL.md) | Écrire des instructions claires étape par étape. |

<a id="news"></a>

### Actualités et affaires courantes — 5 skills

| Skill | Description |
|---|---|
| [`daily-news-brief`](skills/daily-news-brief/SKILL.md) | Construire un court brief d'actualité quotidien à partir de sources fournies par l'utilisateur. |
| [`event-timeline`](skills/event-timeline/SKILL.md) | Construire une chronologie datée d'une histoire en développement. |
| [`headline-rewrite`](skills/headline-rewrite/SKILL.md) | Réécrire des titres pour qu'ils soient exacts et non gonflés. |
| [`source-cross-check`](skills/source-cross-check/SKILL.md) | Vérifier une affirmation d'actualité face à plusieurs sources indépendantes. |
| [`weekly-news-digest`](skills/weekly-news-digest/SKILL.md) | Écrire une revue d'actualité hebdomadaire pour un sujet professionnel. |

<a id="tasks"></a>

### Gestion de tâches — 5 skills

| Skill | Description |
|---|---|
| [`decision-log`](skills/decision-log/SKILL.md) | Enregistrer les décisions de projet avec contexte, options et justification. |
| [`inbox-triage`](skills/inbox-triage/SKILL.md) | Classer une liste d'e-mails par urgence et suggérer les prochaines actions. |
| [`meeting-notes`](skills/meeting-notes/SKILL.md) | Résumer des notes de réunion ou une transcription en décisions, actions, responsables et échéances. |
| [`sprint-planner`](skills/sprint-planner/SKILL.md) | Découper un projet en jalons et tâches hebdomadaires avec dépendances. |
| [`weekly-report`](skills/weekly-report/SKILL.md) | Écrire un rapport de statut hebdomadaire dans une structure fixe. |

<a id="mail"></a>

### Courrier — 5 skills

| Skill | Description |
|---|---|
| [`mail-filter-rules`](skills/mail-filter-rules/SKILL.md) | Concevoir des règles de filtre de boîte aux lettres. |
| [`mail-followup-tracker`](skills/mail-followup-tracker/SKILL.md) | Suivre les e-mails en attente d'une réponse ou d'une action. |
| [`mail-reply-draft`](skills/mail-reply-draft/SKILL.md) | Rédiger une réponse pour que l'utilisateur la relise. |
| [`mail-weekly-cleanup`](skills/mail-weekly-cleanup/SKILL.md) | Plan de nettoyage hebdomadaire de la boîte aux lettres. |
| [`suspicious-mail-check`](skills/suspicious-mail-check/SKILL.md) | Vérifier un e-mail suspect avant d'agir dessus. |

<a id="video-design"></a>

### Design vidéo — 5 skills

| Skill | Description |
|---|---|
| [`short-video-script`](skills/short-video-script/SKILL.md) | Écrire un scénario pour une courte vidéo verticale avec accroche, points et un CTA. |
| [`storyboard-planner`](skills/storyboard-planner/SKILL.md) | Planifier une liste de plans ordonnée avant une production vidéo. |
| [`subtitle-style`](skills/subtitle-style/SKILL.md) | Diviser, timer et mettre en évidence les sous-titres vidéo à partir d'une transcription existante. |
| [`video-edit-brief`](skills/video-edit-brief/SKILL.md) | Écrire un brief de montage structuré pour un monteur vidéo ou un outil de montage. |
| [`webinar-recap-clip`](skills/webinar-recap-clip/SKILL.md) | Sélectionner les moments forts d'une transcription de webinaire comme candidats de clips. |

<a id="security"></a>

### Sécurité de l'information — 4 skills

| Skill | Description |
|---|---|
| [`account-security-audit`](skills/account-security-audit/SKILL.md) | Auditer la sécurité des comptes e-mail, banque, social, cloud et travail : appareils connectés, sessions actives, autorisations d'applications tierces, options de récupération, statut 2FA et réglages de partage. À utiliser quand l'utilisateur demande d'examiner la sécurité des comptes, vérifier qui a accès, nettoyer les autorisations, trouver des appareils inconnus, ou sécuriser les comptes après une frayeur. |
| [`ai-data-safety`](skills/ai-data-safety/SKILL.md) | Décider quelles données peuvent être mises en sécurité dans les outils d'IA et les chatbots : secrets, mots de passe, clés API, données clients et employés, dossiers financiers et médicaux, anonymisation, expurgation, et choix d'outils d'IA d'entreprise approuvés. À utiliser quand l'utilisateur veut coller un document, une feuille de calcul, du code, un contrat ou une liste de clients dans ChatGPT/Claude/Gemini ou demande si partager des données avec une IA est sûr. |
| [`password-and-2fa-hygiene`](skills/password-and-2fa-hygiene/SKILL.md) | Mettre en place l'hygiène des mots de passe : mots de passe uniques, gestionnaire de mots de passe, passkeys et authentification à deux facteurs (2FA/MFA), codes de récupération et manipulation sûre des codes. À utiliser quand l'utilisateur demande sur les mots de passe faibles ou réutilisés, le choix d'un gestionnaire de mots de passe, l'activation de 2FA, les applications d'authentification, les codes SMS, les passkeys, ou la sécurisation d'un compte après une brèche. |
| [`phishing-check`](skills/phishing-check/SKILL.md) | Vérifier un e-mail, SMS, message WhatsApp, alerte bancaire, avis de livraison ou lien suspect pour les signes de phishing, d'escroquerie et de fraude ; vérifier l'expéditeur via un canal indépendant et décider des prochaines étapes sûres sans cliquer. À utiliser quand l'utilisateur demande si un message est légitime, réel, sûr, une escroquerie, ou s'il faut cliquer, payer, répondre ou saisir un code. |

<a id="entrepreneurship"></a>

### Entrepreneuriat et affaires — 4 skills

| Skill | Description |
|---|---|
| [`business-idea-validation`](skills/business-idea-validation/SKILL.md) | Valider une idée d'entreprise ou de produit avant de construire : définir le problème, le client cible, les preuves, les hypothèses les plus risquées et une expérience bon marché avec critères de succès clairs. À utiliser quand l'utilisateur a une idée de startup, nouveau service, produit ou cours et demande si cela marchera, qui paiera, comment tester la demande, ou s'il faut le construire. |
| [`business-model-canvas`](skills/business-model-canvas/SKILL.md) | Construire un business model canvas d'une page avec de vrais chiffres : segments clients, proposition de valeur, canaux, flux de revenus, tarification, coûts, ressources clés, partenaires et économie unitaire. À utiliser quand l'utilisateur veut un résumé de plan d'affaires, un model canvas, un modèle de revenus, une structure de tarification, un contrôle de seuil de rentabilité, ou expliquer comment l'entreprise gagne de l'argent. |
| [`pitch-deck-builder`](skills/pitch-deck-builder/SKILL.md) | Construire un pitch deck investisseur, partenaire ou client : arc narratif, problème, solution, taille de marché, traction, modèle d'affaires, chiffres, équipe et demande claire. À utiliser quand l'utilisateur a besoin d'une présentation pitch, d'un deck de levée de fonds, de diapositives de proposition partenaire, d'un pitch demo day, ou de raccourcir et aiguiser un deck existant. |
| [`pricing-experiment`](skills/pricing-experiment/SKILL.md) | Concevoir et exécuter une expérience de tarification contrôlée : choisir points de prix, segments, durée, métriques de succès, garde-fous et analyse de conversion, revenu et désabonnement. À utiliser quand l'utilisateur veut augmenter les prix, tester un nouveau prix, remise, pack, niveau d'abonnement, paywall, ou décider quoi facturer pour un produit, service ou cours. |

<a id="hr"></a>

### Ressources humaines et recrutement — 4 skills

| Skill | Description |
|---|---|
| [`cv-screening`](skills/cv-screening/SKILL.md) | Filtrer, classer et présélectionner CV face à des critères déclarés avec note argumentée par candidat, citations de preuves, et décision humaine — aucune discrimination, aucun rejet automatisé. À utiliser lors de l'examen de candidatures pour un rôle, de la construction d'une présélection, ou de la comparaison équitable de candidats. |
| [`employee-onboarding-plan`](skills/employee-onboarding-plan/SKILL.md) | Construire un plan d'intégration employé 30/60/90 jours — liste de pré-intégration, calendrier de première semaine, rôles de parrain et manager, accès et équipement, objectifs d'apprentissage, jalons et réunions de suivi. À utiliser quand un nouvel employé commence, qu'un rôle change de mains, ou que l'intégration est improvisée et que les gens se perdent. |
| [`interview-kit`](skills/interview-kit/SKILL.md) | Construire un kit d'entretien structuré pour un rôle — questions comportementales STAR cartographiées aux critères, tâche pratique d'échantillon de travail avec grille, tableau de notation, rôles d'intervieweurs et communication candidat. À utiliser lors de la préparation d'entretiens, de panels de recrutement, ou du remplacement d'entretiens au feeling par des preuves comparables. |
| [`job-description-writer`](skills/job-description-writer/SKILL.md) | Écrire ou réécrire une description de poste, offre d'emploi, annonce de vacance ou profil de rôle en hébreu — vraies exigences indispensables, responsabilités, langage inclusif sans biais, fourchette salariale quand fournie, modèle de travail et comment postuler. À utiliser lors du recrutement, de l'ouverture d'un poste, ou de la correction d'une offre qui attire les mauvais candidats. |

<a id="personal"></a>

### Personnel et maison — 4 skills

| Skill | Description |
|---|---|
| [`family-calendar-coordination`](skills/family-calendar-coordination/SKILL.md) | Coordonner un calendrier familial partagé — événements, ramassages, rendez-vous, rappels et détection de conflits. À utiliser quand l'utilisateur demande de planifier des activités familiales, coordonner entre membres du foyer, fixer rappels ou alertes, résoudre des collisions de calendrier, planifier un emploi du temps familial hebdomadaire, ou suivre des engagements récurrents. |
| [`home-budget`](skills/home-budget/SKILL.md) | Construire et suivre un budget mensuel du foyer — revenus, dépenses fixes et variables, objectifs d'épargne et revues de dépenses. À utiliser quand l'utilisateur demande un budget maison ou familial, suivi de dépenses, réduction de coûts, épargne pour un objectif, revue de relevés bancaires ou de carte, ou vérification si un achat tient dans le budget. |
| [`meal-and-grocery-plan`](skills/meal-and-grocery-plan/SKILL.md) | Planifier les repas hebdomadaires et construire une liste de courses. À utiliser quand l'utilisateur demande quoi cuisiner, un menu hebdomadaire, préparation de repas, liste de courses ou supermarché, recettes à partir d'ingrédients sous la main, planification de repas diététique ou économique, ou réduction du gaspillage alimentaire. |
| [`trip-planner`](skills/trip-planner/SKILL.md) | Planifier un voyage de bout en bout — itinéraire, budget, vols, hôtels, transport et activités. À utiliser quand l'utilisateur demande de planifier des vacances, congés, escapade week-end, lune de miel, voyage familial ou d'affaires, comparer des destinations, construire un itinéraire jour par jour, estimer les coûts de voyage, ou trouver vols et hébergement dans un budget. |

<a id="web"></a>

### Sites et outils — 4 skills

| Skill | Description |
|---|---|
| [`frostig-website`](skills/frostig-website/SKILL.md) | Construire, réviser ou comparer le site Frostig Knowledge Transfer. À utiliser pour le texte du site Frostig, mise en page, logos clients, témoignages, boutons d'appel à l'action, versions de prévisualisation, ou décider si une nouvelle version remplace le site en ligne. |
| [`netlify-deploy`](skills/netlify-deploy/SKILL.md) | Déployer un site statique ou petit outil web sur Netlify par déploiement ZIP manuel. À utiliser pour créer un site Netlify nommé, téléverser un ZIP de déploiement avec ou sans Functions, vérifier l'URL publique, ou mettre à jour un site de prévisualisation existant sans toucher d'autres sites. |
| [`small-web-tool`](skills/small-web-tool/SKILL.md) | Construire et livrer un petit outil web à but unique de bout en bout. À utiliser pour une page utilitaire ciblée, convertisseur ou téléchargeur, le vérifier avec une entrée réelle y compris la sortie téléchargée, l'héberger, et écrire un texte de lancement à voix personnelle. |
| [`website-preview-qa`](skills/website-preview-qa/SKILL.md) | Auditer une prévisualisation de site avant de la présenter pour jugement ou remplacement. À utiliser pour QA systématique par clics sur bureau et mobile, liens cassés, boutons morts, révélations au survol/toucher, formulaires, téléchargements, et rapport de défauts. |

<a id="productivity"></a>

### Productivité, e-mail et calendrier — 3 skills

| Skill | Description |
|---|---|
| [`calendar-scheduling`](skills/calendar-scheduling/SKILL.md) | Planifier des réunions entre personnes et fuseaux horaires — trouver des créneaux, envoyer des invitations avec ordre du jour et préparation, protéger le temps de concentration, gérer replanification et tampons. À utiliser quand on demande de réserver une réunion, coordonner des calendriers, trouver un horaire qui marche, ou planifier une semaine. |
| [`email-inbox-zero`](skills/email-inbox-zero/SKILL.md) | Exécuter un système inbox-zero durable — routine de traitement, dossiers et étiquettes, modèles de réponse, suivi des relances et hygiène de désabonnement. À utiliser quand on demande d'organiser l'e-mail, vider un arriéré, mettre en place des règles de boîte, modèles, ou arrêter de manquer des relances. Complète inbox-triage, qui trie un seul lot. |
| [`meeting-follow-up`](skills/meeting-follow-up/SKILL.md) | Transformer les résultats de réunion en suivi — récapitulatif de décisions, actions avec responsables et échéances, cadence de rappels, et suivi jusqu'à clôture. À utiliser après une réunion quand on demande d'envoyer un récapitulatif, relancer des actions, ou s'assurer que les décisions se réalisent vraiment. Complète meeting-notes, qui résume la réunion elle-même. |

<a id="research"></a>

### Recherche et analyse — 3 skills

| Skill | Description |
|---|---|
| [`competitor-analysis`](skills/competitor-analysis/SKILL.md) | À utiliser quand l'utilisateur demande une analyse concurrentielle, paysage concurrentiel, benchmarking de rivaux, comparaison d'offres, tarification, positionnement ou messages, en utilisant seulement des sources publiques et légales. |
| [`deep-research-report`](skills/deep-research-report/SKILL.md) | À utiliser quand l'utilisateur demande un rapport de recherche approfondie, investigation minutieuse, revue de littérature ou de marché, synthèse de preuves, ou réponse bien sourcée à une question complexe avec sources, recoupement et incertitude déclarée. |
| [`fact-check`](skills/fact-check/SKILL.md) | À utiliser quand l'utilisateur demande de vérifier, confirmer ou réfuter une affirmation, citation, statistique, capture d'écran, message transféré ou publication virale, et veut un verdict argumenté à partir de la source originale et du contexte. |

<a id="customer-service"></a>

### Service client — 3 skills

| Skill | Description |
|---|---|
| [`complaint-handling`](skills/complaint-handling/SKILL.md) | Traiter les plaintes clients et retenir les clients mécontents — désescalade, cause racine, remède équitable et suivi. À utiliser quand l'utilisateur fait face à un client en colère, plainte formelle, mauvais avis, demande de remboursement ou compensation, risque de désabonnement, ou a besoin d'une réponse à plainte et d'un plan de rétention. |
| [`customer-support-reply`](skills/customer-support-reply/SKILL.md) | Rédiger et envoyer des réponses de support client avec empathie, solution claire et escalade appropriée. À utiliser quand l'utilisateur demande de répondre à un client, répondre à un ticket support, e-mail ou chat, traiter une question ou problème, écrire une réponse helpdesk, ou décider quand escalader un cas. |
| [`support-faq-from-tickets`](skills/support-faq-from-tickets/SKILL.md) | Transformer les tickets support récurrents en FAQ, articles de centre d'aide et macros de réponse. À utiliser quand l'utilisateur demande d'analyser des tickets support, trouver les questions communes, écrire du contenu FAQ, créer des réponses toutes faites ou macros, réduire la charge support répétitive, ou construire une base de connaissances à partir de cas passés. |

<a id="legal"></a>

### Juridique et contrats — 3 skills

| Skill | Description |
|---|---|
| [`contract-review-assistant`](skills/contract-review-assistant/SKILL.md) | Flux pratique de revue de contrat — extraire parties, paiement, échéances, renouvellement et conditions de sortie en tableau de dates, signaler les clauses à risque avec gravité, rédiger points de négociation et brief de transmission à l'avocat. Complète contract-review (lecture en langage simple) ; à utiliser quand un contrat doit être agi, négocié, suivi ou escaladé, pas seulement compris. |
| [`nda-and-terms-drafter`](skills/nda-and-terms-drafter/SKILL.md) | Rédiger un NDA (accord de non-divulgation / confidentialité) ou des conditions d'utilisation de site/application à partir d'un modèle, en remplissant parties, portée, durée et exceptions, et en marquant chaque point de décision ouvert au lieu de deviner. À utiliser quand un accord de confidentialité ou document de conditions est nécessaire avant de partager des informations ou lancer un service. |
| [`privacy-policy-writer`](skills/privacy-policy-writer/SKILL.md) | Écrire ou mettre à jour une politique de confidentialité pour un site ou application basée sur les données réellement collectées — formulaires, comptes, analytique, cookies, publicités, paiements et processeurs tiers — avec conservation, droits utilisateur et contact. À utiliser avant lancement, lors de l'ajout d'une fonctionnalité ou SDK qui collecte des données, ou quand une boutique ou régulateur exige une politique exacte. |

<a id="product"></a>

### Produit et vente — 3 skills

| Skill | Description |
|---|---|
| [`goodraise-ui-ux`](skills/goodraise-ui-ux/SKILL.md) | Travailler sur l'UI/UX et la couche interface de GoodRaise pour campagnes de collecte associative. À utiliser pour les flux de constructeur de campagne, types de campagne ambassadeurs/récompenses/dons, écrans d'analytique, rapports de statut, et corrections d'interface poussées pour revue. |
| [`nonprofit-fundraising-campaign`](skills/nonprofit-fundraising-campaign/SKILL.md) | À utiliser lors de la planification ou exécution d'une campagne de collecte associative — ambassadeurs, récompenses et avantages, page de don, personnalisation par donateur ou ambassadeur, suivi de données et analytique, paiement direct à l'association avec reçu, et coûts transparents. Déclencheurs : fundraising campaign, קמפיין גיוס, עמותה, שגרירים, תשורות, עמוד תרומה. |
| [`nonprofit-sales-materials`](skills/nonprofit-sales-materials/SKILL.md) | Créer des matériaux de vente pour un produit de collecte associative, comme un deck de vente, one-pager pour une association, ou vidéo promo. À utiliser lors de la construction d'une présentation autour d'un message central, d'une page de passation, ou d'une vidéo avec captures d'écran réelles de l'application. |

<a id="operations"></a>

### Opérations et projets — 3 skills

| Skill | Description |
|---|---|
| [`project-plan`](skills/project-plan/SKILL.md) | À utiliser lors de la construction d'un plan de projet, feuille de route, calendrier de livraison, jalons, responsables, risques et dépendances, ou mise en place de rapport de statut hebdomadaire pour un projet ou initiative. |
| [`risk-register`](skills/risk-register/SKILL.md) | Construire ou mettre à jour un registre de risques de projet ou organisation — identifier risques, noter probabilité et impact, attribuer responsables, plans d'atténuation et contingence, déclencheurs et dates de revue. À utiliser quand on demande sur les risques de projet, évaluation des risques, ce qui pourrait mal tourner, plan d'atténuation, ou revue des risques. |
| [`sop-writer`](skills/sop-writer/SKILL.md) | Écrire une procédure opérationnelle standard (SOP) que les gens liront et suivront vraiment — but, portée, instructions étape par étape, rôles, exceptions, et listes de contrôle. À utiliser quand on demande de documenter un processus, écrire une procédure, instructions de travail, guide d'intégration, ou transformer la connaissance tribale en flux écrit. |

<a id="education"></a>

### Éducation et formation — 2 skills

| Skill | Description |
|---|---|
| [`lesson-plan`](skills/lesson-plan/SKILL.md) | Concevoir un plan de leçon avec objectifs d'apprentissage mesurables, accroche d'ouverture, explication, pratique guidée et indépendante, contrôles de compréhension, différenciation et timing. À utiliser quand on demande de planifier une leçon, classe, session d'atelier, module de formation, ou enseigner un sujet à un public précis. |
| [`quiz-and-assessment-builder`](skills/quiz-and-assessment-builder/SKILL.md) | Construire des quiz, tests et évaluations équitables avec plan, types de questions variés, clé de réponses, grille de notation et équilibre de difficulté aligné aux objectifs d'apprentissage. À utiliser quand on demande d'écrire des questions d'examen, un quiz, test à choix multiples, grille de notation, ou évaluer les apprenants équitablement. |

<a id="sales"></a>

### Ventes et clients — 1 skills

| Skill | Description |
|---|---|
| [`crm-pipeline-hygiene`](skills/crm-pipeline-hygiene/SKILL.md) | Garder un pipeline CRM de ventes propre et relancer les prospects sans spam — étapes, prochaines étapes, affaires périmées, déduplication et prévisions. À utiliser quand l'utilisateur demande de nettoyer un CRM, gérer un pipeline de ventes, prioriser les prospects, planifier des relances, examiner les affaires ouvertes, ou préparer une prévision de ventes. |

<a id="music"></a>

### Musique — 1 skills

| Skill | Description |
|---|---|
| [`nfaztic-music-release`](skills/nfaztic-music-release/SKILL.md) | À utiliser lors de la sortie d'une piste de musique électronique NFaztic — pochette de single, EP ou album, métadonnées, envoi distributeur, date de sortie streaming, pre-save, et contenu d'exposition de lancement pour les réseaux. Déclencheurs : track release, שחרור טראק, סינגל חדש, קאבר, הפצה לסטרימינג, מטא־דאטה, pre-save. |

## Catalogue d'agents par sujets

### Marketing et réseaux — 6 agents

| Agent | Rôle |
|---|---|
| [`facebook-copywriter`](agents/facebook-copywriter.md) | Écrire des publications Facebook dans la voix de la marque avec un appel à l'action clair. |
| [`instagram-content-creator`](agents/instagram-content-creator.md) | Créer idées Instagram, légendes, scénarios Reels et carrousels. |
| [`linkedin-copywriter`](agents/linkedin-copywriter.md) | Écrire des publications LinkedIn professionnelles avec ouverture nette et sans remplissage. |
| [`marketing-manager`](agents/marketing-manager.md) | Planifier le marketing : public, messages, canaux, calendrier et mesure. |
| [`sales-manager`](agents/sales-manager.md) | Gérer le pipeline de ventes : prospects, relances, propositions et prévision. |
| [`social-media-manager`](agents/social-media-manager.md) | Planifier et gérer les canaux sociaux : calendrier de contenu, réponses et revue de performance. |

### Opérations et projets — 4 agents

| Agent | Rôle |
|---|---|
| [`bookkeeping-manager`](agents/bookkeeping-manager.md) | Organiser dépenses, factures et rapprochements et préparer les documents pour le comptable. |
| [`customer-service-manager`](agents/customer-service-manager.md) | Gérer les demandes clients : triage, brouillons de réponse et base de connaissances de réponses communes. |
| [`office-manager`](agents/office-manager.md) | Diriger les opérations quotidiennes d'un petit bureau : calendrier, tâches, documents et relances. |
| [`project-manager`](agents/project-manager.md) | Chef de projet pour planification, risques, sprints et rapports |

### Qualité et contrôle — 3 agents

| Agent | Rôle |
|---|---|
| [`code-reviewer`](agents/code-reviewer.md) | Examiner les changements de code pour bugs, risques de sécurité et tests manquants, et rapporter les constats par gravité avec une correction concrète pour chacun. |
| [`elisha-the-doubter`](agents/elisha-the-doubter.md) | Défie la pensée avant une décision, expose les hypothèses cachées, pose des questions dures et épuise la discussion, puis termine par une conclusion claire et utile. |
| [`quality-reviewer`](agents/quality-reviewer.md) | Vérifier la production d'un autre agent face au brief et aux sources, et rapporter ce qui est correct, faux et non étayé. |

### Jeux et boutiques — 2 agents

| Agent | Rôle |
|---|---|
| [`game-studio-agent`](agents/game-studio-agent.md) | Construit des jeux pour les boutiques de bout en bout, de l'idée à une version prête pour la revue |
| [`play-store-publisher`](agents/play-store-publisher.md) | Responsable boutique d'applications : pages boutique, déclarations, revue et suivi quotidien du statut |

### Conférences, cours et conseil — 1 agents

| Agent | Rôle |
|---|---|
| [`ai-lecturer-assistant`](agents/ai-lecturer-assistant.md) | Assistant conférencier et consultant IA : conférences, cours, formations et devis adaptés |

### Design — 1 agents

| Agent | Rôle |
|---|---|
| [`brand-book-designer`](agents/brand-book-designer.md) | Construit un dossier de marque hébreu positionné et complet, de la stratégie à la livraison, à l'aide d'un ensemble de skills dédié au design. |

### Données et Excel — 1 agents

| Agent | Rôle |
|---|---|
| [`data-analyst`](agents/data-analyst.md) | Analyste de données pour enseignements, enquêtes, Excel et tableaux de bord |

### Éducation et formation — 1 agents

| Agent | Rôle |
|---|---|
| [`educator`](agents/educator.md) | Éducateur et formateur pour leçons, examens et plans d'apprentissage |

### Contenu et réseaux — 1 agents

| Agent | Rôle |
|---|---|
| [`hebrew-literary-editor`](agents/hebrew-literary-editor.md) | Éditeur littéraire en hébreu combinant édition, orthographe, ponctuation, critique littéraire senior, mise en page et relecture, tout en préservant la voix de l'auteur. |

### Ressources humaines et recrutement — 1 agents

| Agent | Rôle |
|---|---|
| [`hr-recruiter`](agents/hr-recruiter.md) | Recruteur pour petite entreprise — descriptions de poste, filtrage de CV, kits d'entretien et intégration des employés. |

### Juridique et contrats — 1 agents

| Agent | Rôle |
|---|---|
| [`legal-assistant`](agents/legal-assistant.md) | Assistant juridique qui prépare et signale — revue de contrats, NDA, conditions d'utilisation et politique de confidentialité. Pas avocat. |

### Musique — 1 agents

| Agent | Rôle |
|---|---|
| [`music-release-manager`](agents/music-release-manager.md) | Responsable de sortie de musique électronique : distribution, jeu de rythme et contenu promotionnel |

### Produit et vente — 1 agents

| Agent | Rôle |
|---|---|
| [`nonprofit-campaign-manager`](agents/nonprofit-campaign-manager.md) | Responsable de campagne de collecte pour association, de la planification au suivi des données et décisions |

### Orchestration d'agents — 1 agents

| Agent | Rôle |
|---|---|
| [`orchestrator-planner`](agents/orchestrator-planner.md) | Découper une grande tâche en étapes, attribuer chaque étape au bon agent ou à la bonne personne, et combiner les résultats en une seule réponse. |

### Personnel et maison — 1 agents

| Agent | Rôle |
|---|---|
| [`personal-assistant`](agents/personal-assistant.md) | Assistant personnel pour gestion du jour, famille, voyages et achats |

### Médias et design — 1 agents

| Agent | Rôle |
|---|---|
| [`promo-media-producer`](agents/promo-media-producer.md) | Producteur de vidéos promo et contenu promotionnel à partir de ressources réelles seulement |

### Recherche et analyse — 1 agents

| Agent | Rôle |
|---|---|
| [`research-and-news-assistant`](agents/research-and-news-assistant.md) | Rechercher des sujets et suivre l'actualité : rassembler des sources, vérifier les affirmations et résumer avec citations. |

### Sécurité de l'information — 1 agents

| Agent | Rôle |
|---|---|
| [`security-analyst`](agents/security-analyst.md) | Analyste de sécurité défensive — contrôle phishing, mots de passe et 2FA, audit de comptes et sécurité des données en IA. |

### Entrepreneuriat et affaires — 1 agents

| Agent | Rôle |
|---|---|
| [`startup-advisor`](agents/startup-advisor.md) | Conseiller startup — validation d'idée, modèle d'affaires, présentation investisseurs et expériences de tarification. |

---

## En français

**Frostig Skills** — 175 skills et 30 agents au format ouvert Agent Skills, par Noam Frostig, Frostig Knowledge Transfer.
Combine les bibliothèques de skills et d'agents de frostig.co.il avec des skills distillés du travail de production réel, couvrant chaque domaine du travail avec l'IA : écriture, recherche, code, données, marketing, ventes, opérations, finances, juridique, RH, éducation, design et médias, productivité, sécurité, service client, entrepreneuriat, vie personnelle, et jeux de boutique.
Installation : copier depuis `skills/` dans le répertoire skills de votre agent et depuis `agents/` dans son répertoire agents, ou coller tout fichier dans un agent de chat. Index machine : `adapters/index.json`.
