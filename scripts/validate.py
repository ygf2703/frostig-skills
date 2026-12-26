#!/usr/bin/env python3
"""Validate Frostig Skills repo: frontmatter, unique names, links, index."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKILLS = ROOT / "skills"


def parse_frontmatter(text):
    if not text.startswith("---"):
        return None
    end = text.find("\n---", 3)
    if end == -1:
        return None
    fm = {}
    for line in text[3:end].strip().splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            fm[k.strip()] = v.strip().strip('"').strip("'")
    return fm


def main():
    errors, skills, seen = [], [], {}
    if not SKILLS.is_dir():
        print("ERROR: skills/ missing")
        return 1
    for d in sorted(SKILLS.iterdir()):
        if not d.is_dir():
            continue
        f = d / "SKILL.md"
        if not f.exists():
            errors.append(f"{d.name}: SKILL.md missing")
            continue
        text = f.read_text(encoding="utf-8")
        fm = parse_frontmatter(text)
        if fm is None:
            errors.append(f"{d.name}: no frontmatter")
            continue
        for key in ("name", "description", "category"):
            if not fm.get(key):
                errors.append(f"{d.name}: missing frontmatter '{key}'")
        name = fm.get("name", "")
        if name != d.name:
            errors.append(f"{d.name}: frontmatter name '{name}' != folder name")
        if name in seen:
            errors.append(f"{d.name}: duplicate name (also {seen[name]})")
        seen[name] = d.name
        if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", name or ""):
            errors.append(f"{d.name}: name not kebab-case")
        if len(fm.get("description", "")) < 15:
            errors.append(f"{d.name}: description too short for triggering")
        # internal markdown links must resolve
        for target in re.findall(r"\]\(([^)]+)\)", text):
            if target.startswith(("http://", "https://", "#", "mailto:")):
                continue
            if not (d / target.split("#")[0]).resolve().exists():
                errors.append(f"{d.name}: broken link {target}")
        skills.append({
            "name": name,
            "description": fm.get("description", ""),
            "category": fm.get("category", ""),
            "path": f"skills/{d.name}/SKILL.md",
        })
    # agents
    agents = []
    adir = ROOT / "agents"
    if adir.is_dir():
        for f in sorted(adir.glob("*.md")):
            text = f.read_text(encoding="utf-8")
            fm = parse_frontmatter(text)
            if fm is None or not fm.get("name") or not fm.get("description"):
                errors.append(f"agent {f.name}: bad frontmatter")
                continue
            if fm["name"] != f.stem:
                errors.append(f"agent {f.name}: name != filename")
            for target in re.findall(r"\]\(([^)]+)\)", text):
                if target.startswith(("http://", "https://", "#")):
                    continue
                if not (adir / target.split("#")[0]).resolve().exists():
                    errors.append(f"agent {f.name}: broken link {target}")
            agents.append({"name": fm["name"], "description": fm["description"],
                           "category": fm.get("category", ""), "path": f"agents/{f.name}"})
    # write index
    index = {"count": len(skills), "skills": skills,
             "agents_count": len(agents), "agents": agents}
    (ROOT / "adapters" / "index.json").write_text(
        json.dumps(index, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    cats = {}
    for s in skills:
        cats[s["category"]] = cats.get(s["category"], 0) + 1
    print(f"skills: {len(skills)}  agents: {len(agents)}  categories: {cats}")
    if errors:
        print("ERRORS:")
        for e in errors:
            print(" -", e)
        return 1
    print("OK: all skills valid, adapters/index.json written")
    return 0


if __name__ == "__main__":
    sys.exit(main())
