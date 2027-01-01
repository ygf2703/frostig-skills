---
name: ui-focus
description: focus states for Hebrew RTL interfaces — מצב פוקוס. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on focus states, מצב פוקוס, UI, ממשק.
category: ui/foundations
---

# מצב פוקוס · focus states

מי שמנווט במקלדת צריך לראות בדיוק איפה הוא נמצא. טבעת התכלת הזאת היא לא קישוט, היא ניווט.

## מתי להשתמש

- בכל אלמנט שאפשר להגיע אליו במקלדת
- כשבונים טופס או תפריט

## מתי לא

- אל תסירו outline בלי תחליף
- אל תפעילו את הטבעת בלחיצת עכבר — רק במקלדת

## החלטות עיצוב

- focus-visible ולא focus, כדי שהעכבר לא יראה טבעת
- טבעת כפולה: קו בהיר והילה רחבה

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-focus`.
