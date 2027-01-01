---
name: ui-gradient-fill
description: gradient text fill for Hebrew RTL interfaces — מילוי גרדיאנט בטקסט. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on gradient text fill, מילוי גרדיאנט בטקסט, UI, ממשק.
category: ui/effects
---

# מילוי גרדיאנט בטקסט · gradient text fill

טקסט שממלא את עצמו בגרדיאנט שנע לאט. בלי תמונות, בלי מסכות — רק רקע שנגזר לתוך האותיות.

## מתי להשתמש

- כותרת מותג או שם מוצר
- מספר גדול במסך שיווקי

## מתי לא

- טקסט גוף — ניגוד משתנה לאורך השורה
- בממשק עבודה יומיומי

## החלטות עיצוב

- שני צבעי מותג בלבד בגרדיאנט
- התנועה איטית, אחרת זה מרצד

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-gradient-fill`.
