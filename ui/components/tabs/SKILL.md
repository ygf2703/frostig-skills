---
name: ui-tabs
description: tabs with underline for Hebrew RTL interfaces — לשוניות עם קו. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on tabs with underline, לשוניות עם קו, UI, ממשק.
category: ui/components
---

# לשוניות עם קו · tabs with underline

שלוש לשוניות וקו שמחליק מתחת לזאת שנבחרה. התוכן מתחלף בלי לדחוף את העמוד.

## מתי להשתמש

- תוכן באותו עמוד שמתחלק ל-2–5 נושאים
- מסך פרטים: סקירה, קבצים, היסטוריה

## מתי לא

- כשהתוכן צריך להיקרא ברצף
- יותר מחמש לשוניות

## החלטות עיצוב

- הקו מחליק, ולכן העין רואה את המעבר
- הפאנל לא מזיז את שאר העמוד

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-tabs`.
