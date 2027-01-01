---
name: ui-segmented
description: segmented control for Hebrew RTL interfaces — מתג מקטעים. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on segmented control, מתג מקטעים, UI, ממשק.
category: ui/components
---

# מתג מקטעים · segmented control

בחירה בין שתיים־שלוש אפשרויות, עם מחוון שמחליק למקום החדש. לא רדיו, לא כפתורים נפרדים.

## מתי להשתמש

- שתיים עד ארבע אפשרויות סינון או תצוגה
- בתוך כותרת של טבלה או גרף

## מתי לא

- יותר מארבע אפשרויות — זה כבר תפריט
- כשהבחירה משנה משהו בלתי הפיך

## החלטות עיצוב

- המחוון נע, ולכן העין עוקבת
- אפשרות אחת חייבת להיות מסומנת תמיד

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-segmented`.
