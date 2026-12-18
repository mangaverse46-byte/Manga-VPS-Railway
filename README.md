# Manga VPS on Railway

حاوية Linux لتشغيل بوتات Telegram ومهام Python على Railway، مع خادم SSH يعمل بكلمة مرور.

## المميزات

- Debian Linux مع Bash وأوامر النظام المعتادة.
- SSH باسم المستخدم `root` وكلمة مرور تحفظها في Railway Variables.
- Python 3 وبيئة افتراضية.
- Git وCurl وWget وNano وVim وTmux وHtop وSudo.
- FFmpeg وZip وUnzip وJQ.
- مجلد دائم للبيانات: `/data`.
- مجلد للعمل: `/app`.

## النشر على Railway

1. اربط هذا المستودع بخدمة Railway واختر البناء باستخدام Dockerfile.
2. أضف Volume واربطه بالمسار `/data`.
3. من تبويب Variables أضف المتغير التالي:

| Variable | القيمة |
|---|---|
| `SSH_PASSWORD` | كلمة مرور قوية بطول 12 حرفاً على الأقل |
| `SSH_PORT` | `22` (اختياري؛ هذا هو الافتراضي) |

لا تحتاج إلى إضافة `SSH_USER`؛ اسم المستخدم هو `root`.
لا تضع كلمة المرور في ملفات GitHub أو README أو رسائل عامة.

## تفعيل اتصال SSH الخارجي

بعد نجاح النشر:

1. افتح إعدادات الخدمة في Railway.
2. من Networking أنشئ **TCP Proxy** واجعل المنفذ الداخلي (Target Port) هو `22`.
3. استخدم عنوان المضيف والمنفذ الخارجيين اللذين يعرضهما Railway في Termius.

إعداد Termius:

- Host: عنوان TCP Proxy من Railway، وليس نطاق `.up.railway.app` العادي.
- Port: المنفذ الخارجي الذي خصصه Railway.
- Username: `root`.
- Password: قيمة `SSH_PASSWORD` التي أضفتها في Railway.
- Authentication: Password.

يمكنك أيضاً استخدام الطرفية المدمجة عبر Railway CLI:

```bash
railway link
railway ssh
```

## تثبيت مكتبات Python

داخل الحاوية:

```bash
bash /app/install.sh
source /opt/venv/bin/activate
```

## تشغيل بوت

ارفع ملفات البوت إلى المستودع أو انسخها إلى `/app/bots`. خزّن قواعد البيانات والجلسات والملفات المهمة داخل `/data` حتى تبقى بعد إعادة النشر.

## تنبيهات أمنية

- تسجيل دخول SSH إلى root مفعّل بكلمة مرور؛ استخدم كلمة مرور طويلة وفريدة ولا تشاركها.
- لا تضع `BOT_TOKEN` أو كلمات المرور داخل GitHub؛ استخدم Variables في Railway.
- هذه حاوية Linux وليست خادماً افتراضياً كاملاً مع systemd.
