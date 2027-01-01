---
name: ui-input-field
description: input field for Hebrew RTL interfaces — שדה קלט. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on input field, שדה קלט, UI, ממשק.
category: ui/components
---

# שדה קלט · input field

תווית שעולה למעלה, מסגרת שמגיבה, ומצב שגיאה בצהוב ולא באדום. השדה מספר מה קרה בלי צעקה.

## מתי להשתמש

- בכל טופס — שם, מייל, כמות
- כשצריך להראות מצב תקין ומצב שגוי

## מתי לא

- אל תשתמשו ב-placeholder במקום תווית
- אל תסמנו שגיאה באדום

## החלטות עיצוב

- התווית עולה למעלה ולא נעלמת
- ההודעה יושבת מתחת לשדה, לא בתוכו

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-input-field`.
