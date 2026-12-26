#!/usr/bin/env python3
"""Extract Noam's 16 agents from agents-library.html into agents/<name>.md.
Original definition preserved; recommended repo skills + activation appended."""
import html
import re
import sys
from pathlib import Path

SRC = Path.home() / "workspace/site-lehav/frostigknowledgetransfer/agents-library.html"
ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "agents"

# recommended skills from this repo, per agent
RECOMMENDED = {
    "hebrew-literary-editor": ["literary-developmental-editing", "hebrew-literary-orthography", "literary-punctuation-dialogue", "senior-literary-critique", "hebrew-book-typesetting"],
    "office-manager": ["task-closure-report", "approval-before-publishing", "daily-status-check"],
    "bookkeeping-manager": ["task-closure-report", "verify-before-handover"],
    "marketing-manager": ["frostig-facebook-content", "ai-news-post", "launch-post-personal-voice", "proposal-pricing"],
    "social-media-manager": ["frostig-facebook-content", "linkedin-company-content", "social-distribution-scope", "tiktok-campaign-pack"],
    "sales-manager": ["proposal-pricing", "nonprofit-sales-materials", "client-testimonials"],
    "facebook-copywriter": ["frostig-facebook-content", "launch-post-personal-voice", "design-no-red"],
    "linkedin-copywriter": ["linkedin-company-content", "launch-post-personal-voice"],
    "instagram-content-creator": ["tiktok-campaign-pack", "real-asset-promo-media", "instagram-account-recovery"],
    "customer-service-manager": ["approval-before-publishing", "task-closure-report", "honest-limits"],
    "research-and-news-assistant": ["ai-news-post", "research-and-recommend", "honest-limits"],
    "orchestrator-planner": ["agent-handover", "approval-before-publishing", "task-closure-report"],
    "quality-reviewer": ["verify-before-handover", "website-preview-qa", "honest-limits"],
    "code-reviewer": ["verify-before-handover", "honest-limits"],
    "brand-book-designer": ["design-no-red", "frostig-website", "real-asset-promo-media"],
    "elisha-the-doubter": ["honest-limits", "research-and-recommend", "verify-before-handover"],
}

CATEGORY = {
    "hebrew-literary-editor": "content", "office-manager": "operations",
    "bookkeeping-manager": "operations", "marketing-manager": "marketing",
    "social-media-manager": "marketing", "sales-manager": "marketing",
    "facebook-copywriter": "marketing", "linkedin-copywriter": "marketing",
    "instagram-content-creator": "marketing", "customer-service-manager": "operations",
    "research-and-news-assistant": "research", "orchestrator-planner": "orchestration",
    "quality-reviewer": "quality", "code-reviewer": "quality",
    "brand-book-designer": "design", "elisha-the-doubter": "quality",
}

ACTIVATION = """
## סקילים מומלצים מהריפו
{skills}

## איך מפעילים
- **Claude Code (subagent):** העתק קובץ זה אל `.claude/agents/{name}.md` בפרויקט או `~/.claude/agents/` אישי, וקרא לסוכן בשמו.
- **Codex:** הדבק את ההגדרה ל־`AGENTS.md` של הפרויקט או פתח session עם ההגדרה כהוראת מערכת; חבר את הסקילים המומלצים מ־`~/.codex/skills/`.
- **Muse:** שמור את ההגדרה כהוראת תפקיד לסוכן משנה, או הדבק בתחילת משימה עם הסקילים המומלצים.
- **Instinct:** הדבק את כל ההגדרה בתחילת השיחה: "פעלי כסוכן הבא:" ואז המשימה.
"""

def main():
    h = SRC.read_text(encoding="utf-8")
    OUT.mkdir(parents=True, exist_ok=True)
    count, names = 0, []
    for block in re.findall(r"<details.*?</details>", h, flags=re.S):
        m = re.search(r"<pre[^>]*><code[^>]*>(.*?)</code></pre>", block, flags=re.S)
        if not m:
            continue
        text = html.unescape(m.group(1)).strip() + "\n"
        nm = re.search(r"^name:\s*(\S+)", text, flags=re.M)
        if not nm:
            continue
        name = nm.group(1).strip()
        if text.startswith("---"):
            end = text.find("\n---", 3)
            fm, rest = text[3:end], text[end:]
            if "category:" not in fm:
                fm = fm.rstrip() + f"\ncategory: {CATEGORY.get(name, 'general')}\nsource: frostig.co.il agents library by Noam Frostig"
            text = "---" + fm + rest
        skills = "\n".join(f"- [`{s}`](../skills/{s}/SKILL.md)" for s in RECOMMENDED.get(name, [])) or "- לפי המשימה, מהקטלוג ב־README"
        text = text.rstrip() + "\n" + ACTIVATION.format(skills=skills, name=name)
        (OUT / f"{name}.md").write_text(text, encoding="utf-8")
        count += 1
        names.append(name)
    print(f"extracted agents: {count}")
    print(", ".join(names))
    return 0

if __name__ == "__main__":
    sys.exit(main())
