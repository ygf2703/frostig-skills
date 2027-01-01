---
name: ui-motion-tokens
description: motion tokens for Hebrew RTL interfaces — טוקני תנועה. Use when building or reviewing a screen that needs this element and must not look like a generic AI-generated interface. Triggers on motion tokens, טוקני תנועה, UI, ממשק.
category: ui/foundations
---

# טוקני תנועה · motion tokens

ארבעה משכי זמן ושתי עקומות. כשלכל אנימציה יש טוקן, התנועה במסך מרגישה כמו שפה אחת.

## מתי להשתמש

- כשמוסיפים אנימציה חדשה למסך
- כשמשהו 'מרגיש איטי' או 'קופץ'

## מתי לא

- אל תמציאו משך זמן חדש לכל רכיב
- אל תעברו 600ms — מעבר ארוך מרגיש תקוע

## החלטות עיצוב

- cubic-bezier(.22,1,.36,1) היא ברירת המחדל שלנו
- micro לשעתוק לחיצה, page למעבר מסך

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

`snippet.html` באותה תיקייה — HTML, CSS ו-JS מלאים, בלי תלויות. הדמו החי: `../../index.html#i-motion-tokens`.
