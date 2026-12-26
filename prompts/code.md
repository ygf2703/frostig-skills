# קוד ופיתוח

10 פרומפטים למפתחים. הסברים בעברית, קוד כרגיל באנגלית. חזרה לקטלוג: [README.md](README.md)

---

## 1. בניית פיצ'ר מאפס
**מתי להשתמש:** פיצ'ר חדש ורוצים קוד נקי מההתחלה.

```
אתה מפתח בכיר ב[שפה/פריימוורק]. בנה את הפיצ'ר הבא: [תיאור הפיצ'ר].
הקשר: [ארכיטקטורה קיימת, ספריות בשימוש, גרסאות]. קלט: [מה נכנס], פלט: [מה יוצא].
דרישות: טיפול בשגיאות, ולידציה של קלט, בלי תלויות חדשות בלי להצדיק.
פלט: 1) תוכנית קצרה לפני הקוד. 2) הקוד המלא עם הערות רק היכן שלא ברור.
3) דוגמת שימוש. 4) מקרי קצה שצריך לבדוק. אם חסר מידע קריטי — שאל לפני שתנחש.
```

**English version:** Senior [language/framework] developer: build [feature]. Context: [architecture/libraries/versions], input [in], output [out]. Error handling + input validation, no unjustified dependencies. Plan first, then full code, usage example, edge cases. Ask if critical info is missing.

---

## 2. דיבוג שגיאה
**מתי להשתמש:** שגיאה שלא מבינים או באג חוזר.

```
עזור לי לדבג. שפה/סביבה: [למשל Node 20 / Python 3.12].
השגיאה המלאה: [הדבק הודעת שגיאה + stack trace]
הקוד הרלוונטי: [הדבק קוד]
מה ציפיתי שיקרה: [ציפייה]. מה קורה בפועל: [תוצאה]. מה כבר ניסיתי: [ניסיונות].
פלט: 1) הסבר פשוט מה השגיאה אומרת. 2) הסיבה הסבירה ביותר ולמה.
3) תיקון מינימלי עם קוד. 4) איך לוודא שהתיקון עובד. 5) איך למנוע הישנות.
אל תשכתב את כל הקוד — רק את החלק הבעייתי.
```

**English version:** Help me debug. Stack: [e.g. Node 20]. Error: [full message + trace]. Code: [code]. Expected [X], actual [Y], already tried [attempts]. Explain the error simply, most likely cause, minimal fix, how to verify, how to prevent recurrence.

---

## 3. סקירת קוד (Code Review)
**מתי להשתמש:** לפני מיזוג, או קוד של מישהו אחר.

```
בצע סקירת קוד לקוד הבא ב[שפה]: [הדבק קוד / diff]
הקשר: [מה הקוד אמור לעשות, היכן רץ].
בדוק: נכונות, מקרי קצה, אבטחה, ביצועים, קריאות, כפילויות.
פלט לפי חומרה: 🔴 חייב תיקון / 🟡 כדאי לשפר / 🟢 הערה.
לכל ממצא: שורה, בעיה, והצעת תיקון בקוד. בסוף: ציון כללי במשפט ומה החוזקות של הקוד.
אל תמציא בעיות כדי למלא רשימה — אם הקוד טוב, אמור זאת.
```

**English version:** Code review this [language] code: [code/diff]. Context: [purpose, where it runs]. Check correctness, edge cases, security, performance, readability. Findings by severity with line, problem, fix snippet. End with overall verdict and strengths; don't invent issues.

---

## 4. רפקטור בלי לשבור כלום
**מתי להשתמש:** קוד עובד אבל מכוער/קשה לתחזוקה.

```
בצע רפקטור לקוד הבא ב[שפה] בלי לשנות התנהגות חיצונית: [הדבק קוד]
מטרות: [קריאות / פירוק לפונקציות / הסרת כפילות / טיפוסים].
אילוצים: אותם שמות פונקציות ציבוריות, בלי ספריות חדשות.
פלט: 1) הקוד החדש המלא. 2) טבלת שינויים: מה שונה ולמה. 3) סיכונים: מה עלול להישבר ואילו טסטים להריץ.
אם חלק בקוד לא ברור — סמן אותו במקום לנחש.
```

**English version:** Refactor this [language] code without changing external behavior: [code]. Goals: [readability/decomposition/dedup/types]. Keep public names, no new libraries. Output full new code, change table, risks + tests to run. Flag unclear parts instead of guessing.

---

## 5. כתיבת טסטים
**מתי להשתמש:** פונקציה/מודול בלי כיסוי.

```
כתוב טסטים ב[פריימוורק טסטים, למשל Vitest/pytest] עבור הקוד הבא: [הדבק קוד]
כסה: מסלול תקין, מקרי קצה (ריק, אפס, גבולות), קלט שגוי וחריגות.
מבנה: Arrange-Act-Assert, שמות טסטים שמתארים התנהגות ("מחזיר שגיאה כש...").
אל תבדוק פרטי מימוש פנימיים, רק התנהגות. מוקים רק לגבולות חיצוניים (רשת/DB/זמן).
פלט: קובץ הטסטים המלא + רשימת מקרים שבחרת לא לכסות ולמה.
```

**English version:** Write [Vitest/pytest] tests for: [code]. Cover happy path, edge cases (empty/zero/boundaries), invalid input, exceptions. AAA structure, behavior-describing names, test behavior not internals, mock only external boundaries. Full test file + what you skipped and why.

---

## 6. תיעוד ו־README
**מתי להשתמש:** פרויקט/ספרייה שאחרים צריכים להבין.

```
כתוב תיעוד ל[פרויקט/ספרייה/פונקציה] על סמך הקוד/התיאור: [הדבק]
קהל: [מפתחים שמשתמשים / צוות פנימי / מתחילים].
מבנה README: מה זה ולמה (2 שורות), התקנה, דוגמת שימוש מינימלית שעובדת,
API עיקרי בטבלה (פונקציה | פרמטרים | מחזיר), הגדרות/משתני סביבה (בלי ערכי סודות!),
שאלות נפוצות (3), רישיון אם ידוע. דוגמאות קוד חייבות להיות תקינות תחבירית.
```

**English version:** Write docs for [project/library/function] from: [code/description]. Audience: [users/team/beginners]. README: what & why, install, minimal working example, API table, config/env vars (no secret values), 3 FAQs, license. Code samples must be syntactically valid.

---

## 7. שאילתת SQL וביצועים
**מתי להשתמש:** שאילתה חדשה או שאילתה איטית.

```
עזור לי עם SQL ב[PostgreSQL/MySQL/SQLite]. סכמה: [טבלאות ועמודות רלוונטיות].
אני צריך: [מה השאילתה צריכה להחזיר, במילים פשוטות].
[אם קיימת שאילתה איטית: הדבק אותה + גודל טבלאות משוער + EXPLAIN אם יש]
פלט: 1) השאילתה עם הסבר קצר לכל חלק. 2) אינדקסים מומלצים ולמה.
3) מלכודות: NULL, כפילויות מ־JOIN, N+1. 4) גרסה חלופית אם יש דרך יעילה יותר.
```

**English version:** SQL help for [PostgreSQL/MySQL/SQLite]. Schema: [tables/columns]. I need: [desired result in plain words]. [Optional: slow query + table sizes + EXPLAIN]. Query with explanation, recommended indexes, pitfalls (NULLs, JOIN duplicates, N+1), faster alternative if any.

---

## 8. תכנון API
**מתי להשתמש:** לפני בניית API חדש או הרחבת קיים.

```
תכנן REST API עבור [מערכת/שירות]. משאבים עיקריים: [למשל משתמשים, הזמנות, מוצרים].
פעולות נדרשות: [רשימה]. אימות: [JWT/API key/ללא]. מי הצרכנים: [אפליקציה/צד שלישי].
פלט בטבלה: Method | Path | תיאור | גוף בקשה | תשובה | קודי שגיאה.
כלול: עימוד, סינון ומיון ברשימות, גרסאות (versioning), מגבלות קצב,
ודוגמת בקשה/תשובה מלאה ל־endpoint אחד מרכזי. נמק החלטות לא מובנות מאליהן.
```

**English version:** Design a REST API for [system]. Resources: [users/orders/products], operations: [list], auth: [JWT/API key/none], consumers: [app/third-party]. Table: Method | Path | description | request | response | errors. Pagination, filtering, versioning, rate limits, one full example. Justify non-obvious choices.

---

## 9. בדיקת אבטחה לקוד
**מתי להשתמש:** לפני עלייה לאוויר, במיוחד קלט משתמש וטפסים.

```
בצע בדיקת אבטחה לקוד הבא ב[שפה/פריימוורק]: [הדבק קוד]
הקשר: [מה הקוד עושה, מי המשתמשים, איזה מידע רגיש עובר].
חפש במיוחד: הזרקות (SQL/XSS), אימות והרשאות חסרים, סודות בקוד,
ולידציית קלט, חשיפת מידע בשגיאות, תלויות מסוכנות.
פלט לפי חומרה, לכל ממצא: היכן, מה התרחיש ההתקפי במשפט, ותיקון בקוד.
בסוף: צ'ק־ליסט קצר לפני פרודקשן. בלי הפחדות — רק סיכונים אמיתיים.
```

**English version:** Security-review this [language/framework] code: [code]. Context: [purpose, users, sensitive data]. Look for injection (SQL/XSS), missing auth, secrets in code, input validation, error leakage, risky dependencies. Findings by severity with attack scenario + fix, plus a pre-production checklist.

---

## 10. הסבר קוד בשפה פשוטה
**מתי להשתמש:** קוד זר, לגאסי, או ללמוד נושא חדש.

```
הסבר את הקוד הבא בעברית פשוטה, כאילו אני מפתח [מתחיל/בינוני]: [הדבק קוד]
מבנה: 1) במשפט אחד — מה הקוד עושה. 2) מעבר חלק־חלק: מה כל בלוק עושה ולמה.
3) מושגים מרכזיים שכדאי להכיר (עם דוגמה מהחיים לכל אחד).
4) מה יקרה אם נשנה [פרמטר/תנאי] — חיזוי לפני הרצה.
5) נקודות תורפה או דברים מפתיעים בקוד. בלי ז'רגון בלי הסבר.
```

**English version:** Explain this code in simple Hebrew for a [beginner/intermediate] developer: [code]. One-sentence summary, block-by-block walkthrough, key concepts with real-life analogies, predict what happens if [parameter] changes, weak/surprising spots. No unexplained jargon.
