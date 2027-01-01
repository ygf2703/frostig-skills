---
name: ui-select-menu
description: select menu for Hebrew RTL interfaces — תפריט בחירה. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on select menu, תפריט בחירה, UI, ממשק.
category: ui/components
---

# תפריט בחירה · select menu

רשימה שנפתחת במקום, נסגרת ב-Escape, ומגיבה לחצים. נראית כמו שלנו, לא כמו בורר הדפדפן.

## מתי להשתמש

- בחירה מתוך רשימה של 4–15 פריטים
- סינון לפי לקוח, קטגוריה, סטטוס

## מתי לא

- עד שלוש אפשרויות — עדיף מקטעים
- רשימה ארוכה מאוד — עדיף חיפוש

## החלטות עיצוב

- הרשימה נפתחת מתחת לכפתור ולא ממורכזת
- Escape ו-Enter חייבים לעבוד

## RTL

- מרווחים ומיקומים לוגיים: `inset-inline-start` / `margin-inline` ולא `left` / `right`.
- הסדר זורם מימין לשמאל, והמספור או השלבים מתחילים מימין.
- פיסוק ומונחים לועזיים נבדקים בתוך המשפט העברי.

## נגישות

- פוקוס נראה לעין בכל אלמנט שאפשר להגיע אליו במקלדת.
- Enter ורווח מפעילים, Escape סוגר (אם יש פתיחה).
- prefers-reduced-motion מבטל את התנועה ומשאיר את התוצאה הסופית.

## צ׳קליסט לפני מסירה

- [ ] הדמו עובד גם ב-390px.
- [ ] הצבעים מהפלטה בלבד (נייבי, תכלת, צהוב) ובלי אדום.
- [ ] הפונט Assistant, והדף לא נשבר כשהוא לא נטען.
- [ ] הקוד עובד בלי ספריות חיצוניות.
- [ ] נבדק במקלדת ובמגע, לא רק בעכבר.

## הקוד

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-select-menu`.
