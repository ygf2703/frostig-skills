# דאטה ומחקר

10 פרומפטים לניתוח נתונים ומחקר מושכל. חזרה לקטלוג: [README.md](README.md)

> כלל זהב: תוצאות מחקר של AI חייבות אימות מול מקור. הפרומפטים כאן מבקשים מקורות וסימון אי־ודאות — תמיד לפתוח ולבדוק.

---

## 1. ניתוח נתונים מטבלה
**מתי להשתמש:** יש CSV/אקסל וצריך תובנות, לא רק מספרים.

```
אתה אנליסט דאטה. נתח את הנתונים הבאים: [הדבק טבלה / תאר עמודות וגודל]
שאלת העסק: [מה רוצים לדעת, למשל: למה המכירות ירדו ברבעון?]
פלט: 1) מה הנתונים מראים — 5 ממצאים מרכזיים עם מספרים.
2) דפוסים/חריגים ששווה לבדוק. 3) מה הנתונים לא יכולים לענות עליו.
4) 3 פעולות מומלצות על סמך הממצאים. 5) שאלות המשך ונתונים חסרים.
הבחן בין מתאם לסיבתיות, וציין גודל מדגם כשמסיקים מסקנה.
```

**English version:** Data analyst: analyze [table/columns description]. Business question: [question]. Five key findings with numbers, patterns/outliers, what the data can't answer, 3 recommended actions, follow-up questions. Distinguish correlation from causation; note sample size.

---

## 2. סיכום מחקר / מאמר אקדמי
**מתי להשתמש:** מאמר ארוך, צריך להבין אם רלוונטי ואמין.

```
סכם את המחקר/המאמר הבא: [הדבק טקסט או תקציר]
פלט: 1) שאלת המחקר במשפט. 2) שיטה: מי נבדק, כמה, איך. 3) ממצאים עיקריים עם מספרים.
4) מגבלות שהחוקרים ציינו + מגבלות שהם לא ציינו. 5) מה זה אומר בפועל עבור [ההקשר שלי].
6) רמת אמון בממצאים (גבוהה/בינונית/נמוכה) ולמה.
אל תוסיף ממצאים שלא מופיעים במקור.
```

**English version:** Summarize this study/article: [text]. Research question, method (who/how many/how), key findings with numbers, stated + unstated limitations, practical meaning for [my context], confidence level and why. Add nothing not in the source.

---

## 3. השוואת אפשרויות להחלטה
**מתי להשתמש:** בחירה בין מוצרים, ספקים, כלים או מסלולים.

```
השווה בין האפשרויות הבאות: [אפשרות א, ב, ג] לצורך [מטרה/שימוש].
קריטריונים חשובים לי: [מחיר, אמינות, תמיכה בעברית...] עם משקל: [מה הכי חשוב].
תקציב/אילוצים: [פרטים].
פלט: טבלת השוואה לפי הקריטריונים, יתרונות וחסרונות לכל אפשרות,
המלצה אחת ברורה עם נימוק, ו"אם [תנאי] — אז דווקא [אפשרות אחרת]".
ציין אילו נתונים צריך לאמת מול מקור עדכני (מחירים, זמינות).
```

**English version:** Compare [options A/B/C] for [purpose]. Criteria: [price/reliability/Hebrew support...], most important: [priority], budget/constraints: [details]. Comparison table, pros/cons, one clear recommendation, conditional alternative, and what to verify against current sources.

---

## 4. בניית סקר / שאלון
**מתי להשתמש:** משוב לקוחות, מחקר שוק, שביעות רצון.

```
בנה שאלון בנושא [נושא] עבור [קהל], מטרה: [מה רוצים ללמוד/להחליט].
אורך רצוי: [8-12] שאלות, זמן מענה עד [3] דקות.
כלול: שאלת פתיחה קלה, שאלות סגורות עם סולם עקבי, שאלת NPS אם מתאים,
ושאלה פתוחה אחת בסוף. הימנע משאלות מכוונות, כפולות או טעונות.
לכל שאלה ציין: מה נלמד מהתשובה ואיך ננתח אותה.
הוסף נוסח פתיחה קצר שמסביר למה כדאי לענות ומה נעשה עם התשובות.
```

**English version:** Build a survey on [topic] for [audience], goal [decision to inform], [8-12] questions, ≤[3] minutes. Easy opener, consistent scales, NPS if apt, one open question. No leading/double questions. For each: what we learn + how we'll analyze. Include intro text.

---

## 5. מחקר שוק ומתחרים
**מתי להשתמש:** כניסה לתחום או בדיקת מיצוב.

```
בצע מחקר שוק ראשוני ל[מוצר/שירות] בשוק [ישראל/גלובלי], קהל [קהל].
פלט: 1) גודל ומגמת שוק (עם ציון שמדובר בהערכה). 2) 5 מתחרים מרכזיים:
מה מציעים, למי, מיצוב מחיר, חוזקה וחולשה. 3) פערים/הזדמנויות שאף אחד לא מכסה טוב.
4) חסמי כניסה. 5) 3 שאלות שחייב לאמת בשטח לפני החלטה.
סמן בבירור מה ידע כללי, מה הערכה, ומה דורש בדיקה במקור עדכני. אל תמציא מספרים מדויקים.
```

**English version:** Initial market research for [offer], market [Israel/global], audience [audience]. Market size/trend (marked as estimate), 5 competitors (offer/audience/price position/strength/weakness), gaps, entry barriers, 3 things to validate in the field. Label facts vs estimates; invent no precise numbers.

---

## 6. שאלות מחקר טובות
**מתי להשתמש:** תחילת פרויקט מחקר/תוכן, לפני שאוספים נתונים.

```
אני חוקר את הנושא: [נושא], לצורך [החלטה/מאמר/מוצר]. מה שכבר ידוע לי: [רקע קצר].
נסח: 1) שאלת מחקר מרכזית אחת, חדה וניתנת למענה. 2) 5 שאלות משנה.
3) לכל שאלה: איזה מקור/נתון יענה עליה ואיך אדע שהתשובה מספקת.
4) השערות ראשוניות לבדיקה. 5) מה לא כדאי לחקור עכשיו (מחוץ לתחום).
הימנע משאלות רחבות מדי ("מה עתיד ה־AI?") — חדד עד לרמה מעשית.
```

**English version:** I'm researching [topic] for [decision/article/product]. Known so far: [background]. One sharp central question, 5 sub-questions, source/data for each + sufficiency criteria, initial hypotheses, and what's out of scope. Keep it practical, not "future of AI" broad.

---

## 7. בחירת גרף וויזואליזציה
**מתי להשתמש:** מציגים נתונים ורוצים שיבינו במבט.

```
יש לי נתונים: [תאר: מה נמדד, כמה קטגוריות/תקופות, דוגמה לערכים].
קהל: [מנהלים/לקוחות/ציבור]. המסר שאני רוצה שיעבור: [מסר במשפט].
המלץ: 1) סוג הגרף המתאים ולמה (ומה לא לבחור ולמה). 2) כותרת גרף שמספרת את המסקנה.
3) מה להדגיש בצבע/תווית ומה להשמיט. 4) טעויות נפוצות להימנע מהן עם נתונים כאלה.
אם מתאים, תן גם קוד [Python/matplotlib או Excel] ליצירת הגרף.
```

**English version:** I have data: [what's measured, categories/periods, sample values]. Audience: [executives/clients/public]. Message: [one sentence]. Recommend chart type (and what to avoid), conclusion-style title, what to highlight/omit, common pitfalls, and optionally [Python/Excel] code.

---

## 8. ניקוי והכנת דאטה
**מתי להשתמש:** טבלה מלוכלכת לפני ניתוח.

```
יש לי טבלת נתונים: [תאר עמודות, שורות לדוגמה, בעיות ידועות: כפילויות/חסרים/פורמטים].
מטרת הניתוח: [למה הנתונים ישמשו].
בנה תוכנית ניקוי שלב־אחר־שלב: בדיקות איכות (כפילויות, ערכים חסרים, חריגים, פורמטי תאריך/טלפון),
כללי החלטה לכל בעיה (למחוק/להשלים/לסמן) ונימוק, ותיעוד שינויים.
תן נוסחאות [Excel] או קוד [Python/pandas] לכל שלב. הזהר מהחלטות שעלולות להטות תוצאות.
```

**English version:** Messy dataset: [columns, sample rows, known issues]. Analysis goal: [purpose]. Step-by-step cleaning plan: quality checks (duplicates/missing/outliers/formats), decision rules with rationale, change log, [Excel] formulas or [pandas] code per step, bias warnings.

---

## 9. תחזית ותרחישים
**מתי להשתמש:** תכנון קדימה עם אי־ודאות.

```
בנה תחזית ל[מדד: מכירות/משתמשים/הכנסות] ל[תקופה] על סמך: [נתוני עבר, מגמות, אירועים צפויים].
הנחות ידועות: [הנחות]. פלט ב־3 תרחישים: שמרני, סביר, אופטימי —
לכל אחד: הנחות מרכזיות, מספר צפוי, וסימנים מוקדמים שיראו לאיזה תרחיש הולכים.
ציין מה התחזית רגישה אליו ביותר, ומה לעשות כבר עכשיו בכל תרחיש.
אל תציג מספר יחיד כוודאי — טווח והנחות חשובים מהמספר.
```

**English version:** Forecast [metric] for [period] from: [history/trends/expected events]. Known assumptions: [list]. Three scenarios — conservative/base/optimistic — each with assumptions, expected number, early signals. Sensitivity analysis and actions per scenario. Ranges over false precision.

---

## 10. ביקורת מקורות וטענות
**מתי להשתמש:** לפני שמצטטים נתון או מאמינים לכותרת.

```
בדוק את הטענה הבאה: "[טענה]" (מקור: [היכן ראיתי אותה]).
פלט: 1) מה בדיוק נטען, בלי הגזמות הכותרת. 2) מי המקור המקורי ומה האינטרס שלו.
3) איזו ראיה תומכת/מחלישה (מחקר, נתונים, מומחים) — ומה חסר.
4) טעויות נפוצות בטענות כאלה (מדגם קטן, מתאם≠סיבה, בחירת תקופה).
5) פסק: אמין / חלקית / לא מבוסס, וניסוח זהיר שאפשר לצטט בבטחה.
אם אינך יכול לאמת — אמור זאת במפורש ואל תמציא מקורות.
```

**English version:** Fact-check this claim: "[claim]" (seen at: [source]). Restate precisely, identify original source + interests, supporting/weakening evidence and gaps, common fallacies, verdict (reliable/partial/unfounded) + a safe quotable phrasing. If unverifiable, say so; invent no sources.
