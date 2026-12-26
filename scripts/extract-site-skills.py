#!/usr/bin/env python3
"""Extract Noam's 94 skills from skills-library.html into skills/<name>/SKILL.md.
Content preserved verbatim; category + source added to frontmatter."""
import html
import re
import sys
from pathlib import Path

SRC = Path.home() / "workspace/site-lehav/frostigknowledgetransfer/skills-library.html"
OUT = Path(__file__).resolve().parent.parent / "skills"

CAT_EN = {
    "עריכה וביקורת ספרותית": "literary",
    "ניהול משימות": "tasks",
    "עיצוב תמונות": "image-design",
    "עיצוב סרטונים": "video-design",
    "ניתוח נתונים": "data",
    "כתיבת תוכן": "content",
    "חדשות ואקטואליה יומי": "news",
    "כתיבת תוכן למדריכים מקצועיים": "guides",
    "עריכת וידאו מקצועית": "video-editing",
    "הנהלת חשבונות": "accounting",
    "דוור: סינון, בדיקה וטיפול בדואר": "mail",
    "עיצוב עמודי נחיתה": "landing-pages",
    "עיצוב תיקי מותג": "brand",
    "סקילים כלליים": "general",
    "פיתוח ובדיקות": "dev",
    "סוכנים, מסמכים ונתונים": "agents-docs",
}


def main():
    h = SRC.read_text(encoding="utf-8")
    # split by h2 category headings, keep order
    parts = re.split(r"<h2[^>]*>(.*?)</h2>", h, flags=re.S)
    # parts: [pre, cat1, body1, cat2, body2, ...]
    count, names, skipped = 0, [], []
    for i in range(1, len(parts) - 1, 2):
        cat_he = re.sub(r"<[^>]+>", "", parts[i]).strip()
        cat = CAT_EN.get(cat_he, "general")
        for block in re.findall(r"<details.*?</details>", parts[i + 1], flags=re.S):
            m = re.search(r"<pre[^>]*><code[^>]*>(.*?)</code></pre>", block, flags=re.S)
            if not m:
                skipped.append((cat_he, "no pre"))
                continue
            text = html.unescape(m.group(1)).strip() + "\n"
            nm = re.search(r"^name:\s*(\S+)", text, flags=re.M)
            if not nm:
                skipped.append((cat_he, "no name"))
                continue
            name = nm.group(1).strip()
            # inject category + source into frontmatter, keep body verbatim
            if text.startswith("---"):
                end = text.find("\n---", 3)
                fm, rest = text[3:end], text[end:]
                if "category:" not in fm:
                    fm = fm.rstrip() + f"\ncategory: {cat}\nsource: frostig.co.il skills library by Noam Frostig"
                text = "---" + fm + rest
            d = OUT / name
            if d.exists() and (d / "SKILL.md").exists():
                skipped.append((name, "already exists (new skill wins)"))
                continue
            d.mkdir(parents=True, exist_ok=True)
            (d / "SKILL.md").write_text(text, encoding="utf-8")
            count += 1
            names.append(name)
    print(f"extracted: {count}")
    print("skipped:", skipped)
    print("names:", ", ".join(names))
    return 0


if __name__ == "__main__":
    sys.exit(main())
