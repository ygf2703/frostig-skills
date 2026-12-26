# Hoja de referencia: Markdown

## Sintaxis básica

```markdown
# Título 1        ## Título 2        ### Título 3
**negrita**   *cursiva*   ~~tachado~~   `código en línea`
[texto del enlace](https://example.com)
![descripción de la imagen](image.png)
> cita
---
- lista          1. numerada        - [ ] tarea  - [x] hecha
```

## Tablas

```markdown
| columna | columna | número |
|---|:---:|---:|
| izquierda | centro | derecha |
```
`:---` izquierda, `:---:` centro, `---:` derecha. En hebreo RTL la alineación se invierte visualmente: compruébalo en la vista previa.

## Bloque de código

````markdown
```python
print("hola")
```
````
El nombre del lenguaje tras las tres comillas invertidas da resaltado de sintaxis. Bloque dentro de bloque: cuatro comillas invertidas externas.

## Enlaces y referencias

```markdown
[enlace a un archivo](docs/guide.md)          <!-- relativo: funciona en el repositorio -->
[enlace a un ancla](#título-de-la-sección)    <!-- los espacios se convierten en guiones -->
https://example.com                           <!-- enlace automático en GitHub -->
```

## Especial de GitHub

```markdown
> [!NOTE]        nota destacada
> [!TIP]         consejo
> [!WARNING]     advertencia
@username        mención    #123  referencia a issue/PR
```

## Hebreo en Markdown

- El texto en hebreo funciona de maravilla; la dirección del párrafo se determina por el primer carácter fuerte.
- Una frase que empieza en inglés y continúa en hebreo puede invertirse: empieza en hebreo o envuélvela en `<span dir="rtl">...</span>`.
- El código, los comandos y las rutas siempre entre comillas invertidas: así se mantienen LTR.
- Lista en hebreo: el marcador aparecerá a la derecha automáticamente en la mayoría de las vistas.

## Buena estructura de documento

```markdown
# Un solo título (H1)
Frase de apertura: qué es el documento y para quién.
## Secciones (H2) en orden de lectura
### Subsecciones solo si hacen falta
```

## Reglas prácticas

- Línea en blanco entre párrafos, títulos y listas: sin ella la vista se rompe.
- Un solo título H1 por documento; no saltes niveles (H2 y luego H4).
- Texto de enlace descriptivo: no «haz clic aquí», sino «[guía de instalación](...)».
- ¿Lista de más de 7 elementos? Divídela en secciones o en una tabla.
- Comprueba la vista previa antes del commit, especialmente tablas y hebreo mezclado.
