# Manga VPS on Railway

حاوية Linux دائمة لتشغيل بوتات Telegram ومهام Python على Railway.

## المميزات

- Debian Linux مع Bash وأوامر النظام المعتادة.
- Python 3 وبيئة افتراضية.
- Git وCurl وWget وNano وVim وTmux وHtop.
- FFmpeg وZip وUnzip وJQ.
- مجلد دائم للبيانات: `/data`.
- مجلد للعمل: `/app`.

## النشر على Railway

1. افتح Railway وأنشئ مشروعاً جديداً.
2. اختر **Deploy from GitHub Repo** ثم هذا المستودع.
3. اجعل خدمة Railway تستخدم Dockerfile الموجود في جذر المستودع.
4. أضف Volume واربطه بالمسار `/data`.
5. انتظر اكتمال البناء والتشغيل.

## فتح الطرفية

من جهازك ثبّت Railway CLI وسجّل الدخول، ثم نفّذ داخل مجلد المشروع:

```bash
railway link
railway ssh
```

لا تحتاج إلى تشغيل خادم SSH أو فتح المنفذ 22؛ استخدم اتصال الطرفية المدمج في Railway عبر `railway ssh`.

## تثبيت مكتبات Python

داخل الحاوية:

```bash
bash /app/install.sh
source /opt/venv/bin/activate
```

## تشغيل بوت

ارفع ملفات البوت إلى المستودع أو انسخها إلى `/app/bots`، ثم شغّلها داخل الحاوية. خزّن قواعد البيانات والجلسات والملفات المهمة داخل `/data` حتى تبقى بعد إعادة النشر.

## ملاحظات

- هذه حاوية Linux وليست خادماً افتراضياً كاملاً مع systemd.
- لا تضع BOT_TOKEN أو كلمات المرور داخل GitHub؛ استخدم Variables في Railway.
- الحاوية تبقى عاملة بواسطة عملية انتظار بسيطة، وتفتح جلسة تفاعلية عند استخدام Railway CLI.
