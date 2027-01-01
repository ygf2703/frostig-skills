---
name: ui-icons
description: stroke icons for Hebrew RTL interfaces — אייקונים בקו. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on stroke icons, אייקונים בקו, UI, ממשק.
category: ui/foundations
---

# אייקונים בקו · stroke icons

אייקונים בקו 1.5px, גדול 20px, בצבע הטקסט. בלי אימוג'י, בלי אייקון צבעוני שמתחרה בכותרת.

## מתי להשתמש

- בכל כפתור, תפריט או שורת סטטוס שצריך אייקון
- כשבונים ספר אייקונים פנימי

## מתי לא

- אל תשתמשו באימוג'י בתור אייקון
- אל תערבבו קו מלא וקו דק באותו מסך

## החלטות עיצוב

- stroke-width 1.5 נשאר קריא גם ב-20px
- currentColor מאפשר לאייקון לרשת צבע מהטקסט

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-icons`.
