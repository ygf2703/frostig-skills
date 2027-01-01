---
name: ui-grain
description: film grain for Hebrew RTL interfaces — גריין. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on film grain, גריין, UI, ממשק.
category: ui/effects
---

# גריין · film grain

שכבת רעש דקה מעל המשטח שמוציאה ממנו את ה'פלסטיק' של מסך דיגיטלי. SVG אחד, בלי תמונה.

## מתי להשתמש

- משטחים גדולים בצבע אחיד
- כותרת קמפיין או באנר

## מתי לא

- על טקסט קטן — הרעש מטשטש
- בטבלאות ובמסכי עבודה צפופים

## החלטות עיצוב

- 4–6% שקיפות, לא יותר
- רעש SVG ולא תמונת PNG — קל וחד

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-grain`.
