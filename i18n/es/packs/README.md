# Packs — paquetes por profesión

8 paquetes listos: cada uno reúne del repositorio las skills, los agentes, los prompts y el workflow que más valen para una profesión, para empezar a trabajar sin bucear entre 175 skills.

## El catálogo

| Paquete | Para quién | Instalación |
|---|---|---|
| [lecturer.md](lecturer.md) — conferenciante | Conferenciantes, facilitadores de talleres y consultores que enseñan | `./install.sh --pack lecturer` |
| [entrepreneur.md](entrepreneur.md) — emprendedor | Fundadores y creadores de productos | `./install.sh --pack entrepreneur` |
| [developer.md](developer.md) — desarrollador | Desarrolladores de software y aplicaciones | `./install.sh --pack developer` |
| [marketer.md](marketer.md) — profesional de marketing | Responsables de marketing y contenidos | `./install.sh --pack marketer` |
| [manager.md](manager.md) — gerente | Responsables de equipos y proyectos | `./install.sh --pack manager` |
| [teacher.md](teacher.md) — docente | Profesores e instructores | `./install.sh --pack teacher` |
| [freelancer.md](freelancer.md) — autónomo | Freelancers y negocios de una sola persona | `./install.sh --pack freelancer` |
| [nonprofit.md](nonprofit.md) — ONG | Directores de organizaciones sin fines de lucro y campañas de recaudación | `./install.sh --pack nonprofit` |

## Qué hay en cada paquete

- 10–15 skills recomendadas con enlace directo al archivo `SKILL.md`
- 3–4 agentes recomendados
- 5 prompts de la biblioteca [`../prompts/`](../prompts/README.md)
- Un workflow recomendado para empezar, de [`../workflows/`](../workflows/README.md)
- Un único comando de instalación

Se pueden mezclar paquetes: un autónomo que también da conferencias instalará `freelancer` y `lecturer` juntos.
