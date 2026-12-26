# Antisèche : Markdown

## Syntaxe de base

```markdown
# Titre 1        ## Titre 2        ### Titre 3
**gras**   *italique*   ~~barré~~   `code en ligne`
[texte du lien](https://example.com)
![description de l'image](image.png)
> citation
---
- liste          1. numérotée        - [ ] tâche  - [x] faite
```

## Tableaux

```markdown
| colonne | colonne | nombre |
|---|:---:|---:|
| gauche | centre | droite |
```
`:---` gauche, `:---:` centre, `---:` droite. En hébreu RTL, l'alignement s'inverse visuellement — vérifiez dans l'aperçu.

## Bloc de code

````markdown
```python
print("bonjour")
```
````
Le nom du langage après les trois accents graves donne la coloration syntaxique. Un bloc dans un bloc — quatre accents graves à l'extérieur.

## Liens et références

```markdown
[lien vers un fichier](docs/guide.md)          <!-- relatif — fonctionne dans le dépôt -->
[lien vers une ancre](#titre-de-la-section)    <!-- les espaces deviennent des tirets -->
https://example.com                             <!-- lien automatique sur GitHub -->
```

## Spécial GitHub

```markdown
> [!NOTE]        note mise en évidence
> [!TIP]         astuce
> [!WARNING]     avertissement
@username        mention    #123  référence à une issue/PR
```

## L'hébreu en Markdown

- Le texte hébreu fonctionne très bien ; la direction du paragraphe est déterminée par le premier caractère fort.
- Une phrase qui commence en anglais et continue en hébreu peut s'inverser — commencez en hébreu ou enveloppez-la dans `<span dir="rtl">...</span>`.
- Le code, les commandes et les chemins toujours entre accents graves — ainsi ils restent en LTR.
- Liste en hébreu : le marqueur apparaît à droite automatiquement dans la plupart des affichages.

## Bonne structure de document

```markdown
# Un seul titre (H1)
Phrase d'ouverture : ce qu'est le document et pour qui.
## Sections (H2) dans l'ordre de lecture
### Sous-sections seulement si nécessaire
```

## Règles pratiques

- Une ligne vide entre paragraphes, titres et listes — sans elle, l'affichage casse.
- Un seul titre H1 par document ; ne sautez pas de niveaux (H2 puis H4).
- Un texte de lien descriptif : pas « cliquez ici », mais « [guide d'installation](...) ».
- Une liste de plus de 7 éléments ? Découpez-la en sections ou en tableau.
- Vérifiez l'aperçu avant le commit — surtout les tableaux et l'hébreu mélangé.
