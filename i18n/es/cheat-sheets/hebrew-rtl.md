# Hoja de referencia: hebreo y RTL

## Lo básico en HTML/CSS

```html
<html lang="he" dir="rtl">
```
```css
/* Preferible usar propiedades lógicas: funcionan en ambas direcciones */
margin-inline-start: 16px;   /* en lugar de margin-left */
padding-inline-end: 12px;    /* en lugar de padding-right */
inset-inline-start: 0;       /* en lugar de left */
text-align: start;           /* en lugar de left/right */
border-inline-start: 2px solid #ccc;
```

| En lugar de (físico) | Escribe (lógico) |
|---|---|
| `margin-left/right` | `margin-inline-start/end` |
| `padding-left/right` | `padding-inline-start/end` |
| `left/right` | `inset-inline-start/end` |
| `text-align: left` | `text-align: start` |
| `float: left` | Flexbox/Grid con el `dir` correcto |

## Texto mixto: hebreo + inglés + números

- Los números y las palabras en inglés dentro de una frase en hebreo "saltan": es el algoritmo bidi, no un bug tuyo.
- Envuelve una unidad en inglés/numérica en `<bdi>...</bdi>` o pon `dir="ltr"` en el elemento.
- Teléfono, correo, URL, código: siempre `dir="ltr"` y alineación a la izquierda.
- Signos de puntuación al final de una frase en hebreo con una última palabra en inglés: revísalos visualmente, es el lugar clásico donde se rompe.
- Fecha: `12.1.2026` es clara; `01/12/2026` confunde. Escribe el mes con palabra cuando puedas.

## Iconos y direcciones

| Se invierte en RTL | No se invierte |
|---|---|
| Flecha de atrás / adelante, flecha de enviar | Reloj, logotipo, medios (play), gráfico de tiempo |
| Progreso (progress) de derecha a izquierda | Marca de verificación, búsqueda, ajustes |

## Fuentes hebreas

| Uso | Fuentes recomendadas |
|---|---|
| Interfaz / sitio web | Heebo, Assistant, Rubik |
| Titulares con carácter | Frank Ruhl Libre, David Libre |
| Documentos oficiales | David, Narkisim (del sistema) |
| Código con hebreo | Evitarlo; código en inglés, comentarios breves |

Regla: el tamaño del hebreo debe ser un poco mayor que el del inglés con el mismo peso: las letras son más bajas. `line-height: 1.6` como mínimo para texto corrido.

## Escritura hebrea limpia

- Ortografía plena y constante: "תוכנית" o "תכנית": elige una y manténla.
- Guion hebreo ־ entre palabras compuestas (בית־ספר) o guion normal -, con constancia.
- Comillas: "así" en hebreo, no 'así'.
- Números: hasta diez con palabras en texto literario; en interfaz y datos, cifras.
- Género: redacta de forma neutra cuando puedas ("יש ללחוץ" en lugar de "לחץ/י"); al dirigirte a una persona concreta, según lo que se sepa.
- Sin calcos: "בסופו של יום" y "לקחת חלק" son inglés disfrazado. Escribe "בסוף" y "להשתתף".

## Revisión rápida antes de publicar

- [ ] `lang="he" dir="rtl"` en el html
- [ ] No hay `left/right` fijos en el CSS de maquetación
- [ ] Teléfonos, correos y números no se invirtieron
- [ ] Flechas y carruseles en la dirección correcta
- [ ] El texto largo no se corta ni se desborda en móvil
- [ ] La puntuación al final de las frases está en su sitio
