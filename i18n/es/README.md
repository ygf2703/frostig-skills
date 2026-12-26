# Frostig Skills — la biblioteca de habilidades y agentes de Frostig


**Idiomas:** [עברית](../../README.md) · [English](../en/README.md) · [Русский](../ru/README.md) · Español (aquí) · [Français](../fr/README.md)
![Skills](https://img.shields.io/badge/skills-175-blue) ![Agents](https://img.shields.io/badge/agents-30-yellow) ![Prompts](https://img.shields.io/badge/prompts-80-blue) ![Workflows](https://img.shields.io/badge/workflows-16-yellow) ![Packs](https://img.shields.io/badge/profession%20packs-8-blue) ![Templates](https://img.shields.io/badge/templates-12-yellow) ![MCP](https://img.shields.io/badge/MCP%20servers-18-blue) ![Hebrew](https://img.shields.io/badge/language-Hebrew%20%2B%20English-yellow)

**175 habilidades, 30 agentes, 80 prompts, 16 flujos de trabajo, 8 paquetes por profesión, 12 plantillas, 8 hojas de referencia y 18 servidores MCP**: todo en hebreo, en el formato abierto Agent Skills (`SKILL.md`), de Noam Frostig, Frostig Knowledge Transfer.
La biblioteca une las bibliotecas del sitio de Noam (frostig.co.il: habilidades y agentes) con habilidades y agentes del trabajo real, y abarca todos los ámbitos del trabajo con IA.

## Qué hay en el repositorio: mapa de contenidos

| Parte | Qué contiene | Cantidad |
|---|---|---|
| [`skills/`](skills/) | Habilidades en formato abierto, catalogadas por temas | 175 |
| [`agents/`](agents/) | Agentes listos, con rol, personalidad y habilidades recomendadas | 30 |
| [`prompts/`](prompts/README.md) | Prompts listos para copiar en hebreo + inglés, 8 categorías | 80 |
| [`workflows/`](workflows/README.md) | Flujos de trabajo de principio a fin, con pasos y puntos de aprobación | 16 |
| [`packs/`](packs/README.md) | Paquetes por profesión: conferenciante, emprendedor, desarrollador, profesional del marketing, directivo, docente, autónomo, organización sin ánimo de lucro | 8 |
| [`templates/`](templates/README.md) | Plantillas listas: presupuesto, programa, publicación, correo, plan de negocio y más | 12 |
| [`cheat-sheets/`](cheat-sheets/README.md) | Hojas de referencia rápidas: prompts, Claude Code, Codex, RTL, Git y más | 8 |
| [`mcp/`](mcp/README.md) | Servidores MCP recomendados, con instalación y ejemplos de configuración | 18 |
| [`adapters/`](adapters/) | AGENTS.md, CLAUDE.md, pegado para Instinct, índice JSON | — |
| `install.sh` / `install.ps1` | Instalación en un comando para Claude Code / Codex / Muse, incluido un paquete por profesión | — |

```bash
./install.sh --target all            # todo, para todos los agentes
./install.sh --pack lecturer         # solo el paquete del conferenciante
./install.sh --list                  # qué hay
```

## Instalación según el agente

| Agente | Habilidades | Agentes |
|---|---|---|
| Claude Code | Copia desde `skills/` a `~/.claude/skills/` o `.claude/skills/` | Copia desde `agents/` a `.claude/agents/` |
| Codex | Copia a `~/.codex/skills/` o remite desde `AGENTS.md` | Pega la definición en `AGENTS.md` |
| Muse | Copia a `~/workspace/custom-skills/` | Instrucción de rol para un subagente |
| Instinct | Pegado: `adapters/instinct-paste.md` | Pegado de la definición del agente al inicio de una conversación |

Índice para máquinas: `adapters/index.json`. Comprobación de integridad: `python3 scripts/validate.py`.

## Mapa de cobertura: todos los ámbitos del trabajo con IA

| Ámbito | Habilidades | Agentes destacados |
|---|---|---|
| Escritura y contenido | 33 | [hebrew-literary-editor](agents/hebrew-literary-editor.md), [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md) |
| Investigación y análisis | 8 | [research-and-news-assistant](agents/research-and-news-assistant.md), [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Código y desarrollo | 16 | [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Datos y Excel | 7 | [data-analyst](agents/data-analyst.md) |
| Marketing y redes | 30 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Ventas y clientes | 4 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Operaciones y proyectos | 15 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Finanzas y facturas | 6 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Legal y contratos | 3 | [legal-assistant](agents/legal-assistant.md) |
| Recursos humanos y contratación | 4 | [hr-recruiter](agents/hr-recruiter.md) |
| Educación y formación | 13 | [educator](agents/educator.md), [ai-lecturer-assistant](agents/ai-lecturer-assistant.md) |
| Diseño y medios | 30 | [brand-book-designer](agents/brand-book-designer.md), [promo-media-producer](agents/promo-media-producer.md), [music-release-manager](agents/music-release-manager.md) |
| Productividad, correo y calendario | 13 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Seguridad de la información | 4 | [security-analyst](agents/security-analyst.md) |
| Atención al cliente | 3 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Emprendimiento y negocios | 10 | [startup-advisor](agents/startup-advisor.md) |
| Personal y hogar | 4 | [personal-assistant](agents/personal-assistant.md) |
| Juegos y tiendas | 8 | [game-studio-agent](agents/game-studio-agent.md), [play-store-publisher](agents/play-store-publisher.md) |

## Catálogo de habilidades por temas

<a id="content"></a>

### Contenido y redes: 12 habilidades

| Habilidad | Descripción |
|---|---|
| [`ai-news-post`](skills/ai-news-post/SKILL.md) | Úsala para las publicaciones de noticias de IA de Frostig dos veces por semana: buscar y verificar una noticia de IA, escribirla en hebreo con un gráfico limpio y publicarla en la página de Facebook, en grupos como página y en LinkedIn como empresa sin chocar con la publicación diaria. Se activa con noticias de IA, publicación de lunes y miércoles. |
| [`blog-article`](skills/blog-article/SKILL.md) | Escribe un artículo de blog estructurado en el que cada afirmación factual tenga una fuente. |
| [`case-study`](skills/case-study/SKILL.md) | Escribe un caso de estudio de un cliente usando solo cifras y citas reales. |
| [`fan-community-content`](skills/fan-community-content/SKILL.md) | Úsala para contenido de una comunidad de aficionados en torno a un equipo deportivo: publicaciones e historias del día del partido, etiquetado de organismos oficiales como la liga, la federación y la policía, verificación de la hora de inicio y el recinto en la fuente y un tono apasionado sin incitación. Se activa con contenido de aficionados, publicación de aficionados, historia del partido, día de partido, etiquetar a la administración de la liga, hora del pitido inicial. |
| [`frostig-facebook-content`](skills/frostig-facebook-content/SKILL.md) | Úsala para el contenido profesional de Facebook de Frostig Knowledge Transfer: publicación diaria en la página, redacción, programación, diseño de imagen limpio, medición del rendimiento e informe semanal de crecimiento con borradores para aprobación. Se activa con publicación de Facebook, publicación diaria, contenido de la página, informe semanal, rendimiento de la publicación, página profesional. |
| [`instagram-account-recovery`](skills/instagram-account-recovery/SKILL.md) | Úsala cuando una cuenta de Instagram de Noam/Frostig/NFAZTIC esté desactivada, suspendida o bloqueada, o se haya perdido el acceso: vía oficial de recuperación, carta de escalación, cronología de pruebas, sin elusión, sin cuenta de reemplazo y sin soporte de pago sin una decisión explícita. Se activa con Instagram desactivado, cuenta suspendida, recuperación de Instagram, apelación. |
| [`landing-copy`](skills/landing-copy/SKILL.md) | Escribe el texto de una página de destino: titular de resultado, beneficios con pruebas, llamada a la acción repetida y tratamiento de objeciones. |
| [`launch-post-personal-voice`](skills/launch-post-personal-voice/SKILL.md) | Úsala para las publicaciones de lanzamiento de Noam/Frostig que anuncian una herramienta, un producto, un juego o una función nueva: voz de historia personal en lugar de anuncio técnico, redacción exacta del usuario conservada y alcance de distribución acordado primero. Se activa con publicación de lanzamiento, anuncio, lanzamiento, construí una herramienta, herramienta nueva. |
| [`linkedin-company-content`](skills/linkedin-company-content/SKILL.md) | Úsala solo para el contenido de la página de empresa de LinkedIn de Frostig Knowledge Transfer: adaptar publicaciones de Facebook y de noticias de IA al tono de LinkedIn, redactar para aprobación y programar como empresa, nunca desde el perfil personal. Se activa con publicación de LinkedIn, página de empresa, publicación en LinkedIn. |
| [`linkedin-post-writer`](skills/linkedin-post-writer/SKILL.md) | Escribe una publicación de LinkedIn en un estilo de la casa configurable. |
| [`newsletter-writer`](skills/newsletter-writer/SKILL.md) | Escribe un número de boletín: asunto, apertura personal, tres elementos y una llamada a la acción. |
| [`social-distribution-scope`](skills/social-distribution-scope/SKILL.md) | Úsala antes de cualquier distribución social amplia para Frostig/Noam: una publicación a muchos destinos (página, grupos, idiomas, redes). Delimita la lista de destinos, la carga de aprobaciones, la identidad por destino, el seguimiento de pendientes de administradores y las reglas de parada. Se activa con publicar en todas partes, todos los grupos, distribución, a todos los grupos, súbelo a todas partes. |

<a id="landing-pages"></a>

### Páginas de destino: 10 habilidades

| Habilidad | Descripción |
|---|---|
| [`artisan-workshop-landing`](skills/artisan-workshop-landing/SKILL.md) | Diseña una página de destino con un cálido aire de taller artesanal. |
| [`bauhaus-poster-landing`](skills/bauhaus-poster-landing/SKILL.md) | Diseña una página de destino como un cartel geométrico de la Bauhaus. |
| [`botanical-organic-landing`](skills/botanical-organic-landing/SKILL.md) | Diseña una página de destino con un aire botánico y orgánico tranquilo. |
| [`brutalist-raw-landing`](skills/brutalist-raw-landing/SKILL.md) | Diseña una página de destino con un aspecto brutalista crudo y honesto. |
| [`candy-playful-landing`](skills/candy-playful-landing/SKILL.md) | Diseña una página de destino con un aspecto de caramelo pastel y juguetón. |
| [`editorial-magazine-landing`](skills/editorial-magazine-landing/SKILL.md) | Diseña una página de destino con un aspecto editorial de portada de revista. |
| [`hand-drawn-notebook-landing`](skills/hand-drawn-notebook-landing/SKILL.md) | Diseña una página de destino que parezca una página viva de un cuaderno de bocetos. |
| [`neon-night-landing`](skills/neon-night-landing/SKILL.md) | Diseña una página de destino con un aspecto nocturno de neón oscuro y luminoso. |
| [`retro-groove-landing`](skills/retro-groove-landing/SKILL.md) | Diseña una página de destino con un cálido ritmo retro de los años setenta. |
| [`street-collage-landing`](skills/street-collage-landing/SKILL.md) | Diseña una página de destino como un ruidoso collage de arte callejero. |

<a id="general"></a>

### Habilidades generales: 10 habilidades

| Habilidad | Descripción |
|---|---|
| [`decision-matrix`](skills/decision-matrix/SKILL.md) | Compara opciones frente a criterios ponderados para que una decisión se tome por razones, no por estado de ánimo. |
| [`faq-builder`](skills/faq-builder/SKILL.md) | Convierte contenido existente en unas preguntas frecuentes que la gente realmente hace, con respuestas breves y honestas. |
| [`gift-finder`](skills/gift-finder/SKILL.md) | Encuentra ideas de regalo ajustadas a la persona, la ocasión y el presupuesto, con razonamiento, no listas genéricas. |
| [`hebrew-language-editing`](skills/hebrew-language-editing/SKILL.md) | Edita, corrige y puntúa texto en hebreo (עריכה לשונית, הגהה ופיסוק) conservando el significado y la voz del autor. |
| [`learning-plan`](skills/learning-plan/SKILL.md) | Crea un plan de autoestudio paso a paso para cualquier tema, con hitos y práctica en cada etapa. |
| [`name-generator`](skills/name-generator/SKILL.md) | Genera candidatos de nombre para un producto, un negocio o un curso, agrupados por estilo, con primeras comprobaciones de disponibilidad. |
| [`prompt-improver`](skills/prompt-improver/SKILL.md) | Reescribe un prompt tosco como un prompt claro y completo para cualquier herramienta de IA antes de enviarlo. |
| [`text-summarizer`](skills/text-summarizer/SKILL.md) | Resume un texto largo fielmente: cada hecho clave se conserva, nada se inventa, con la extensión que elige el usuario. |
| [`tone-rewriter`](skills/tone-rewriter/SKILL.md) | Reescribe un texto en un tono distinto (formal, amistoso, firme, cálido) sin cambiar ni un solo hecho. |
| [`translator-localizer`](skills/translator-localizer/SKILL.md) | Traduce texto entre idiomas conservando el tono, el registro y el encaje cultural, no una traducción palabra por palabra. |

<a id="games"></a>

### Juegos y tiendas: 8 habilidades

| Habilidad | Descripción |
|---|---|
| [`admob-gentle-ads`](skills/admob-gentle-ads/SKILL.md) | Integra anuncios suaves de AdMob en un juego de Frostig: anuncios de bonificación que el jugador elige y un intersticial solo en las transiciones de capítulo, sin banners, con consentimiento UMP y un puente AndroidAds para WebView. Úsala al añadir, conectar o comprobar la monetización de un juego. |
| [`app-store-aso`](skills/app-store-aso/SKILL.md) | Úsala para la optimización en tiendas de aplicaciones en Google Play y App Store: nombre y subtítulo de la aplicación, descripción corta y completa, palabras clave en hebreo e inglés, capturas que venden, icono y actualizaciones de la ficha. Se activa con ASO, optimización para la tienda, nombre de la aplicación, descripción corta, palabras clave, capturas para la tienda, icono. |
| [`build-html5-game`](skills/build-html5-game/SKILL.md) | Construye un juego HTML5 en hebreo y RTL en un solo archivo, con sendero de niveles, capítulos, modos, logros, monedas y verificación sin interfaz. Úsala al crear o ampliar un juego de navegador o móvil de Frostig, al prototipar un bucle de juego o al preparar un juego para empaquetarlo en WebView. |
| [`multiplayer-leaderboard`](skills/multiplayer-leaderboard/SKILL.md) | Añade multijugador y clasificaciones sin inicio de sesión a un juego de Frostig: identidad por apodo, backend con Netlify Functions y Blobs, tablas globales semanales y de todos los tiempos, enlaces de reto a amigos y fallo de red silencioso. Úsala al añadir puntuaciones, clasificaciones o funciones de retar a un amigo sin cuentas. |
| [`package-android-aab`](skills/package-android-aab/SKILL.md) | Empaqueta un juego HTML5 de un solo archivo como un Android App Bundle (AAB) firmado, con un envoltorio WebView ligero, targetSdk/minSdk correctos, un almacén de claves de subida separado por aplicación y un versionCode creciente. Úsala al preparar un juego de Frostig para subirlo a Google Play o al reconstruirlo para una actualización. |
| [`play-privacy-data-safety`](skills/play-privacy-data-safety/SKILL.md) | Escribe y mantiene una política de privacidad y las declaraciones de seguridad de los datos de Google Play para un juego de Frostig, cubriendo el ID de publicidad, el apodo y las puntuaciones, el alojamiento en Netlify y la actualización de las declaraciones en la misma versión que una función. Úsala al preparar el envío a la tienda, al añadir anuncios o clasificaciones, o al auditar la recopilación de datos. |
| [`publish-google-play`](skills/publish-google-play/SKILL.md) | Publica un juego de Frostig en Google Play Console con fichas en hebreo e inglés, gráficos, declaraciones, clasificación de contenido, envío a revisión, publicación automática y comprobaciones diarias de estado. Úsala al subir una aplicación nueva o una actualización, al completar la presencia en la tienda o al seguir una revisión. |
| [`rhythm-game-from-tracks`](skills/rhythm-game-from-tracks/SKILL.md) | Úsala al construir o ampliar un juego de ritmo a partir de las pistas propias de un artista: agrupar las pistas en mundos por un tema común, niveles de dificultad, velocidad y duración, un sendero ramificado con rutas de reto y de alivio, y mostrar el nombre de la pista al final del nivel. Se activa con juego de ritmo, mundos, niveles de dificultad, sendero, pistas para el juego. |

<a id="brand"></a>

### Manuales de marca: 8 habilidades

| Habilidad | Descripción |
|---|---|
| [`brand-applications-suite`](skills/brand-applications-suite/SKILL.md) | Aplica una identidad de marca terminada a puntos de contacto reales (tarjeta de visita, firma de correo, presentación, redes sociales y papelería) en hebreo RTL. |
| [`brand-book-qa-review`](skills/brand-book-qa-review/SKILL.md) | Control de calidad de un manual de marca terminado antes de la entrega: integridad, coherencia, corrección RTL y preparación para producción. |
| [`brand-book-rtl-layout`](skills/brand-book-rtl-layout/SKILL.md) | Estructura y diseño del propio documento del manual de marca en RTL completo: orden de capítulos, rejilla, portada y páginas de muestras. |
| [`brand-color-palette-builder`](skills/brand-color-palette-builder/SKILL.md) | Construye o elige una paleta de colores completa para una marca, con nombres en hebreo, valores hex, proporciones de uso y reglas de contraste, incluidas cinco paletas listas. |
| [`brand-positioning-hebrew`](skills/brand-positioning-hebrew/SKILL.md) | Construye la base estratégica de un manual de marca en hebreo: posicionamiento, promesa, valores, público y personalidad de la marca. |
| [`brand-voice-hebrew`](skills/brand-voice-hebrew/SKILL.md) | Define cómo escribe y habla la marca en hebreo: emoción, forma de dirigirse, vocabulario y ejemplos de redacción. |
| [`hebrew-brand-typography`](skills/hebrew-brand-typography/SKILL.md) | Construye un sistema tipográfico hebreo para un manual de marca: roles de Heebo y Assistant, escala, pesos y reglas para combinar con caracteres latinos. |
| [`logo-usage-rules`](skills/logo-usage-rules/SKILL.md) | Escribe el capítulo del logotipo de un manual de marca: espacio libre, tamaños mínimos, versiones de color, fondos y reglas de uso incorrecto. |

<a id="data"></a>

### Datos y Excel: 7 habilidades

| Habilidad | Descripción |
|---|---|
| [`ab-test-read`](skills/ab-test-read/SKILL.md) | Lee resultados de pruebas A/B con comprobaciones de unidad de análisis, denominador y madurez. |
| [`cohort-retention`](skills/cohort-retention/SKILL.md) | Analiza la retención por cohorte de registro con definiciones explícitas de activo y madurez. |
| [`csv-insights`](skills/csv-insights/SKILL.md) | Perfila una hoja de cálculo y saca a la luz tendencias, valores atípicos y segmentos con cifras. |
| [`dashboard-design`](skills/dashboard-design/SKILL.md) | Úsala al diseñar un panel de control, una vista de KPI, una página de métricas o un informe de ventas u operaciones, al elegir gráficos e indicadores, o al revisar un panel en cuanto a claridad y visualizaciones engañosas. |
| [`excel-formulas-and-pivots`](skills/excel-formulas-and-pivots/SKILL.md) | Úsala cuando el usuario necesita fórmulas de Excel o Google Sheets, tablas dinámicas, búsquedas, sumas condicionales, nombres de función en hebreo o inglés, corregir errores de fórmula o resumir datos de una hoja de cálculo. |
| [`sales-dashboard`](skills/sales-dashboard/SKILL.md) | Produce un resumen de ventas recurrente comparando solo los periodos presentes en los datos. |
| [`survey-analyzer`](skills/survey-analyzer/SKILL.md) | Analiza resultados de encuestas con advertencias sobre la muestra, hallazgos y tablas cruzadas. |

<a id="agents-docs"></a>

### Agentes y documentos: 7 habilidades

| Habilidad | Descripción |
|---|---|
| [`agent-handoff-brief`](skills/agent-handoff-brief/SKILL.md) | Escribe un brief de entrega autónomo para que un agente de IA pueda pasar una tarea a otro agente, o a una persona, sin perder contexto. |
| [`contract-review`](skills/contract-review/SKILL.md) | Lee un contrato o unas condiciones de servicio y señala las cláusulas arriesgadas, confusas y faltantes en lenguaje sencillo, con preguntas que plantear antes de firmar. |
| [`docx-report-builder`](skills/docx-report-builder/SKILL.md) | Construye un documento de Word bien estructurado (informe, carta, propuesta) con encabezados reales, estilos y una composición limpia. |
| [`mcp-builder`](skills/mcp-builder/SKILL.md) | Diseña un servidor MCP pequeño y seguro: qué herramientas exponer, cómo describirlas y cómo probarlas con un modelo. |
| [`pdf-extractor`](skills/pdf-extractor/SKILL.md) | Extrae texto, tablas y campos clave de un PDF a un resultado estructurado y limpio, y señala lo que no se pudo leer. |
| [`skill-creator`](skills/skill-creator/SKILL.md) | Convierte un flujo de trabajo repetido en un SKILL.md nuevo y probado que cualquier herramienta de IA pueda seguir. |
| [`xlsx-model-builder`](skills/xlsx-model-builder/SKILL.md) | Construye o repara una hoja de cálculo con estructura limpia, fórmulas que funcionan y comprobaciones integradas, para que se pueda confiar en las cifras. |

<a id="workflow"></a>

### Método de trabajo: 7 habilidades

| Habilidad | Descripción |
|---|---|
| [`agent-handover`](skills/agent-handover/SKILL.md) | Úsala al hacerse cargo del trabajo de otro agente o asistente, preparar un archivo de traspaso, ejecutar el modo sombra, repartir canales entre agentes o coordinarse a través de Noam cuando no hay un canal directo entre agentes. El traspaso transfiere conocimiento, no permisos; demuestra valor añadido, no duplicación. |
| [`approval-before-publishing`](skills/approval-before-publishing/SKILL.md) | Úsala antes de enviar, publicar, programar, compartir, pedir, invitar o distribuir cualquier cosa externamente para Frostig: página o grupos de Facebook, LinkedIn, Instagram, WhatsApp, correo, materiales para clientes, envíos a tiendas o uso compartido de archivos. Requiere aprobación puntual explícita, salvo que la acción esté dentro de una tarea definida claramente aprobada. |
| [`daily-status-check`](skills/daily-status-check/SKILL.md) | Úsala para una comprobación diaria y discreta del estado de cosas que esperan a otros (revisión en la tienda de aplicaciones, aprobaciones, entregas o respuestas pendientes), comprobando cada mañana e informando solo cuando algo cambió o se requiere acción, y cerrando el seguimiento cuando se resuelve. Se activa con comprobación diaria, comprobación diaria de estado, seguimiento de la mañana, comprueba cada mañana, informa solo si cambió. |
| [`honest-limits`](skills/honest-limits/SKILL.md) | Úsala cuando una tarea choca con una limitación conocida: fotos de origen débiles, parecido facial, recursos faltantes, permisos no disponibles, identificación incierta o un error ya cometido. Di el límite pronto, pide material mejor, deja de producir versiones sobre una entrada débil y corrige los errores rápido y sin ponerte a la defensiva. |
| [`research-and-recommend`](skills/research-and-recommend/SKILL.md) | Úsala para la investigación de productos, viajes, herramientas o servicios para Noam: búsqueda exhaustiva, precio total incluidos los accesorios necesarios, una recomendación clara con su principal inconveniente, existencias físicas cercanas cuando se pidan y restricciones actualizadas a mitad de la búsqueda. El interés no es intención de compra; nunca abras el pago ni la conexión de una cartera sin que se pida. |
| [`task-closure-report`](skills/task-closure-report/SKILL.md) | Úsala al final de cada tarea, distribución, construcción, corrección o encargo de investigación de Frostig para informar de qué se hizo, qué no se envió o no se hizo y cómo se verificó, con enlaces, elementos pendientes y la siguiente decisión necesaria. Nunca presentes un trabajo parcial como completo. |
| [`verify-before-handover`](skills/verify-before-handover/SKILL.md) | Úsala antes de entregar a Noam para su revisión cualquier herramienta, sitio web, juego, archivo, imagen de publicación, vídeo, presentación o construcción: pruebas de principio a fin con entrada real, comprobaciones de descarga, ancho móvil, enlaces y botones, y declaración explícita de lo que no se verificó. Nunca entregues trabajo sin probar como si estuviera listo. |

<a id="accounting"></a>

### Finanzas y facturas: 6 habilidades

| Habilidad | Descripción |
|---|---|
| [`accountant-handoff-pack`](skills/accountant-handoff-pack/SKILL.md) | Prepara un paquete de entrega para el contable. |
| [`bank-reconciliation`](skills/bank-reconciliation/SKILL.md) | Concilia un extracto bancario con los libros. |
| [`expense-categorizer`](skills/expense-categorizer/SKILL.md) | Clasifica los gastos según reglas que define el usuario. |
| [`invoice-and-quote`](skills/invoice-and-quote/SKILL.md) | Prepara presupuestos y facturas: campos obligatorios, líneas, totales, condiciones de pago, validez y seguimiento de cobros. Úsala cuando se pida escribir un presupuesto, un documento de precios de propuesta, los datos de una factura o un recordatorio de pago, o seguir quién no ha pagado. No es asesoramiento fiscal ni legal. |
| [`invoice-data-check`](skills/invoice-data-check/SKILL.md) | Comprueba una factura antes de registrarla. |
| [`monthly-close-checklist`](skills/monthly-close-checklist/SKILL.md) | Lista de comprobación del cierre mensual con un responsable y una fecha por elemento. |

<a id="frostig-business"></a>

### Charlas, cursos y consultoría: 6 habilidades

| Habilidad | Descripción |
|---|---|
| [`ai-consulting-discovery`](skills/ai-consulting-discovery/SKILL.md) | Úsala para el descubrimiento en consultoría e implantación de IA de Frostig en una organización: mapear procesos, encontrar oportunidades de IA, delimitar un piloto, evaluar riesgos y preparación de los datos y definir métricas de éxito. Se activa con consultoría de IA, implantación de IA, mapeo de procesos, piloto de IA, descubrimiento, preparación para la IA. |
| [`client-testimonials`](skills/client-testimonials/SKILL.md) | Úsala para recoger, editar y publicar testimonios y recomendaciones de clientes de Frostig: solo nombre de pila o iniciales más organización, redacción auténtica y aprobación explícita antes de publicar en el sitio web o en canales sociales. Se activa con testimonio, recomendación, recomendación de cliente, reseña de cliente, prueba social, aprobación para publicar un testimonio. |
| [`course-curriculum`](skills/course-curriculum/SKILL.md) | Úsala para construir el programa de un curso o taller de Frostig: objetivos de aprendizaje, secuencia de sesiones, ejercicios y práctica, materiales, tareas y medición de los resultados de aprendizaje. Se activa con programa de curso, temario, diseño de taller, construcción de un curso, taller, plan de estudios, plan de lección, ejercicios. |
| [`lecture-design`](skills/lecture-design/SKILL.md) | Úsala para diseñar una charla o conferencia magistral de Frostig totalmente personalizada, ajustada 100/100 a un público concreto: diagnóstico del público, estructura narrativa, ejemplos, momentos de interacción, tiempos e impartición presencial frente a Zoom. Se activa con diseño de charla, conferencia magistral, charla, charla personalizada, planificación de una charla, presentación para una charla, esquema de charla, diagnóstico del público. |
| [`network-security-training`](skills/network-security-training/SKILL.md) | Úsala para diseñar e impartir formación de Frostig en comunicaciones, redes y seguridad de la información: laboratorios, escenarios de ataque y defensa y contenido adecuado al nivel de técnicos, ingenieros o directivos. Se activa con formación en redes, formación en seguridad, formación en redes y comunicaciones, seguridad de la información, laboratorios de red, ciber, TCP/IP, formación en cortafuegos. |
| [`proposal-pricing`](skills/proposal-pricing/SKILL.md) | Úsala para escribir una propuesta de Frostig y precios flexibles para charlas, cursos, formación, consultoría o implantación: precio según duración, tipo, lugar y público, con condiciones claras y seguimiento sin presión. Se activa con propuesta, presupuesto, precios, propuesta para un cliente, seguimiento, condiciones de pago. |

<a id="media"></a>

### Medios y diseño: 6 habilidades

| Habilidad | Descripción |
|---|---|
| [`design-no-red`](skills/design-no-red/SKILL.md) | Úsala para cualquier diseño para Noam Frostig: imagen de publicación, banner, portada, composición con logotipo, visual de juego o de sitio. Nada de rojo en absoluto, limpio y sencillo, el mensaje en el centro, logotipos de clientes intactos y otra versión sin discusión cuando no le gusta. Se activa con diseño para Noam, imagen de publicación, banner, portada, diseño visual, paleta de colores, dijo que no le gusta. |
| [`game-launch-video`](skills/game-launch-video/SKILL.md) | Úsala al hacer un vídeo de lanzamiento o exposición para un juego móvil que va a Google Play o App Store: captura real del juego en movimiento, gancho en los primeros segundos, locución y subtítulos en hebreo, cierre con el logotipo de la tienda, texto de publicación de lanzamiento con marcador para el enlace de la tienda y comprobación de la pronunciación con el usuario antes de la versión final. Se activa con vídeo de lanzamiento de juego, clip de lanzamiento en tienda, vídeo de exposición, tráiler de juego. |
| [`human-or-ai-images`](skills/human-or-ai-images/SKILL.md) | Úsala al construir un paquete de imágenes para un juego de adivinar humano o IA: mitad fotos reales de fuentes con licencia libre, con crédito y licencia registrados, y mitad imágenes de IA superrrealistas sobre los mismos temas, explicación honesta por imagen y compresión para el tamaño de la aplicación. Se activa con imágenes humano o IA, paquete real frente a IA, banco de imágenes gratuito con licencia, fotos realistas generadas por IA para un juego. |
| [`real-asset-promo-media`](skills/real-asset-promo-media/SKILL.md) | Úsala al crear un vídeo promocional, una imagen de publicación, una historia o un reel a partir de recursos reales que adjuntó el usuario: capturas de pantalla, logotipos, fotos, pantallas de la aplicación o tablas de datos. Se activa con medios promocionales, captura real, la imagen adjunta debe usarse, logotipo sobre fondo transparente, parecido facial, comprobación de glifos, narración sobre música, revisión de los fotogramas finales. |
| [`sports-promo-video`](skills/sports-promo-video/SKILL.md) | Úsala al hacer un vídeo promocional de un partido deportivo o una historia/reel: verifica los datos del partido y de la clasificación de la liga en la fuente antes de escribir el guion, juzga con honestidad el parecido facial de los jugadores y pide pronto fotos mejores, usa los colores del equipo. Se activa con promoción de partido, vídeo de encuentro, estadísticas de la clasificación, parecido de jugadores, colores del equipo. |
| [`tiktok-campaign-pack`](skills/tiktok-campaign-pack/SKILL.md) | Úsala al empaquetar una campaña de TikTok para su entrega o publicación: 7 vídeos verticales, portadas, textos listos con hashtags, orden semanal de publicación y un único ZIP unificado. Se activa con paquete de campaña de TikTok, siete vídeos, textos y hashtags listos para publicar, ZIP para entregar a otro agente o persona. |

<a id="literary"></a>

### Edición y crítica literaria: 6 habilidades

| Habilidad | Descripción |
|---|---|
| [`hebrew-book-typesetting`](skills/hebrew-book-typesetting/SKILL.md) | Maquetación de un libro en hebreo, RTL y preparación para pantalla o imprenta |
| [`hebrew-literary-orthography`](skills/hebrew-literary-orthography/SKILL.md) | Comprobación de la escritura, la ortografía y la coherencia lingüística en hebreo literario |
| [`literary-developmental-editing`](skills/literary-developmental-editing/SKILL.md) | Edición literaria y estructural conservando la voz del escritor |
| [`literary-final-proof`](skills/literary-final-proof/SKILL.md) | Corrección final, continuidad y control de calidad tras la maquetación |
| [`literary-punctuation-dialogue`](skills/literary-punctuation-dialogue/SKILL.md) | Puntuación literaria, diálogos y ritmo de lectura |
| [`senior-literary-critique`](skills/senior-literary-critique/SKILL.md) | Crítica literaria de alto nivel, razonada y basada en el texto |

<a id="dev"></a>

### Código y desarrollo: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`api-integration`](skills/api-integration/SKILL.md) | Úsala al conectarse a una API externa o un webhook: leer la documentación de la API, autenticación y claves API, endpoints, manejo de errores, reintentos, paginación y límites de velocidad, o depurar una integración fallida. |
| [`code-review`](skills/code-review/SKILL.md) | Revisa código o una pull request e informa de los problemas reales por gravedad: errores, seguridad, legibilidad y pruebas faltantes. |
| [`git-workflow`](skills/git-workflow/SKILL.md) | Úsala al trabajar con Git o GitHub: ramas, commits, pull requests, fusiones, rebases, conflictos, versiones, revisión de diffs o preparación de cambios para su aprobación antes de publicarlos. |
| [`systematic-debugging`](skills/systematic-debugging/SKILL.md) | Encuentra la causa raíz de un error paso a paso: reproducir, formular hipótesis, probarlas una a una, después corregir y verificar. |
| [`webapp-testing`](skills/webapp-testing/SKILL.md) | Planifica y ejecuta pruebas estructuradas para una página web o una aplicación, y escribe informes de errores claros con pasos para reproducirlos. |

<a id="video-editing"></a>

### Edición de vídeo: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`audio-cleanup-checklist`](skills/audio-cleanup-checklist/SKILL.md) | Lista de comprobación de limpieza de audio antes de exportar. |
| [`export-delivery-spec`](skills/export-delivery-spec/SKILL.md) | Especificación de exportación y entrega por plataforma. |
| [`pacing-and-hook-review`](skills/pacing-and-hook-review/SKILL.md) | Revisa el ritmo y la apertura de un vídeo. |
| [`rough-cut-plan`](skills/rough-cut-plan/SKILL.md) | Planifica un montaje preliminar a partir de material en bruto o una transcripción. |
| [`subtitle-timing-pass`](skills/subtitle-timing-pass/SKILL.md) | Comprueba los subtítulos en hebreo en cuanto a tiempos, saltos de línea y puntuación. |

<a id="image-design"></a>

### Diseño de imágenes: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`brand-social-post`](skills/brand-social-post/SKILL.md) | Compone una especificación para una imagen de marca en redes sociales. |
| [`infographic-builder`](skills/infographic-builder/SKILL.md) | Convierte un conjunto de datos en un plan de infografía de un solo mensaje. |
| [`linkedin-carousel`](skills/linkedin-carousel/SKILL.md) | Redacta una especificación diapositiva a diapositiva para un carrusel de LinkedIn. |
| [`presentation-deck`](skills/presentation-deck/SKILL.md) | Esboza una presentación con una idea por diapositiva. |
| [`screenshot-annotator`](skills/screenshot-annotator/SKILL.md) | Planifica anotaciones profesionales para una captura de pantalla, con enmascaramiento de privacidad primero. |

<a id="guides"></a>

### Guías profesionales: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`checklist-template`](skills/checklist-template/SKILL.md) | Convierte una guía en una lista de comprobación o una plantilla. |
| [`concept-explainer`](skills/concept-explainer/SKILL.md) | Explica con sencillez un concepto profesional complejo. |
| [`guide-outline`](skills/guide-outline/SKILL.md) | Planifica el esquema de una guía profesional práctica. |
| [`guide-review`](skills/guide-review/SKILL.md) | Revisa una guía existente en cuanto a claridad, integridad y vigencia. |
| [`step-by-step-howto`](skills/step-by-step-howto/SKILL.md) | Escribe instrucciones claras paso a paso. |

<a id="news"></a>

### Noticias y actualidad: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`daily-news-brief`](skills/daily-news-brief/SKILL.md) | Construye un breve informe diario de noticias a partir de fuentes que aporta el usuario. |
| [`event-timeline`](skills/event-timeline/SKILL.md) | Construye una cronología fechada de una historia en desarrollo. |
| [`headline-rewrite`](skills/headline-rewrite/SKILL.md) | Reescribe titulares para que sean precisos y no inflados. |
| [`source-cross-check`](skills/source-cross-check/SKILL.md) | Comprueba una afirmación de noticias frente a varias fuentes independientes. |
| [`weekly-news-digest`](skills/weekly-news-digest/SKILL.md) | Escribe un resumen semanal de noticias para un tema profesional. |

<a id="tasks"></a>

### Gestión de tareas: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`decision-log`](skills/decision-log/SKILL.md) | Registra las decisiones de un proyecto con contexto, opciones y razonamiento. |
| [`inbox-triage`](skills/inbox-triage/SKILL.md) | Clasifica una lista de correos por urgencia y sugiere las siguientes acciones. |
| [`meeting-notes`](skills/meeting-notes/SKILL.md) | Resume notas o una transcripción de una reunión en decisiones, acciones, responsables y fechas límite. |
| [`sprint-planner`](skills/sprint-planner/SKILL.md) | Divide un proyecto en hitos y tareas semanales con dependencias. |
| [`weekly-report`](skills/weekly-report/SKILL.md) | Escribe un informe semanal de estado con una estructura fija. |

<a id="mail"></a>

### Correo: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`mail-filter-rules`](skills/mail-filter-rules/SKILL.md) | Diseña reglas de filtrado del buzón. |
| [`mail-followup-tracker`](skills/mail-followup-tracker/SKILL.md) | Sigue los correos que esperan respuesta o acción. |
| [`mail-reply-draft`](skills/mail-reply-draft/SKILL.md) | Redacta una respuesta para que el usuario la revise. |
| [`mail-weekly-cleanup`](skills/mail-weekly-cleanup/SKILL.md) | Plan semanal de limpieza del buzón. |
| [`suspicious-mail-check`](skills/suspicious-mail-check/SKILL.md) | Comprueba un correo sospechoso antes de actuar sobre él. |

<a id="video-design"></a>

### Diseño de vídeos: 5 habilidades

| Habilidad | Descripción |
|---|---|
| [`short-video-script`](skills/short-video-script/SKILL.md) | Escribe un guion para un vídeo vertical corto con gancho, puntos y una llamada a la acción. |
| [`storyboard-planner`](skills/storyboard-planner/SKILL.md) | Planifica una lista ordenada de planos antes de una producción de vídeo. |
| [`subtitle-style`](skills/subtitle-style/SKILL.md) | Divide, sincroniza y resalta subtítulos de vídeo a partir de una transcripción existente. |
| [`video-edit-brief`](skills/video-edit-brief/SKILL.md) | Escribe un brief de edición estructurado para un editor de vídeo o una herramienta de edición. |
| [`webinar-recap-clip`](skills/webinar-recap-clip/SKILL.md) | Selecciona momentos destacados de la transcripción de un seminario web como candidatos a clip. |

<a id="security"></a>

### Seguridad de la información: 4 habilidades

| Habilidad | Descripción |
|---|---|
| [`account-security-audit`](skills/account-security-audit/SKILL.md) | Audita la seguridad de las cuentas de correo, banca, redes sociales, nube y trabajo: dispositivos conectados, sesiones activas, permisos de aplicaciones de terceros, opciones de recuperación, estado de 2FA y ajustes de uso compartido. Úsala cuando el usuario pida revisar la seguridad de sus cuentas, comprobar quién tiene acceso, limpiar permisos, encontrar dispositivos desconocidos o proteger cuentas tras un susto. |
| [`ai-data-safety`](skills/ai-data-safety/SKILL.md) | Decide qué datos es seguro introducir en herramientas de IA y chatbots: secretos, contraseñas, claves API, datos de clientes y empleados, registros financieros y médicos, anonimización, redacción y elección de herramientas empresariales de IA aprobadas. Úsala cuando el usuario quiera pegar un documento, una hoja de cálculo, código, un contrato o una lista de clientes en ChatGPT/Claude/Gemini o pregunte si compartir datos con la IA es seguro. |
| [`password-and-2fa-hygiene`](skills/password-and-2fa-hygiene/SKILL.md) | Establece una higiene de contraseñas: contraseñas únicas, un gestor de contraseñas, claves de acceso y autenticación de dos factores (2FA/MFA), códigos de recuperación y manejo seguro de códigos. Úsala cuando el usuario pregunte por contraseñas débiles o reutilizadas, elegir un gestor de contraseñas, activar 2FA, aplicaciones de autenticación, códigos SMS, claves de acceso o proteger una cuenta tras una brecha. |
| [`phishing-check`](skills/phishing-check/SKILL.md) | Comprueba un correo, SMS, mensaje de WhatsApp, alerta bancaria, aviso de entrega o enlace sospechoso en busca de señales de phishing, estafa y fraude; verifica al remitente por un canal independiente y decide pasos siguientes seguros sin hacer clic. Úsala cuando el usuario pregunte si un mensaje es legítimo, real, seguro o una estafa, o si debe hacer clic, pagar, responder o introducir un código. |

<a id="entrepreneurship"></a>

### Emprendimiento y negocios: 4 habilidades

| Habilidad | Descripción |
|---|---|
| [`business-idea-validation`](skills/business-idea-validation/SKILL.md) | Valida una idea de negocio o producto antes de construirla: define el problema, el cliente objetivo, la evidencia, los supuestos más arriesgados y un experimento barato con criterios de éxito claros. Úsala cuando el usuario tenga una idea de startup, un servicio, producto o curso nuevo y pregunte si funcionará, quién pagará, cómo probar la demanda o si construirlo. |
| [`business-model-canvas`](skills/business-model-canvas/SKILL.md) | Construye un lienzo de modelo de negocio de una página con cifras reales: segmentos de clientes, propuesta de valor, canales, fuentes de ingresos, precios, costes, recursos clave, socios y economía unitaria. Úsala cuando el usuario quiera un resumen de plan de negocio, un lienzo de modelo, un modelo de ingresos, una estructura de precios, una comprobación del punto de equilibrio o explicar cómo gana dinero el negocio. |
| [`pitch-deck-builder`](skills/pitch-deck-builder/SKILL.md) | Construye una presentación para inversores, socios o clientes: arco narrativo, problema, solución, tamaño del mercado, tracción, modelo de negocio, cifras, equipo y una petición clara. Úsala cuando el usuario necesite una presentación de captación, diapositivas para recaudar fondos, diapositivas de propuesta para un socio, una presentación de día de demostración o acortar y afinar una presentación existente. |
| [`pricing-experiment`](skills/pricing-experiment/SKILL.md) | Diseña y ejecuta un experimento de precios controlado: elige puntos de precio, segmentos, duración, métricas de éxito, barreras de protección y análisis de conversión, ingresos y abandono. Úsala cuando el usuario quiera subir precios, probar un precio nuevo, un descuento, un paquete, un nivel de suscripción o un muro de pago, o decidir cuánto cobrar por un producto, servicio o curso. |

<a id="hr"></a>

### Recursos humanos y contratación: 4 habilidades

| Habilidad | Descripción |
|---|---|
| [`cv-screening`](skills/cv-screening/SKILL.md) | Filtra, clasifica y preselecciona currículos frente a criterios declarados, con una puntuación razonada por candidato, citas de evidencia y una decisión humana: sin discriminación y sin rechazo automatizado. Úsala al revisar candidaturas para un puesto, construir una preselección o comparar candidatos con equidad. |
| [`employee-onboarding-plan`](skills/employee-onboarding-plan/SKILL.md) | Construye un plan de incorporación de empleados de 30/60/90 días: lista de comprobación previa, horario de la primera semana, roles de compañero y responsable, acceso y equipo, objetivos de aprendizaje, hitos y reuniones de seguimiento. Úsala cuando se incorpora una persona nueva, un puesto cambia de manos o la incorporación se improvisa y la gente se pierde. |
| [`interview-kit`](skills/interview-kit/SKILL.md) | Construye un kit de entrevista estructurado para un puesto: preguntas conductuales STAR asignadas a criterios, una tarea práctica de muestra de trabajo con rúbrica, tabla de puntuación, roles de los entrevistadores y comunicación con los candidatos. Úsala al preparar entrevistas, paneles de contratación o sustituir entrevistas por intuición por evidencia comparable. |
| [`job-description-writer`](skills/job-description-writer/SKILL.md) | Escribe o reescribe una descripción de puesto, una oferta de empleo, un anuncio de vacante o un perfil de rol en hebreo: requisitos imprescindibles reales, responsabilidades, lenguaje inclusivo sin sesgos, rango salarial cuando se aporte, modelo de trabajo y cómo postularse. Úsala al contratar, abrir un puesto o corregir una oferta que atrae a los candidatos equivocados. |

<a id="personal"></a>

### Personal y hogar: 4 habilidades

| Habilidad | Descripción |
|---|---|
| [`family-calendar-coordination`](skills/family-calendar-coordination/SKILL.md) | Coordina un calendario familiar compartido: eventos, recogidas, citas, recordatorios y detección de conflictos. Úsala cuando el usuario pida programar actividades familiares, coordinarse entre miembros del hogar, fijar recordatorios o alertas, resolver choques de calendario, planificar un horario familiar semanal o seguir compromisos recurrentes. |
| [`home-budget`](skills/home-budget/SKILL.md) | Construye y sigue un presupuesto doméstico mensual: ingresos, gastos fijos y variables, objetivos de ahorro y revisiones del gasto. Úsala cuando el usuario pida un presupuesto doméstico o familiar, seguimiento de gastos, recorte de costes, ahorrar para un objetivo, revisar extractos bancarios o de tarjetas o comprobar si una compra encaja en el presupuesto. |
| [`meal-and-grocery-plan`](skills/meal-and-grocery-plan/SKILL.md) | Planifica comidas semanales y construye una lista de la compra. Úsala cuando el usuario pregunte qué cocinar, por un menú semanal, preparación de comidas, una lista de la compra o del supermercado, recetas con ingredientes a mano, planificación de comidas según dieta o presupuesto o reducir el desperdicio de comida. |
| [`trip-planner`](skills/trip-planner/SKILL.md) | Planifica un viaje de principio a fin: itinerario, presupuesto, vuelos, hoteles, transporte y actividades. Úsala cuando el usuario pida planificar unas vacaciones, una escapada de fin de semana, una luna de miel, un viaje familiar o de negocios, comparar destinos, construir una ruta día a día, estimar costes de viaje o encontrar vuelos y alojamiento dentro de un presupuesto. |

<a id="web"></a>

### Sitios web y herramientas: 4 habilidades

| Habilidad | Descripción |
|---|---|
| [`frostig-website`](skills/frostig-website/SKILL.md) | Construye, revisa o compara el sitio web de Frostig Knowledge Transfer. Úsala para el texto, la composición, los logotipos de clientes, los testimonios y los botones de llamada a la acción del sitio de Frostig, versiones de vista previa o decidir si una versión nueva sustituye al sitio en vivo. |
| [`netlify-deploy`](skills/netlify-deploy/SKILL.md) | Despliega un sitio estático o una pequeña herramienta web en Netlify mediante un despliegue ZIP manual. Úsala para crear un sitio de Netlify con nombre, subir un ZIP de despliegue con o sin Functions, verificar la URL pública o actualizar un sitio de vista previa existente sin tocar otros sitios. |
| [`small-web-tool`](skills/small-web-tool/SKILL.md) | Construye y lanza una pequeña herramienta web de un solo propósito de principio a fin. Úsala para una página de utilidad centrada, un conversor o un descargador, verificándola con entrada real incluido el resultado descargado, alojándola y escribiendo un texto de lanzamiento con voz personal. |
| [`website-preview-qa`](skills/website-preview-qa/SKILL.md) | Audita una vista previa de un sitio web antes de presentarla para su juicio o sustitución. Úsala para un control de calidad sistemático de clics en escritorio y móvil, enlaces rotos, botones muertos, revelados al pasar el cursor o tocar, formularios, descargas e informe de defectos. |

<a id="productivity"></a>

### Productividad, correo y calendario: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`calendar-scheduling`](skills/calendar-scheduling/SKILL.md) | Programa reuniones entre personas y zonas horarias: encuentra huecos, envía invitaciones con orden del día y preparación, protege el tiempo de concentración y gestiona reprogramaciones y márgenes. Úsala cuando se pida reservar una reunión, coordinar calendarios, encontrar una hora que funcione o planificar una semana. |
| [`email-inbox-zero`](skills/email-inbox-zero/SKILL.md) | Lleva un sistema sostenible de bandeja de entrada a cero: rutina de procesamiento, carpetas y etiquetas, plantillas de respuesta, seguimiento y higiene de bajas. Úsala cuando se pida organizar el correo, despejar un atraso, configurar reglas de la bandeja, plantillas o dejar de perder seguimientos. Complementa a inbox-triage, que ordena un único lote. |
| [`meeting-follow-up`](skills/meeting-follow-up/SKILL.md) | Convierte los resultados de una reunión en seguimiento: resumen de decisiones, acciones con responsables y fechas límite, ritmo de recordatorios y seguimiento hasta el cierre. Úsala tras una reunión cuando se pida enviar un resumen, perseguir acciones o asegurarse de que las decisiones realmente ocurran. Complementa a meeting-notes, que resume la propia reunión. |

<a id="research"></a>

### Investigación y análisis: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`competitor-analysis`](skills/competitor-analysis/SKILL.md) | Úsala cuando el usuario pide un análisis de la competencia, un panorama competitivo, una comparación con rivales o comparar ofertas, precios, posicionamiento o mensajes, usando solo fuentes públicas y lícitas. |
| [`deep-research-report`](skills/deep-research-report/SKILL.md) | Úsala cuando el usuario pide un informe de investigación profunda, una investigación exhaustiva, una revisión de literatura o de mercado, una síntesis de evidencia o una respuesta bien fundamentada a una pregunta compleja, con fuentes, contrastación e incertidumbre declarada. |
| [`fact-check`](skills/fact-check/SKILL.md) | Úsala cuando el usuario pide verificar, desmentir o confirmar una afirmación, una cita, una estadística, una captura de pantalla, un mensaje reenviado o una publicación viral, y quiere un veredicto razonado desde la fuente original y su contexto. |

<a id="customer-service"></a>

### Atención al cliente: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`complaint-handling`](skills/complaint-handling/SKILL.md) | Gestiona quejas de clientes y retiene a clientes descontentos: desescalada, causa raíz, remedio justo y seguimiento. Úsala cuando el usuario se enfrente a un cliente enfadado, una queja formal, una mala reseña, una petición de reembolso o compensación, riesgo de abandono o necesite una respuesta a una queja y un plan de retención. |
| [`customer-support-reply`](skills/customer-support-reply/SKILL.md) | Redacta y envía respuestas de atención al cliente con empatía, una solución clara y una escalación adecuada. Úsala cuando el usuario pida responder a un cliente, responder a un ticket de soporte, un correo o un chat, gestionar una pregunta o un problema, escribir una respuesta del centro de ayuda o decidir cuándo escalar un caso. |
| [`support-faq-from-tickets`](skills/support-faq-from-tickets/SKILL.md) | Convierte tickets de soporte recurrentes en unas preguntas frecuentes, artículos del centro de ayuda y macros de respuesta. Úsala cuando el usuario pida analizar tickets de soporte, encontrar preguntas comunes, escribir contenido de preguntas frecuentes, crear respuestas enlatadas o macros, reducir la carga repetitiva de soporte o construir una base de conocimiento a partir de casos pasados. |

<a id="legal"></a>

### Legal y contratos: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`contract-review-assistant`](skills/contract-review-assistant/SKILL.md) | Flujo práctico de revisión de contratos: extrae partes, pago, plazos, renovación y condiciones de salida a una tabla de fechas, señala cláusulas de riesgo por gravedad, redacta puntos de negociación y un brief de entrega para un abogado. Complementa a contract-review (lectura en lenguaje sencillo); úsala cuando un contrato deba ejecutarse, negociarse, seguirse o escalarse, no solo entenderse. |
| [`nda-and-terms-drafter`](skills/nda-and-terms-drafter/SKILL.md) | Redacta un NDA (acuerdo de no divulgación o confidencialidad) o unas condiciones de uso de un sitio web o una aplicación a partir de una plantilla, rellenando partes, alcance, duración y excepciones, y marcando cada punto de decisión abierto en lugar de adivinar. Úsala cuando se necesite un acuerdo de confidencialidad o un documento de condiciones antes de compartir información o lanzar un servicio. |
| [`privacy-policy-writer`](skills/privacy-policy-writer/SKILL.md) | Escribe o actualiza una política de privacidad para un sitio web o una aplicación según los datos realmente recopilados: formularios, cuentas, analítica, cookies, anuncios, pagos y procesadores terceros, con conservación, derechos del usuario y contacto. Úsala antes de un lanzamiento, al añadir una función o un SDK que recopile datos o cuando una tienda o un regulador exija una política precisa. |

<a id="product"></a>

### Producto y ventas: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`goodraise-ui-ux`](skills/goodraise-ui-ux/SKILL.md) | Trabaja en la UI/UX y la capa de interfaz de GoodRaise para campañas de captación de fondos de organizaciones sin ánimo de lucro. Úsala para flujos del creador de campañas, tipos de campaña de embajadores, recompensas y donaciones, pantallas de analítica, informes de estado y correcciones de interfaz publicadas para revisión. |
| [`nonprofit-fundraising-campaign`](skills/nonprofit-fundraising-campaign/SKILL.md) | Úsala al planificar o ejecutar una campaña de captación de fondos de una organización sin ánimo de lucro: embajadores, recompensas y ventajas, una página de donación, personalización por donante o embajador, seguimiento de datos y analítica, pago directo a la organización con recibo y costes transparentes. Se activa con campaña de captación, organización sin ánimo de lucro, embajadores, recompensas, página de donación. |
| [`nonprofit-sales-materials`](skills/nonprofit-sales-materials/SKILL.md) | Crea materiales de ventas para un producto de captación de fondos sin ánimo de lucro, como una presentación de ventas, un documento de una página para una asociación o un vídeo promocional. Úsala al construir una presentación en torno a un mensaje central, una página de entrega o un vídeo con capturas reales de la aplicación. |

<a id="operations"></a>

### Operaciones y proyectos: 3 habilidades

| Habilidad | Descripción |
|---|---|
| [`project-plan`](skills/project-plan/SKILL.md) | Úsala al construir un plan de proyecto, una hoja de ruta, un calendario de entrega, hitos, responsables, riesgos y dependencias, o al configurar informes semanales de estado para un proyecto o una iniciativa. |
| [`risk-register`](skills/risk-register/SKILL.md) | Construye o actualiza un registro de riesgos de un proyecto o una organización: identifica riesgos, puntúa probabilidad e impacto, asigna responsables, planes de mitigación y contingencia, disparadores y fechas de revisión. Úsala cuando se pregunte por riesgos de un proyecto, evaluación de riesgos, qué podría salir mal, planes de mitigación o revisión de riesgos. |
| [`sop-writer`](skills/sop-writer/SKILL.md) | Escribe un procedimiento operativo estándar (SOP) que la gente realmente lea y siga: propósito, alcance, instrucciones paso a paso, roles, excepciones y listas de comprobación. Úsala cuando se pida documentar un proceso, escribir un procedimiento, instrucciones de trabajo, una guía de incorporación o convertir conocimiento tácito en un flujo de trabajo escrito. |

<a id="education"></a>

### Educación y formación: 2 habilidades

| Habilidad | Descripción |
|---|---|
| [`lesson-plan`](skills/lesson-plan/SKILL.md) | Diseña un plan de lección con objetivos de aprendizaje medibles, gancho de apertura, explicación, práctica guiada e independiente, comprobaciones de comprensión, diferenciación y tiempos. Úsala cuando se pida planificar una lección, una clase, una sesión de taller, un módulo de formación o enseñar un tema a un público concreto. |
| [`quiz-and-assessment-builder`](skills/quiz-and-assessment-builder/SKILL.md) | Construye cuestionarios, pruebas y evaluaciones justos con un plano, tipos de pregunta variados, clave de respuestas, rúbrica de puntuación y equilibrio de dificultad alineado con los objetivos de aprendizaje. Úsala cuando se pida escribir preguntas de examen, un cuestionario, una prueba de opción múltiple, una rúbrica de calificación o evaluar a los alumnos con equidad. |

<a id="sales"></a>

### Ventas y clientes: 1 habilidad

| Habilidad | Descripción |
|---|---|
| [`crm-pipeline-hygiene`](skills/crm-pipeline-hygiene/SKILL.md) | Mantén limpio un embudo de CRM de ventas y sigue a los clientes potenciales sin spam: etapas, siguientes pasos, acuerdos estancados, deduplicación y previsiones. Úsala cuando el usuario pida limpiar un CRM, gestionar un embudo de ventas, priorizar clientes potenciales, planificar seguimientos, revisar acuerdos abiertos o preparar una previsión de ventas. |

<a id="music"></a>

### Música: 1 habilidad

| Habilidad | Descripción |
|---|---|
| [`nfaztic-music-release`](skills/nfaztic-music-release/SKILL.md) | Úsala al lanzar una pista de música electrónica de NFaztic: portada de sencillo, EP o álbum, metadatos, subida al distribuidor, fecha de lanzamiento en streaming, preguardado y contenido de exposición de lanzamiento para redes sociales. Se activa con lanzamiento de pista, sencillo nuevo, portada, distribución en streaming, metadatos, preguardado. |

## Catálogo de agentes por temas

### Marketing y redes: 6 agentes

| Agente | Rol |
|---|---|
| [`facebook-copywriter`](agents/facebook-copywriter.md) | Escribe publicaciones de Facebook con la voz de la marca y una llamada a la acción clara. |
| [`instagram-content-creator`](agents/instagram-content-creator.md) | Crea ideas, textos, guiones de Reels y carruseles para Instagram. |
| [`linkedin-copywriter`](agents/linkedin-copywriter.md) | Escribe publicaciones profesionales de LinkedIn con una apertura afilada y sin relleno. |
| [`marketing-manager`](agents/marketing-manager.md) | Planifica el marketing: público, mensajes, canales, calendario y medición. |
| [`sales-manager`](agents/sales-manager.md) | Gestiona el embudo de ventas: clientes potenciales, seguimientos, propuestas y previsión. |
| [`social-media-manager`](agents/social-media-manager.md) | Planifica y gestiona canales sociales: calendario de contenido, respuestas y revisión del rendimiento. |

### Operaciones y proyectos: 4 agentes

| Agente | Rol |
|---|---|
| [`bookkeeping-manager`](agents/bookkeeping-manager.md) | Organiza gastos, facturas y conciliaciones y prepara el material para el contable. |
| [`customer-service-manager`](agents/customer-service-manager.md) | Gestiona consultas de clientes: clasificación, borradores de respuesta y una base de conocimiento de respuestas comunes. |
| [`office-manager`](agents/office-manager.md) | Lleva las operaciones diarias de una oficina pequeña: calendario, tareas, documentos y seguimientos. |
| [`project-manager`](agents/project-manager.md) | Responsable de proyectos para planificación, riesgos, sprints e informes |

### Calidad y control: 3 agentes

| Agente | Rol |
|---|---|
| [`code-reviewer`](agents/code-reviewer.md) | Revisa cambios de código en busca de errores, riesgos de seguridad y pruebas faltantes, y devuelve los hallazgos por gravedad, con una corrección concreta para cada uno. |
| [`elisha-the-doubter`](agents/elisha-the-doubter.md) | Desafía el pensamiento antes de tomar una decisión, expone supuestos ocultos, hace preguntas duras y agota la discusión, y después termina con una conclusión clara y útil. |
| [`quality-reviewer`](agents/quality-reviewer.md) | Comprueba el resultado de otro agente frente al brief y las fuentes, e informa de qué es correcto, qué está mal y qué no tiene respaldo. |

### Juegos y tiendas: 2 agentes

| Agente | Rol |
|---|---|
| [`game-studio-agent`](agents/game-studio-agent.md) | Construye juegos para las tiendas de principio a fin, desde la idea hasta una versión lista para revisión |
| [`play-store-publisher`](agents/play-store-publisher.md) | Responsable de la tienda de aplicaciones: fichas, declaraciones, revisión y seguimiento diario del estado |

### Charlas, cursos y consultoría: 1 agente

| Agente | Rol |
|---|---|
| [`ai-lecturer-assistant`](agents/ai-lecturer-assistant.md) | Asistente de conferenciante y consultor de IA: charlas, cursos, formación y presupuestos personalizados |

### Diseño: 1 agente

| Agente | Rol |
|---|---|
| [`brand-book-designer`](agents/brand-book-designer.md) | Construye un manual de marca en hebreo posicionado y completo, desde la estrategia hasta la entrega, con ayuda de un conjunto de habilidades específico de diseño. |

### Datos y Excel: 1 agente

| Agente | Rol |
|---|---|
| [`data-analyst`](agents/data-analyst.md) | Analista de datos para conclusiones, encuestas, Excel y paneles de control |

### Educación y formación: 1 agente

| Agente | Rol |
|---|---|
| [`educator`](agents/educator.md) | Educador e instructor para lecciones, exámenes y planes de aprendizaje |

### Contenido y redes: 1 agente

| Agente | Rol |
|---|---|
| [`hebrew-literary-editor`](agents/hebrew-literary-editor.md) | Editor literario en hebreo que combina edición, escritura y ortografía, puntuación, crítica literaria de alto nivel, maquetación y corrección, conservando la voz del escritor. |

### Recursos humanos y contratación: 1 agente

| Agente | Rol |
|---|---|
| [`hr-recruiter`](agents/hr-recruiter.md) | Reclutador/a para una pequeña empresa: descripciones de puesto, filtrado de currículos, kits de entrevista e incorporación de empleados. |

### Legal y contratos: 1 agente

| Agente | Rol |
|---|---|
| [`legal-assistant`](agents/legal-assistant.md) | Asistente legal que prepara y señala: revisión de contratos, NDA, condiciones de uso y política de privacidad. No es abogado. |

### Música: 1 agente

| Agente | Rol |
|---|---|
| [`music-release-manager`](agents/music-release-manager.md) | Responsable de lanzamientos de música electrónica: distribución, juego de ritmo y contenido promocional |

### Producto y ventas: 1 agente

| Agente | Rol |
|---|---|
| [`nonprofit-campaign-manager`](agents/nonprofit-campaign-manager.md) | Responsable de campaña de captación para una organización sin ánimo de lucro, desde la planificación hasta el seguimiento de datos y las decisiones |

### Orquestación de agentes: 1 agente

| Agente | Rol |
|---|---|
| [`orchestrator-planner`](agents/orchestrator-planner.md) | Divide una tarea grande en pasos, asigna cada paso al agente o la persona adecuada y combina los resultados en una sola respuesta. |

### Personal y hogar: 1 agente

| Agente | Rol |
|---|---|
| [`personal-assistant`](agents/personal-assistant.md) | Asistente personal para gestionar el día, la familia, los viajes y las compras |

### Medios y diseño: 1 agente

| Agente | Rol |
|---|---|
| [`promo-media-producer`](agents/promo-media-producer.md) | Productor de vídeos promocionales y contenido promocional solo a partir de recursos reales |

### Investigación y análisis: 1 agente

| Agente | Rol |
|---|---|
| [`research-and-news-assistant`](agents/research-and-news-assistant.md) | Investiga temas y sigue la actualidad: reúne fuentes, verifica afirmaciones y resume con citas. |

### Seguridad de la información: 1 agente

| Agente | Rol |
|---|---|
| [`security-analyst`](agents/security-analyst.md) | Analista de seguridad defensivo: comprobación de phishing, contraseñas y 2FA, auditoría de cuentas y seguridad de los datos en IA. |

### Emprendimiento y negocios: 1 agente

| Agente | Rol |
|---|---|
| [`startup-advisor`](agents/startup-advisor.md) | Asesor de startups: validación de ideas, modelo de negocio, presentación para inversores y experimentos de precios. |

---

## Español

**Frostig Skills**: 175 habilidades y 30 agentes en el formato abierto Agent Skills, de Noam Frostig, Frostig Knowledge Transfer.
Combina las bibliotecas de habilidades y agentes de frostig.co.il con habilidades destiladas del trabajo real en producción, abarcando todos los ámbitos del trabajo con IA: escritura, investigación, código, datos, marketing, ventas, operaciones, finanzas, legal, recursos humanos, educación, diseño y medios, productividad, seguridad, atención al cliente, emprendimiento, vida personal y juegos para tiendas.
Instalación: copia desde `skills/` al directorio de habilidades de tu agente y desde `agents/` a su directorio de agentes, o pega cualquier archivo en un agente de chat. Índice para máquinas: `adapters/index.json`.
