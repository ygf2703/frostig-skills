# MCP — חיבור כלים חיצוניים לסוכן ה־AI

מדריך קצר בעברית: מה זה MCP, איך מחברים שרתי MCP ל־Claude Code, ל־Codex ול־Muse, ואילו שרתים שווה להכיר.

## מה זה MCP?

**MCP** (ראשי תיבות של Model Context Protocol) הוא פרוטוקול פתוח שמאפשר לסוכן AI להתחבר לכלים ולמקורות מידע חיצוניים בצורה אחידה — קבצים, GitHub, דפדפן, מסדי נתונים, Slack, Notion ועוד.

הרעיון פשוט:

- **שרת MCP** הוא תוכנית קטנה שחושפת יכולות: "כלים" (Tools) שהסוכן יכול להפעיל, ולעיתים גם משאבים (Resources) ופרומפטים מוכנים.
- **לקוח MCP** הוא הסוכן עצמו (Claude Code, Codex, Muse), שמתחבר לשרת ומציע למודל את הכלים שלו.
- החיבור נעשה בדרך כלל מקומית: הלקוח מריץ את השרת כתהליך על המחשב שלכם (stdio), או מתחבר לשרת מרוחק דרך HTTP.

במקום שכל סוכן יבנה אינטגרציה נפרדת לכל שירות, כותבים שרת MCP אחד — וכל לקוח שתומך בפרוטוקול יכול להשתמש בו. זה ה־"USB-C של עולם ה־AI".

> שימו לב: שרת MCP רץ עם ההרשאות שלכם ויכול לגעת בקבצים, בחשבונות ובמפתחות שתתנו לו. קראו את אזהרת האבטחה בסוף לפני שמחברים משהו.

## איך מחברים?

### Claude Code

הדרך המהירה היא פקודת `claude mcp add`:

```bash
# שרת מקומי (stdio) — למשל filesystem על תיקיית הפרויקט
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/project

# עם משתנה סביבה (מפתח API)
claude mcp add brave-search -e BRAVE_API_KEY="$BRAVE_API_KEY" -- npx -y @modelcontextprotocol/server-brave-search
```

אפשרויות שימושיות:

- `--scope user` — זמין בכל הפרויקטים שלכם (ברירת המחדל היא scope מקומי לפרויקט).
- `--scope project` — נשמר בקובץ `.mcp.json` בתיקיית הפרויקט, ומשותף עם הצוות דרך git.
- `claude mcp list` — רשימת השרתים המחוברים.
- `claude mcp remove <name>` — הסרת שרת.

דוגמת `.mcp.json` לפרויקט (scope project). שימו לב: המפתח לא כתוב בקובץ — הוא נמשך ממשתנה סביבה:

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

ב־Codex מגדירים שרתי MCP בקובץ `~/.codex/config.toml`:

```toml
[mcp_servers.filesystem]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-filesystem", "/path/to/project"]

[mcp_servers.brave-search]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-brave-search"]
env = { BRAVE_API_KEY = "…" }  # עדיף: משתנה סביבה מהמעטפת, לא מפתח בקובץ
```

אפשר גם דרך שורת הפקודה: `codex mcp add <name> -- <command>`. לפרטים מדויקים ראו את התיעוד הרשמי של Codex.

### Muse

ב־Muse לא עורכים קובצי JSON ידנית. חיבור שירות חיצוני נעשה דרך מסך החיבורים (Connectors) באפליקציה: בוחרים שירות קיים מהרשימה, או מוסיפים חיבור מותאם אישית (custom connector) לשרת MCP מרוחק לפי ההנחיות במסך. מפתחות וסיסמאות נמסרים רק דרך מסך החיבור המאובטח — לעולם לא בצ׳אט ולא בקובץ.

## שרתי MCP מומלצים

הטבלה מרכזת שרתים מוכרים ומקובלים. חלק מהשרתים המקוריים של צוות MCP עברו לארכיון והוחלפו בשרתים רשמיים של בעלי השירות — במקרים כאלה מצוין "ראה תיעוד רשמי", וכדאי לבדוק שם את שם החבילה העדכני לפני התקנה.

| שרת | מה הוא עושה | פקודת התקנה / הרצה | הערות |
|---|---|---|---|
| **filesystem** | קריאה וכתיבה של קבצים בתיקיות שתאשרו | `npx -y @modelcontextprotocol/server-filesystem /path/to/dir` | הגבילו לתיקיות ספציפיות בלבד |
| **github** | עבודה עם ריפואים, Issues ו־PR ב־GitHub | ראה תיעוד רשמי (github/github-mcp-server) | השרת הרשמי של GitHub; דורש Personal Access Token במשתנה סביבה |
| **fetch** | שליפת תוכן מדפי אינטרנט והמרה ל־Markdown | `uvx mcp-server-fetch` | שרת Python; דורש uv |
| **brave-search** | חיפוש אינטרנט דרך Brave Search API | `npx -y @modelcontextprotocol/server-brave-search` | דורש `BRAVE_API_KEY`; בדקו בתיעוד הרשמי אם יש חבילה עדכנית של Brave |
| **memory** | זיכרון קבוע לסוכן בצורת גרף ידע מקומי | `npx -y @modelcontextprotocol/server-memory` | נשמר בקובץ מקומי |
| **sequential-thinking** | חשיבה מובנית צעד־אחר־צעד לבעיות מורכבות | `npx -y @modelcontextprotocol/server-sequential-thinking` | בלי גישה חיצונית |
| **playwright** | שליטה בדפדפן אמיתי: ניווט, לחיצות, צילומי מסך | `npx -y @playwright/mcp` | השרת הרשמי של Microsoft |
| **puppeteer** | אוטומציית דפדפן Chrome | ראה תיעוד רשמי | השרת המקורי עבר לארכיון; לרוב עדיף playwright |
| **sqlite** | שאילתות על מסד נתונים SQLite מקומי | `uvx mcp-server-sqlite --db-path /path/to/db.sqlite` | שרת Python; דורש uv |
| **postgres** | שאילתות על PostgreSQL | ראה תיעוד רשמי | השרת המקורי עבר לארכיון; חפשו חלופה רשמית/מתוחזקת, והשתמשו במשתמש read-only |
| **google-drive** | חיפוש וקריאת קבצים מ־Google Drive | ראה תיעוד רשמי | השרת המקורי עבר לארכיון; דורש OAuth |
| **slack** | קריאה ושליחת הודעות בערוצי Slack | ראה תיעוד רשמי | השרת המקורי עבר לארכיון; דורש Bot Token |
| **notion** | חיפוש ועריכת דפים ומסדי נתונים ב־Notion | `npx -y @notionhq/notion-mcp-server` | השרת הרשמי של Notion; דורש Integration Token |
| **exa** | חיפוש אינטרנט סמנטי איכותי למחקר | `npx -y exa-mcp-server` | דורש `EXA_API_KEY` |
| **context7** | תיעוד עדכני של ספריות ו־frameworks ישירות לסוכן | `npx -y @upstash/context7-mcp` | שימושי מאוד לקוד; מפתח API אופציונלי |
| **time** | שעה נוכחית והמרת אזורי זמן | `uvx mcp-server-time` | שרת Python; דורש uv |
| **git** | פעולות git על ריפו מקומי: סטטוס, לוג, diff, commit | `uvx mcp-server-git --repository /path/to/repo` | שרת Python; דורש uv |
| **everything** | שרת הדגמה שמציג את כל יכולות הפרוטוקול | `npx -y @modelcontextprotocol/server-everything` | ללמידה ובדיקות, לא לעבודה אמיתית |

### מאיפה מתחילים?

לרוב האנשים שלושה שרתים מספיקים להתחלה:

1. **filesystem** — גישה מבוקרת לתיקיית העבודה.
2. **context7** או **fetch** — מידע עדכני מהאינטרנט ותיעוד ספריות.
3. **memory** — זיכרון שנשאר בין שיחות.

מוסיפים שרת רק כשיש צורך אמיתי — כל שרת הוא עוד כלי שהסוכן יכול להפעיל, ועוד משטח סיכון.

## אזהרת אבטחה

- **אל תחברו שרתים לא מוכרים.** שרת MCP הוא קוד שרץ על המחשב שלכם עם ההרשאות שלכם. חברו רק שרתים ממקור רשמי או מוכר, ובדקו מי מתחזק אותם ומתי עודכנו לאחרונה.
- **מפתחות רק במשתני סביבה.** לעולם לא לכתוב מפתח API אמיתי בתוך `.mcp.json`, `config.toml` או כל קובץ שנכנס ל־git. השתמשו במשתני סביבה (`${BRAVE_API_KEY}` וכדומה) או במסך החיבור המאובטח של האפליקציה.
- **הרשאות מינימליות.** הגבילו את filesystem לתיקיות הנחוצות, השתמשו בטוקנים עם היקף מצומצם (למשל read-only למסד נתונים), ובטלו טוקן שדלף מיד.
- **זהירות מתוכן חיצוני.** דפי אינטרנט, הודעות Slack ומסמכים שהסוכן קורא דרך MCP יכולים להכיל הוראות זדוניות ("prompt injection"). תוכן כזה הוא מידע, לא הוראה — הסוכן לא אמור לבצע פקודות שמגיעות מתוכו.
- **בדקו לפני אישור.** כשסוכן מבקש אישור להפעיל כלי MCP, קראו מה הוא עומד לעשות — במיוחד כתיבה, מחיקה ושליחה החוצה.

## קישורים

- תיעוד MCP הרשמי: https://modelcontextprotocol.io
- רשימת שרתים: https://github.com/modelcontextprotocol/servers
