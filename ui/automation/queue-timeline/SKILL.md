---
name: ui-queue-timeline
description: queue timeline for Hebrew RTL interfaces — ציר תור. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on queue timeline, ציר תור, UI, ממשק.
category: ui/automation
---

# ציר תור · queue timeline

תור עבודה על ציר זמן: מה רץ, כמה זמן כל שלב לקח, ומה עוד מחכה. רוחב השלב הוא משך הזמן שלו.

## מתי להשתמש

- תור עבודה או תהליך עם שלבים בזמן אמת
- מסך ניטור של אוטומציה

## מתי לא

- כשהזמנים לא ידועים — הרוחב ישקר
- תהליך עם יותר משמונה שלבים

## החלטות עיצוב

- רוחב שלב = משך זמן, וזה מה שהופך את הציר למידע
- השלב הרץ זז, ולכן רואים שהמערכת חיה

## RTL

- מרווחים ומיקומים לוגיים: `inset-inline-start` / `margin-inline` ולא `left` / `right`.
- הסדר זורם מימין לשמאל, והמספור או השלבים מתחילים מימין.
- פיסוק ומונחים לועזיים נבדקים בתוך המשפט העברי.

## נגישות

- טקסט אמיתי ולא תמונה של טקסט, כדי שקורא מסך יקרא אותו.
- פוקוס נראה לעין בכל אלמנט שאפשר להגיע אליו במקלדת.
- Enter ורווח מפעילים, Escape סוגר (אם יש פתיחה).
- prefers-reduced-motion מבטל את התנועה ומשאיר את התוצאה הסופית.

## צ׳קליסט לפני מסירה

- [ ] הדמו עובד גם ב-390px.
- [ ] הצבעים מהפלטה בלבד (נייבי, תכלת, צהוב) ובלי אדום.
- [ ] הפונט Assistant, והדף לא נשבר כשהוא לא נטען.
- [ ] הקוד עובד בלי ספריות חיצוניות.

## הקוד

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-queue-timeline`.
