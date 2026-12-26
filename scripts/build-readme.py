#!/usr/bin/env python3
"""Generate README.md: taxonomy coverage map + skill catalog + agent catalog.
Run scripts/validate.py first (writes adapters/index.json)."""
import json
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
data = json.loads((ROOT / "adapters/index.json").read_text(encoding="utf-8"))
by_cat = defaultdict(list)
for s in data["skills"]:
    by_cat[s["category"]].append(s)
agents_by_cat = defaultdict(list)
for a in data.get("agents", []):
    agents_by_cat[a["category"]].append(a)

CAT_HE = {
    "games": "משחקים וחנויות", "media": "מדיה ועיצוב", "content": "תוכן ורשתות",
    "web": "אתרים וכלים", "product": "מוצר ומכירה", "workflow": "שיטת עבודה",
    "literary": "עריכה וביקורת ספרותית", "tasks": "ניהול משימות",
    "image-design": "עיצוב תמונות", "video-design": "עיצוב סרטונים",
    "data": "דאטה ואקסל", "news": "חדשות ואקטואליה", "guides": "מדריכים מקצועיים",
    "video-editing": "עריכת וידאו", "accounting": "כספים וחשבוניות",
    "mail": "דואר", "landing-pages": "עמודי נחיתה", "brand": "תיקי מותג",
    "general": "סקילים כלליים", "dev": "קוד ופיתוח", "agents-docs": "סוכנים ומסמכים",
    "frostig-business": "הרצאות, קורסים וייעוץ", "music": "מוזיקה",
    "hr": "משאבי אנוש וגיוס", "legal": "משפטי וחוזים", "security": "אבטחת מידע",
    "entrepreneurship": "יזמות ועסקים", "personal": "אישי ובית",
    "customer-service": "שירות לקוחות", "research": "מחקר וניתוח",
    "operations": "תפעול ופרויקטים", "education": "חינוך והדרכה",
    "productivity": "פרודוקטיביות, אימייל ויומן", "sales": "מכירות ולקוחות",
    "marketing": "שיווק ורשתות", "design": "עיצוב", "quality": "איכות ובקרה",
    "orchestration": "תזמור סוכנים",
}

# Taxonomy: area -> (skill categories, agent categories)
TAXONOMY = [
    ("כתיבה ותוכן", ["content", "literary", "guides", "general"], ["content", "marketing"]),
    ("מחקר וניתוח", ["research", "news"], ["research", "quality"]),
    ("קוד ופיתוח", ["dev", "web", "agents-docs"], ["quality"]),
    ("דאטה ואקסל", ["data"], ["data"]),
    ("שיווק ורשתות", ["content", "brand", "landing-pages"], ["marketing"]),
    ("מכירות ולקוחות", ["sales", "product"], ["marketing"]),
    ("תפעול ופרויקטים", ["operations", "tasks", "workflow"], ["operations", "orchestration"]),
    ("כספים וחשבוניות", ["accounting"], ["operations"]),
    ("משפטי וחוזים", ["legal"], ["legal"]),
    ("משאבי אנוש וגיוס", ["hr"], ["hr"]),
    ("חינוך והדרכה", ["education", "frostig-business", "guides"], ["education", "frostig-business"]),
    ("עיצוב ומדיה", ["media", "image-design", "video-design", "video-editing", "brand", "music"], ["design", "media", "music"]),
    ("פרודוקטיביות, אימייל ויומן", ["productivity", "mail", "tasks"], ["operations", "personal"]),
    ("אבטחת מידע", ["security"], ["security"]),
    ("שירות לקוחות", ["customer-service"], ["operations"]),
    ("יזמות ועסקים", ["entrepreneurship", "frostig-business"], ["entrepreneurship"]),
    ("אישי ובית", ["personal"], ["personal"]),
    ("משחקים וחנויות", ["games"], ["games"]),
]

lines = []
lines.append("# Frostig Skills — ספריית הסקילים והסוכנים של Frostig")
lines.append("")
lines.append(f"**{data['count']} סקילים ו־{data.get('agents_count', 0)} סוכנים** בפורמט Agent Skills פתוח (`SKILL.md`), מאת נעם פרוסטיג, Frostig Knowledge Transfer.")
lines.append("הספרייה מאחדת את ספריות האתר של נעם (frostig.co.il — סקילים וסוכנים) עם סקילים וסוכנים מהעבודה בפועל, ומקיפה את כל תחומי העבודה עם AI.")
lines.append("")
lines.append("## התקנה לפי סוכן")
lines.append("")
lines.append("| סוכן | סקילים | סוכנים |")
lines.append("|---|---|---|")
lines.append("| Claude Code | העתק מ־`skills/` אל `~/.claude/skills/` או `.claude/skills/` | העתק מ־`agents/` אל `.claude/agents/` |")
lines.append("| Codex | העתק אל `~/.codex/skills/` או הפנה מ־`AGENTS.md` | הדבק הגדרה ל־`AGENTS.md` |")
lines.append("| Muse | העתק אל `~/workspace/custom-skills/` | הוראת תפקיד לסוכן משנה |")
lines.append("| Instinct | הדבקה — `adapters/instinct-paste.md` | הדבקת הגדרת הסוכן בתחילת שיחה |")
lines.append("")
lines.append("אינדקס מכונה: `adapters/index.json`. בדיקת תקינות: `python3 scripts/validate.py`.")
lines.append("")
lines.append("## מפת כיסוי — כל תחומי העבודה עם AI")
lines.append("")
lines.append("| תחום | סקילים | סוכנים מובילים |")
lines.append("|---|---|---|")
for area, scats, acats in TAXONOMY:
    n = sum(len(by_cat.get(c, [])) for c in scats)
    ags = [a for c in acats for a in agents_by_cat.get(c, [])]
    ag_txt = ", ".join(f"[{a['name']}]({a['path']})" for a in ags[:4]) or "—"
    lines.append(f"| {area} | {n} | {ag_txt} |")
lines.append("")
lines.append("## קטלוג סקילים לפי נושאים")
for cat in sorted(by_cat, key=lambda c: -len(by_cat[c])):
    items = sorted(by_cat[cat], key=lambda s: s["name"])
    lines.append("")
    lines.append(f'<a id="{cat}"></a>')
    lines.append("")
    lines.append(f"### {CAT_HE.get(cat, cat)} — {len(items)} סקילים")
    lines.append("")
    lines.append("| סקיל | תיאור |")
    lines.append("|---|---|")
    for s in items:
        lines.append(f"| [`{s['name']}`]({s['path']}) | {s['description'].replace('|', chr(92)+'|')} |")
lines.append("")
lines.append("## קטלוג סוכנים לפי נושאים")
for cat in sorted(agents_by_cat, key=lambda c: -len(agents_by_cat[c])):
    items = sorted(agents_by_cat[cat], key=lambda a: a["name"])
    lines.append("")
    lines.append(f"### {CAT_HE.get(cat, cat)} — {len(items)} סוכנים")
    lines.append("")
    lines.append("| סוכן | תפקיד |")
    lines.append("|---|---|")
    for a in items:
        lines.append(f"| [`{a['name']}`]({a['path']}) | {a['description'].replace('|', chr(92)+'|')} |")
lines.append("")
lines.append("---")
lines.append("")
lines.append("## English")
lines.append("")
lines.append(f"**Frostig Skills** — {data['count']} skills and {data.get('agents_count', 0)} agents in the open Agent Skills format, by Noam Frostig, Frostig Knowledge Transfer.")
lines.append("Combines the frostig.co.il skills and agents libraries with skills distilled from real production work, covering every area of working with AI: writing, research, code, data, marketing, sales, operations, finance, legal, HR, education, design and media, productivity, security, customer service, entrepreneurship, personal life, and store games.")
lines.append("Install: copy from `skills/` into your agent's skills directory and from `agents/` into its agents directory, or paste any file into a chat agent. Machine index: `adapters/index.json`.")
lines.append("")
(ROOT / "README.md").write_text("\n".join(lines), encoding="utf-8")
print(f"README.md: {data['count']} skills, {data.get('agents_count',0)} agents, {len(by_cat)} skill categories")
