# Packs — наборы по профессиям

8 готовых наборов: каждый собирает из репозитория скиллы, агентов, промпты и workflow, которые больше всего стоят для одной профессии, — чтобы начать работать, не перекапывая 175 скиллов.

## Каталог

| Набор | Для кого | Установка |
|---|---|---|
| [lecturer.md](lecturer.md) — лектор | Лекторы, ведущие воркшопов и консультанты, которые преподают | `./install.sh --pack lecturer` |
| [entrepreneur.md](entrepreneur.md) — предприниматель | Основатели и создатели продуктов | `./install.sh --pack entrepreneur` |
| [developer.md](developer.md) — разработчик | Разработчики ПО и приложений | `./install.sh --pack developer` |
| [marketer.md](marketer.md) — маркетолог | Менеджеры по маркетингу и контенту | `./install.sh --pack marketer` |
| [manager.md](manager.md) — менеджер | Руководители команд и проектов | `./install.sh --pack manager` |
| [teacher.md](teacher.md) — учитель | Учителя и инструкторы | `./install.sh --pack teacher` |
| [freelancer.md](freelancer.md) — фрилансер | Фрилансеры и бизнес одного человека | `./install.sh --pack freelancer` |
| [nonprofit.md](nonprofit.md) — НКО | Руководители некоммерческих организаций и фандрайзинговых кампаний | `./install.sh --pack nonprofit` |

## Что в каждом наборе

- 10–15 рекомендуемых скиллов с прямой ссылкой на файл `SKILL.md`
- 3–4 рекомендуемых агента
- 5 промптов из библиотеки [`../prompts/`](../prompts/README.md)
- Один рекомендуемый workflow для старта из [`../workflows/`](../workflows/README.md)
- Одна команда установки

Наборы можно смешивать — фрилансер, который также лектор, установит `freelancer` и `lecturer` вместе.
