# Cheat Sheet: Markdown

## Basic syntax

```markdown
# Heading 1        ## Heading 2        ### Heading 3
**bold**   *italic*   ~~strikethrough~~   `inline code`
[link text](https://example.com)
![image description](image.png)
> quote
---
- list          1. numbered        - [ ] task  - [x] done
```

## Tables

```markdown
| Column | Column | Number |
|---|:---:|---:|
| left | center | right |
```
`:---` left, `:---:` center, `---:` right. In right-to-left text the alignment flips visually — check in the preview.

## Code blocks

````markdown
```python
print("hello")
```
````
The language name after the three backticks gives syntax highlighting. A block inside a block — four outer backticks.

## Links and references

```markdown
[link to a file](docs/guide.md)          <!-- relative — works in the repo -->
[link to an anchor](#section-heading)    <!-- spaces become hyphens -->
https://example.com                      <!-- auto-link on GitHub -->
```

## GitHub-specific

```markdown
> [!NOTE]        highlighted note
> [!TIP]         tip
> [!WARNING]     warning
@username        mention    #123  reference to an issue/PR
```

## Right-to-left text in Markdown

- Right-to-left text works well; the paragraph direction is set by the first strong character.
- A sentence that starts in English and continues in a right-to-left language can flip — start in the right-to-left language or wrap it in `<span dir="rtl">...</span>`.
- Code, commands and paths always in backticks — that keeps them LTR.
- A right-to-left list: the marker appears on the right automatically in most renderers.

## Good document structure

```markdown
# One heading only (H1)
Opening sentence: what the document is and who it is for.
## Sections (H2) in reading order
### Subsections only if needed
```

## Rules of thumb

- A blank line between paragraphs, headings and lists — without it the rendering breaks.
- One H1 heading per document; do not skip levels (H2 then H4).
- Descriptive link text: not "click here", but "[the installation guide](...)".
- A list longer than 7 items? Split it into sections or a table.
- Check the preview before committing — especially tables and mixed-direction text.
