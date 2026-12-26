# Код и разработка

10 промптов для разработчиков. Объяснения по-русски, код как обычно по-английски. Назад к каталогу: [README.md](README.md)

---

## 1. Создание фичи с нуля
**Когда использовать:** новая фича, и хочется чистого кода с самого начала.

```
Ты старший разработчик на [язык/фреймворк]. Построй следующую фичу: [описание фичи].
Контекст: [существующая архитектура, используемые библиотеки, версии]. Вход: [что входит], выход: [что выходит].
Требования: обработка ошибок, валидация входа, никаких новых зависимостей без обоснования.
Результат: 1) Краткий план перед кодом. 2) Полный код с комментариями только там, где непонятно.
3) Пример использования. 4) Краевые случаи, которые нужно проверить. Если критичной информации не хватает — спроси, прежде чем гадать.
```

**English version:** Senior [language/framework] developer: build [feature]. Context: [architecture/libraries/versions], input [in], output [out]. Error handling + input validation, no unjustified dependencies. Plan first, then full code, usage example, edge cases. Ask if critical info is missing.

---

## 2. Отладка ошибки
**Когда использовать:** непонятная ошибка или повторяющийся баг.

```
Помоги мне отладить. Язык/среда: [например, Node 20 / Python 3.12].
Полная ошибка: [вставь сообщение об ошибке + stack trace]
Релевантный код: [вставь код]
Что я ожидал, что произойдёт: [ожидание]. Что происходит на деле: [результат]. Что уже пробовал: [попытки].
Результат: 1) Простое объяснение, что говорит ошибка. 2) Наиболее вероятная причина и почему.
3) Минимальное исправление с кодом. 4) Как убедиться, что исправление работает. 5) Как предотвратить повторение.
Не переписывай весь код — только проблемную часть.
```

**English version:** Help me debug. Stack: [e.g. Node 20]. Error: [full message + trace]. Code: [code]. Expected [X], actual [Y], already tried [attempts]. Explain the error simply, most likely cause, minimal fix, how to verify, how to prevent recurrence.

---

## 3. Ревью кода (Code Review)
**Когда использовать:** перед слиянием или чужой код.

```
Проведи ревью следующего кода на [язык]: [вставь код / diff]
Контекст: [что код должен делать, где работает].
Проверь: корректность, краевые случаи, безопасность, производительность, читаемость, дублирование.
Результат по серьёзности: 🔴 обязательно исправить / 🟡 стоит улучшить / 🟢 замечание.
Для каждой находки: строка, проблема и предложение исправления в коде. В конце: общая оценка в одном предложении и сильные стороны кода.
Не изобретай проблемы, чтобы заполнить список, — если код хороший, скажи об этом.
```

**English version:** Code review this [language] code: [code/diff]. Context: [purpose, where it runs]. Check correctness, edge cases, security, performance, readability. Findings by severity with line, problem, fix snippet. End with overall verdict and strengths; don't invent issues.

---

## 4. Рефакторинг, ничего не ломая
**Когда использовать:** код работает, но уродливый/трудный в сопровождении.

```
Проведи рефакторинг следующего кода на [язык], не меняя внешнего поведения: [вставь код]
Цели: [читаемость / разбиение на функции / удаление дублирования / типы].
Ограничения: те же публичные имена функций, никаких новых библиотек.
Результат: 1) Полный новый код. 2) Таблица изменений: что изменено и почему. 3) Риски: что может сломаться и какие тесты запускать.
Если часть кода непонятна — пометь её вместо того, чтобы гадать.
```

**English version:** Refactor this [language] code without changing external behavior: [code]. Goals: [readability/decomposition/dedup/types]. Keep public names, no new libraries. Output full new code, change table, risks + tests to run. Flag unclear parts instead of guessing.

---

## 5. Написание тестов
**Когда использовать:** функция/модуль без покрытия.

```
Напиши тесты на [тестовый фреймворк, например Vitest/pytest] для следующего кода: [вставь код]
Покрой: счастливый путь, краевые случаи (пусто, ноль, границы), неверный вход и исключения.
Структура: Arrange-Act-Assert, имена тестов описывают поведение («возвращает ошибку, когда...»).
Не проверяй внутренние детали реализации, только поведение. Моки только для внешних границ (сеть/БД/время).
Результат: полный файл тестов + список случаев, которые ты выбрал не покрывать, и почему.
```

**English version:** Write [Vitest/pytest] tests for: [code]. Cover happy path, edge cases (empty/zero/boundaries), invalid input, exceptions. AAA structure, behavior-describing names, test behavior not internals, mock only external boundaries. Full test file + what you skipped and why.

---

## 6. Документация и README
**Когда использовать:** проект/библиотека, которые другие должны понять.

```
Напиши документацию для [проект/библиотека/функция] на основе кода/описания: [вставь]
Аудитория: [разработчики-пользователи / внутренняя команда / новички].
Структура README: что это и зачем (2 строки), установка, минимальный рабочий пример использования,
основной API в таблице (функция | параметры | возвращает), настройки/переменные окружения (без значений секретов!),
частые вопросы (3), лицензия, если известна. Примеры кода должны быть синтаксически корректны.
```

**English version:** Write docs for [project/library/function] from: [code/description]. Audience: [users/team/beginners]. README: what & why, install, minimal working example, API table, config/env vars (no secret values), 3 FAQs, license. Code samples must be syntactically valid.

---

## 7. SQL-запрос и производительность
**Когда использовать:** новый запрос или медленный запрос.

```
Помоги мне с SQL в [PostgreSQL/MySQL/SQLite]. Схема: [релевантные таблицы и столбцы].
Мне нужно: [что запрос должен возвращать, простыми словами].
[Если есть медленный запрос: вставь его + примерный размер таблиц + EXPLAIN, если есть]
Результат: 1) Запрос с кратким объяснением каждой части. 2) Рекомендуемые индексы и почему.
3) Ловушки: NULL, дубли из JOIN, N+1. 4) Альтернативная версия, если есть более эффективный способ.
```

**English version:** SQL help for [PostgreSQL/MySQL/SQLite]. Schema: [tables/columns]. I need: [desired result in plain words]. [Optional: slow query + table sizes + EXPLAIN]. Query with explanation, recommended indexes, pitfalls (NULLs, JOIN duplicates, N+1), faster alternative if any.

---

## 8. Проектирование API
**Когда использовать:** перед созданием нового API или расширением существующего.

```
Спроектируй REST API для [система/сервис]. Основные ресурсы: [например, пользователи, заказы, товары].
Нужные операции: [список]. Аутентификация: [JWT/API key/нет]. Кто потребители: [приложение/третья сторона].
Результат в таблице: Method | Path | описание | тело запроса | ответ | коды ошибок.
Включи: пагинацию, фильтрацию и сортировку в списках, версионирование (versioning), лимиты частоты,
и полный пример запроса/ответа для одного центрального endpoint. Обоснуй неочевидные решения.
```

**English version:** Design a REST API for [system]. Resources: [users/orders/products], operations: [list], auth: [JWT/API key/none], consumers: [app/third-party]. Table: Method | Path | description | request | response | errors. Pagination, filtering, versioning, rate limits, one full example. Justify non-obvious choices.

---

## 9. Проверка безопасности кода
**Когда использовать:** перед выходом в прод, особенно пользовательский ввод и формы.

```
Проведи проверку безопасности следующего кода на [язык/фреймворк]: [вставь код]
Контекст: [что код делает, кто пользователи, какая чувствительная информация проходит].
Ищи особенно: инъекции (SQL/XSS), отсутствующие аутентификацию и разрешения, секреты в коде,
валидацию входа, раскрытие информации в ошибках, опасные зависимости.
Результат по серьёзности, для каждой находки: где, каков сценарий атаки в одном предложении и исправление в коде.
В конце: краткий чек-лист перед продом. Без запугивания — только настоящие риски.
```

**English version:** Security-review this [language/framework] code: [code]. Context: [purpose, users, sensitive data]. Look for injection (SQL/XSS), missing auth, secrets in code, input validation, error leakage, risky dependencies. Findings by severity with attack scenario + fix, plus a pre-production checklist.

---

## 10. Объяснение кода простым языком
**Когда использовать:** чужой код, легаси или изучение новой темы.

```
Объясни следующий код простым русским языком, как будто я разработчик [начинающий/среднего уровня]: [вставь код]
Структура: 1) В одном предложении — что код делает. 2) Проход по частям: что каждый блок делает и зачем.
3) Ключевые понятия, которые стоит знать (с примером из жизни для каждого).
4) Что произойдёт, если мы изменим [параметр/условие], — прогноз до запуска.
5) Слабые места или удивительные вещи в коде. Без жаргона без объяснения.
```

**English version:** Explain this code in simple Hebrew for a [beginner/intermediate] developer: [code]. One-sentence summary, block-by-block walkthrough, key concepts with real-life analogies, predict what happens if [parameter] changes, weak/surprising spots. No unexplained jargon.
