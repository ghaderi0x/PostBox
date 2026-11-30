<p align="center">
  <img src="assets/branding/banner.svg" alt="PostBox: کلاینت سریع و خصوصی برای API" width="100%">
</p>

<p align="center">
  <a href="https://github.com/ghaderi0x/PostBox/releases/latest"><img alt="آخرین نسخه" src="https://img.shields.io/github/v/release/ghaderi0x/PostBox?style=for-the-badge&color=FF6A3D&labelColor=1B1611"></a>
  <a href="https://github.com/ghaderi0x/PostBox/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/ghaderi0x/PostBox/ci.yml?style=for-the-badge&label=CI&labelColor=1B1611"></a>
  <a href="https://github.com/ghaderi0x/PostBox/releases"><img alt="دانلودها" src="https://img.shields.io/github/downloads/ghaderi0x/PostBox/total?style=for-the-badge&color=FF6A3D&labelColor=1B1611"></a>
  <a href="LICENSE"><img alt="لایسنس MIT" src="https://img.shields.io/badge/licence-MIT-FF6A3D?style=for-the-badge&labelColor=1B1611"></a>
</p>

<h3 align="center">درخواست بفرست. پاسخ رو بررسی کن. همه‌چیز روی دستگاه خودت بمونه.</h3>

<p align="center">
  PostBox یک کلاینت <b>رایگان و متن‌باز</b> برای تست API در <b>ویندوز، مک، لینوکس و اندروید</b> است.<br>
  بدون حساب کاربری، بدون ابر، بدون ردیابی؛ فقط یک ابزار سریع که به داده‌ی شما احترام می‌گذارد.
</p>

<p align="center">
  <a href="README.md">English</a> · <b>فارسی</b>
</p>

<p align="center">
  <a href="#-دانلود"><b>⬇ دانلود</b></a> &nbsp;·&nbsp;
  <a href="#-چرا-postbox">چرا PostBox</a> &nbsp;·&nbsp;
  <a href="#-امکانات">امکانات</a> &nbsp;·&nbsp;
  <a href="#-پرسش‌های-متداول">پرسش‌های متداول</a> &nbsp;·&nbsp;
  <a href="DEVELOPERS.md">مخصوص برنامه‌نویس‌ها (English) ←</a>
</p>

<p align="center">
  <img src="docs/media/demo.gif" alt="PostBox در عمل" width="880">
</p>

<p align="center">
  <img src="docs/screenshots/hero-desktop-dark.png" alt="PostBox روی دسکتاپ با تم تیره" width="880">
</p>

---

<div dir="rtl">

## 🧡 چرا PostBox؟

<table dir="rtl">
<tr>
<td width="33%" valign="top">

### 🔒 خصوصی به‌صورت پیش‌فرض
کالکشن‌ها، تاریخچه، کوکی‌ها و محیط‌ها در یک دیتابیس **روی دستگاه خودتان** می‌مانند. رمزها و توکن‌ها در Keystore سیستم ذخیره می‌شوند، روی صفحه پنهان‌اند و مگر خودتان بخواهید در خروجی‌ها نمی‌آیند.

</td>
<td width="33%" valign="top">

### ⚡ سریع، حتی با پاسخ‌های حجیم
برنامه‌ی بومی است، نه یک صفحه‌ی وب داخل پنجره. پاسخ‌های بزرگ JSON و HTML با نمایشگر مجازی نشان داده می‌شوند؛ یک پاسخ ۱۰ مگابایتی به‌جای هنگ کردن، روان اسکرول می‌شود.

</td>
<td width="33%" valign="top">

### 🌍 یک برنامه برای همه‌ی صفحه‌ها
همان برنامه روی دسکتاپ و موبایل، با چیدمان مخصوص هرکدام. رابط کاملاً **فارسی و انگلیسی** با چیدمان واقعی راست‌به‌چپ و ارقام فارسی.

</td>
</tr>
</table>

---

## 📸 نگاهی به داخل برنامه

<table dir="rtl">
<tr>
<td width="50%"><img src="docs/screenshots/response-inspector.png" alt="بررسی پاسخ با JSON tree و نمودار زمان‌بندی"><br><sub><b>بررسی پاسخ</b>: زیبا، خام، تفاوت، JSON tree و نمودار زمان‌بندی</sub></td>
<td width="50%"><img src="docs/screenshots/desktop-light-fa.png" alt="رابط فارسی راست‌به‌چپ با تم روشن"><br><sub><b>فارسی و RTL</b>: چیدمان واقعی راست‌به‌چپ، نه یک آینه‌ی ساده</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/runner.png" alt="اجرای دسته‌ای کالکشن با نمودار نتایج"><br><sub><b>اجرای کالکشن (Runner)</b>: تکرار، اجرای موازی، فایل داده‌ی CSV/JSON</sub></td>
<td width="50%"><img src="docs/screenshots/insights.png" alt="صفحه‌ی Insights با نمودار تأخیر و نتایج"><br><sub><b>Insights</b>: تأخیر، نتایج و کندترین endpointها از روی تاریخچه</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/command-palette.png" alt="پالت فرمان"><br><sub><b>پالت فرمان</b> (<kbd>Ctrl</kbd>+<kbd>K</kbd>): پرش سریع به هر جا</sub></td>
<td width="50%"><img src="docs/screenshots/themes.png" alt="شش تم"><br><sub><b>شش تم</b> از جمله کنتراست بالا، و رنگ تأکید دلخواه</sub></td>
</tr>
</table>

</div>

<p align="center">
  <img src="docs/screenshots/phone-request.png" alt="درخواست در اندروید" width="22%">
  &nbsp;
  <img src="docs/screenshots/phone-response.png" alt="پاسخ در اندروید" width="22%">
  &nbsp;
  <img src="docs/screenshots/phone-menu.png" alt="منو در اندروید" width="22%">
  &nbsp;
  <img src="docs/screenshots/html-preview.png" alt="پیش‌نمایش پاسخ HTML" width="22%">
</p>
<p align="center"><sub>برای موبایل هم ساخته شده: API را از روی مبل تست کنید یا یک دستور cURL را مستقیم به PostBox بفرستید.</sub></p>

---

<div dir="rtl">

## ✨ امکانات

<table dir="rtl">
<tr>
<td width="50%" valign="top">

**ارسال هر نوع درخواست**
- همه‌ی متدهای HTTP، پارامتر و هدر با کلید روشن/خاموش
- بدنه‌ی JSON، متن، فرم، multipart، فایل باینری و GraphQL
- Server-Sent Events و WebSocket
- HTTP/2، کوکی‌جار، کنترل ریدایرکت، timeout و پروکسی
- CA سفارشی و گواهی کلاینت (mTLS)

**احراز هویت**
- Basic، Bearer و API Key
- OAuth 2.0 با Authorization Code + PKCE و refresh
- ارث‌بری هدر و احراز هویت از پوشه یا کالکشن

**سازمان‌دهی**
- کالکشن، پوشه، علاقه‌مندی، قالب و جست‌وجو
- چند ورک‌اسپیس، هرکدام با دیتابیس جدا
- تب‌های قابل جابه‌جایی که بعد از ری‌استارت برمی‌گردند

</td>
<td width="50%" valign="top">

**درک بهتر پاسخ‌ها**
- نمای زیبا، خام و تفاوت (diff)، JSON tree با کپی JSONPath
- وضعیت، زمان، حجم، هدرها، کوکی‌ها و نمودار زمان‌بندی
- پاسخ HTML به شکل یک صفحه‌ی امن شبیه مرورگر
- ذخیره در فایل و کپی به‌صورت cURL

**تست و خودکارسازی**
- Assertion روی وضعیت، هدر، بدنه، JSONPath و مدت‌زمان
- متغیر در همه‌ی سطح‌ها: سراسری، کالکشن، پوشه، درخواست و محیط
- زنجیره‌ی درخواست‌ها، اجرای کامل کالکشن و تکرار با داده‌ی CSV/JSON
- یک زبان اسکریپت کوچک و ایزوله برای قبل/بعد از درخواست
- گزارش Markdown و JSON

**وارد و صادر کردن**
- ایمپورت cURL، Postman، OpenAPI (JSON) و فایل PostBox
- خروجی cURL، Postman و PostBox

</td>
</tr>
</table>

شش تم · رنگ تأکید دلخواه · چگالی فشرده یا راحت · تغییر اندازه‌ی متن · کاهش حرکت · میان‌بر کیبورد قابل تغییر.

---

## 📦 دانلود

آخرین نسخه را از **[GitHub Releases](https://github.com/ghaderi0x/PostBox/releases/latest)** بگیرید. هر نسخه یک فایل `SHA256SUMS.txt` دارد تا صحت فایل را بررسی کنید.

| پلتفرم | فایل | توضیح |
|---|---|---|
| 🪟 **ویندوز** ۱۰ / ۱۱ | `PostBox-<version>-windows-setup.exe` | نصاب. هنوز امضا نشده؛ اگر SmartScreen هشدار داد *More info ← Run anyway* را بزنید. |
| 🍎 **مک** | `PostBox-<version>-macos.dmg` | به *Applications* بکشید. هنوز notarize نشده؛ بار اول راست‌کلیک ← *Open*. |
| 🐧 **لینوکس** (Debian / Ubuntu) | `postbox_<version>_amd64.deb` | `sudo apt install ./postbox_<version>_amd64.deb` |
| 🐧 **لینوکس** (همه) | `PostBox-<version>-x86_64.AppImage` | `chmod +x PostBox-*.AppImage && ./PostBox-*.AppImage` |
| 🤖 **اندروید** | `PostBox-<version>.apk` | در **مایکت** و **کافه‌بازار** هم موجود است. |

> **لینوکس:** برای ذخیره‌ی ماندگار رمزها یک سرویس keyring (GNOME Keyring یا KWallet) نصب کنید. بدون آن رمزها فقط در حافظه می‌مانند و برنامه به شما اطلاع می‌دهد.

### به‌روزرسانی
PostBox هنگام شروع، آخرین نسخه را از GitHub می‌پرسد و یادداشت‌های نسخه را با دکمه‌های **به‌روزرسانی**، **بعداً** و **رد کردن این نسخه** نشان می‌دهد. فایل دانلودشده با SHA-256 همان نسخه چک می‌شود و در صورت مغایرت رد می‌شود. می‌توانید این بررسی را در **تنظیمات ← درباره** خاموش کنید؛ تنها اتصالی است که PostBox بدون درخواست شما برقرار می‌کند.

---

## 🚀 اولین درخواست در ۳۰ ثانیه

1. PostBox را باز کنید و در تور کوتاه، تم و زبان را انتخاب کنید (اگر خواستید کالکشن نمونه را هم اضافه کنید).
2. یک آدرس بنویسید و <kbd>Ctrl</kbd>+<kbd>Enter</kbd> را بزنید.
3. با <kbd>Ctrl</kbd>+<kbd>S</kbd> آن را در یک کالکشن ذخیره کنید. تمام.

از Postman می‌آیید؟ **Import** را باز کنید، فایل کالکشن را بیندازید، پیش‌نمایش را ببینید و وارد کنید.

---

## ⌨️ میان‌برها (دسکتاپ)

| کار | میان‌بر | کار | میان‌بر |
|---|---|---|---|
| ارسال درخواست | <kbd>Ctrl</kbd>+<kbd>Enter</kbd> | تب جدید | <kbd>Ctrl</kbd>+<kbd>T</kbd> |
| ذخیره | <kbd>Ctrl</kbd>+<kbd>S</kbd> | بستن تب | <kbd>Ctrl</kbd>+<kbd>W</kbd> |
| پالت فرمان | <kbd>Ctrl</kbd>+<kbd>K</kbd> | تب بعدی / قبلی | <kbd>Ctrl</kbd>+<kbd>PgDn</kbd> / <kbd>PgUp</kbd> |

همه‌ی آن‌ها در **تنظیمات ← کیبورد** قابل تغییرند.

---

## ❓ پرسش‌های متداول

<details>
<summary><b>آیا PostBox داده‌های من را جایی می‌فرستد؟</b></summary>

خیر. حساب کاربری، سرور همگام‌سازی یا آنالیتیکس وجود ندارد. PostBox فقط با سرورهایی که در درخواست‌ها می‌نویسید، سرویس‌های OAuth که تنظیم می‌کنید و (اختیاری) GitHub برای بررسی به‌روزرسانی ارتباط می‌گیرد. [سیاست حریم خصوصی](docs/PRIVACY_POLICY.md) را ببینید.
</details>

<details>
<summary><b>ایمپورت کالکشن از دیگران امن است؟</b></summary>

بله، این موضوع در طراحی لحاظ شده. ایمپورت اول پیش‌نمایش داده می‌شود، اسکریپت‌های داخل فایل‌ها **هرگز** وارد یا اجرا نمی‌شوند و مسیر فایل‌های محلی داخل فایل‌ها **حذف** می‌شود تا یک کالکشن نتواند فایل‌های دیسک شما را آپلود کند.
</details>

<details>
<summary><b>داده‌هایم کجا ذخیره می‌شود؟</b></summary>

در پروفایل کاربری شما، در یک فایل SQLite برای هر ورک‌اسپیس. رمزها در Keystore سیستم‌عامل‌اند. خود فایل دیتابیس رمزگذاری نشده؛ روی سیستم‌های اشتراکی از رمزگذاری دیسک استفاده کنید. **تنظیمات ← داده و حریم خصوصی ← پاک کردن داده‌های محلی** همه‌چیز را پاک می‌کند.
</details>

<details>
<summary><b>چه چیزهایی پشتیبانی نمی‌شود؟</b></summary>

HTTP/3، gRPC، پیش‌نمایش صوت/تصویر و اعتبارسنجی JSON-schema. OAuth 2.0 فقط Authorization Code با PKCE را پوشش می‌دهد. HTTP/2 به‌صورت اختیاری فعال می‌شود.
</details>

<details>
<summary><b>اسکریپت‌های Postman را می‌توانم استفاده کنم؟</b></summary>

مستقیم نه. PostBox به‌جای جاسازی JavaScript، یک [زبان اسکریپت](docs/SCRIPTING.md) کوچک و ایزوله‌ی خودش را دارد؛ پس اسکریپت‌ها باید بازنویسی شوند. بقیه‌ی محتوای کالکشن Postman وارد می‌شود.
</details>

---

## 🤝 مشارکت و پشتیبانی

باگ یا ایده‌ای دارید؟ [یک issue باز کنید](https://github.com/ghaderi0x/PostBox/issues). می‌خواهید ببینید چطور ساخته شده یا pull request بفرستید؟ از **[راهنمای توسعه‌دهنده](DEVELOPERS.md)** (انگلیسی) و [CONTRIBUTING.md](CONTRIBUTING.md) شروع کنید. مشکلات امنیتی: [SECURITY.md](SECURITY.md).

اگر PostBox وقتتان را کم می‌کند، یک ⭐ روی ریپو به دیده شدن آن کمک می‌کند.

</div>

<p align="center">
  <sub>MIT © Uniqueone · ساخته‌ی <a href="https://github.com/ghaderi0x"><b>A.M Ghaderi</b></a> · <a href="docs/THIRD_PARTY_NOTICES.md">اعلان‌های نرم‌افزارهای ثالث</a></sub>
</p>
