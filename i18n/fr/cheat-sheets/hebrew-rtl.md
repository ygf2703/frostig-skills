# Fiche mémo : hébreu et RTL

## Les bases en HTML/CSS

```html
<html lang="he" dir="rtl">
```
```css
/* Préférer les propriétés logiques — elles fonctionnent dans les deux directions */
margin-inline-start: 16px;   /* au lieu de margin-left */
padding-inline-end: 12px;    /* au lieu de padding-right */
inset-inline-start: 0;       /* au lieu de left */
text-align: start;           /* au lieu de left/right */
border-inline-start: 2px solid #ccc;
```

| Au lieu de (physique) | Écrivez (logique) |
|---|---|
| `margin-left/right` | `margin-inline-start/end` |
| `padding-left/right` | `padding-inline-start/end` |
| `left/right` | `inset-inline-start/end` |
| `text-align: left` | `text-align: start` |
| `float: left` | Flexbox/Grid avec le bon `dir` |

## Texte mixte : hébreu + anglais + nombres

- Les nombres et les mots anglais dans une phrase hébraïque « sautent » — c'est l'algorithme bidi, pas votre bug.
- Entourez une unité anglaise/numérique de `<bdi>...</bdi>` ou de `dir="ltr"` sur l'élément.
- Téléphone, e-mail, URL, code : toujours `dir="ltr"` et alignés à gauche.
- La ponctuation en fin de phrase hébraïque avec un dernier mot anglais — vérifiez visuellement, c'est l'endroit classique où ça casse.
- Date : `12.1.2026` est clair ; `01/12/2026` prête à confusion. Écrivez le mois en toutes lettres quand c'est possible.

## Icônes et directions

| Se retourne en RTL | Ne se retourne pas |
|---|---|
| Flèche retour / avant, flèche d'envoi | Horloge, logo, média (play), graphique temporel |
| Progression (progress) de droite à gauche | Coche, recherche, paramètres |

## Polices hébraïques

| Usage | Polices recommandées |
|---|---|
| Interface / site | Heebo, Assistant, Rubik |
| Titres avec du caractère | Frank Ruhl Libre, David Libre |
| Documents officiels | David, Narkisim (système) |
| Code avec de l'hébreu | À éviter ; code en anglais, commentaires courts |

Règle : la taille de l'hébreu doit être légèrement plus grande que celle de l'anglais à graisse égale — les lettres sont plus basses. `line-height: 1.6` minimum pour le texte courant.

## Écriture hébraïque propre

- Orthographe pleine et constante : « תוכנית » ou « תכנית » — choisissez-en une et tenez-vous-y.
- Trait d'union hébraïque ־ entre mots composés (בית־ספר) ou trait d'union normal - avec constance.
- Guillemets : « כך » en hébreu, pas 'כך'.
- Nombres : jusqu'à dix en toutes lettres dans un texte littéraire ; dans une interface et des données — des chiffres.
- Genre : formulez de façon neutre quand c'est possible (« יש ללחוץ » au lieu de « לחץ/י ») ; quand on s'adresse à une personne précise — selon ce que l'on sait.
- Pas de calque de traduction : « בסופו של יום » et « לקחת חלק » sont de l'anglais déguisé. Écrivez « בסוף » et « להשתתף ».

## Vérification rapide avant publication

- [ ] `lang="he" dir="rtl"` sur le html
- [ ] Pas de `left/right` rigides dans le CSS de mise en page
- [ ] Téléphones, e-mails et nombres ne se sont pas inversés
- [ ] Flèches et carrousels dans la bonne direction
- [ ] Le texte long n'est ni coupé ni débordant sur mobile
- [ ] La ponctuation en fin de phrase est au bon endroit
