# Manga VPS on Railway

حاوية Linux لتشغيل بوتات Telegram ومهام Python على Railway، مع خادم SSH اختياري يعمل بكلمة مرور.

## المميزات

- Debian Linux مع Bash وأوامر النظام المعتادة.
- SSH عبر مستخدم وكلمة مرور تحددهما في Railway Variables.
- Python 3 وبيئة افتراضية.
- Git وCurl وWget وNano وVim وTmux وHtop وSudo.
- FFmpeg وZip وUnzip وJQ.
- مجلد دائم للبيانات: `/data`.
- مجلد للعمل: `/app`.

## النشر على Railway

1. اربط هذا المستودع بخدمة Railway واختر البناء باستخدام Dockerfile.
2. أضف Volume واربطه بالمسار `/data`.
3. أضف المتغيرات التالية من تبويب Variables في Railway:

| Variable | القيمة |
|---|---|
| `SSH_USER` | اسم مستخدم Linux، مثل `manga` |
| `SSH_PASSWORD` | كلمة مرور قوية بطول 12 حرفاً على الأقل |
| `SSH_PORT` | `2222` (اختياري؛ هذا هو الافتراضي) |

لا تضع كلمة المرور في ملفات GitHub أو في README أو في رسائل عامة.

## تفعيل اتصال SSH الخارجي

بعد نجاح النشر:

1. افتح إعدادات الخدمة في Railway.
2. من Networking أنشئ **TCP Proxy** للمنفذ الداخلي `2222`.
3. Railway سيعرض لك عنوان المضيف والمنفذ الخارجيين.
4. اتصل من جهازك باستخدام العنوان والمنفذ اللذين يعرضهما Railway:

```bash
ssh -p PORT SSH_USER@HOST
```

استبدل `PORT` و`HOST` بالقيم التي يعرضها Railway، واستبدل `SSH_USER` باسم المستخدم الذي اخترته.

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

- تسجيل دخول SSH بكلمة المرور مفعّل للمستخدم المحدد فقط، وتسجيل دخول root معطّل.
- المستخدم عضو في مجموعة sudo لإدارة الحاوية.
- استخدم كلمة مرور طويلة وفريدة، ولا تشاركها.
- لا تضع `BOT_TOKEN` أو كلمات المرور داخل GitHub؛ استخدم Variables في Railway.
- هذه حاوية Linux وليست خادماً افتراضياً كاملاً مع systemd.
