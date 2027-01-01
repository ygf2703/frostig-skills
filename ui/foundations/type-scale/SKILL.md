---
name: ui-type-scale
description: type scale for Hebrew RTL interfaces — סולם טיפוגרפי. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on type scale, סולם טיפוגרפי, UI, ממשק.
category: ui/foundations
---

# סולם טיפוגרפי · type scale

Assistant בכל הגדלים, עם ניגוד אמיתי בין הכותרת לגוף. סולם של שישה גדלים, לא שנים-עשר.

## מתי להשתמש

- כשבונים מסך חדש ומתלבטים בגודל כותרת
- כשמסך 'נראה שטוח' — לרוב חסר ניגוד טיפוגרפי

## מתי לא

- אל תוסיפו גודל שביעי באמצע — בחרו מהסולם
- אל תשתמשו ב-letter-spacing חיובי בטקסט עברי גדול

## החלטות עיצוב

- גוף 17px ולא 14 — עברית דחוסה נקראת רע בקטן
- בגדלים מעל 28px מקטינים tracking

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-type-scale`.
