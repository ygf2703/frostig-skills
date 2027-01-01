---
name: ui-spotlight
description: cursor spotlight for Hebrew RTL interfaces — פנס עוקב. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on cursor spotlight, פנס עוקב, UI, ממשק.
category: ui/effects
---

# פנס עוקב · cursor spotlight

כרטיס חשוך שנפתח תחת הפנס של העכבר. האור חושף את הרקע והפרטים, ושאר הכרטיס נשאר שקט.

## מתי להשתמש

- כרטיס אחד שמרכז תשומת לב
- דף נחיתה עם אזור כהה

## מתי לא

- רשימה שלמה של כרטיסים
- במובייל — אין מצביע

## החלטות עיצוב

- מסכה ולא צל, אחרת האור נראה כמו הילה
- ברירת המחדל חייבת להיראות טוב גם בלי עכבר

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-spotlight`.
