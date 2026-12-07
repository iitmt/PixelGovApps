<div align="center">

<img src="docs/health_icon.png" width="76"> <img src="docs/police_icon.png" width="76"> <img src="docs/doj_icon.png" width="76">

# PixelGovApps

تطبيقات الصحة + الشرطة + العدل لـ **lb-phone** في ريسورس واحد

QBCore · Qbox · ESX

</div>

## 🏥 Health
<img src="docs/health.png">

## 🚓 Police
<img src="docs/police.png">

## ⚖️ DOJ
<img src="docs/doj.png">

## التوافق
- QBCore / Qbox (qbx_core) / ESX — تلقائي أو حدده من `Config.Framework`
- ox_inventory / qb-inventory — تلقائي
- يحتاج: `oxmysql` و `lb-phone`

## التركيب
1. حط `PixelGovApps` في الريسورسز. الجداول تنسوى تلقائياً، والخطوط والأيقونات داخل الريسورس.
2. في server.cfg **بعد** lb-phone والفريمورك:
   ```
   ensure PixelGovApps
   ```
3. احذف `pixel-healthapp` و `pixel-policeapp` و `pixel-dojapp` (هذا يغني عنهم).
4. `refresh` ثم `ensure PixelGovApps`.

## الكونفق
| الملف | المحتوى |
|---|---|
| `config/main.lua` | الفريمورك، اللغة، الجداول، مفاتيح الميتاداتا، وضع الدوام في ESX |
| `config/health.lua` | الصحة: الوظائف، المستشفيات، التأمين، المواعيد، SOS، و `Features` |
| `config/police.lua` | الشرطة: الوظائف، أنواع البلاغات، السجلات، الرخص، المراكز، و `Features` |
| `config/doj.lua` | العدل: الوظائف، تصنيفات القضايا، الأماكن، و `Features` |
| `config/integrations.lua` | دوال الربط (سيرفر): التأمين، الفواتير، الأسرّة، الديسباتش، اللوحات، الدوام، آيتم القضية |
| `config/client_integrations.lua` | ربط الكلاينت: الحالة الصحية، الإشعارات |

### الميزات
كل تطبيق فيه جدول `Features`. أي ميزة تخليها `false` تختفي من الواجهة وتنقفل من السيرفر.
```lua
Config.Police.Features.Bolo = false
Config.Health.Features.Insurance = false
```

### الربط (Integrations)
كل دالة في `config/integrations.lua` قابلة للتعديل:
- إذا `PixelHealth` / `PixelPolice` / `PixelDoj` شغالة يستخدم الإكسبورتات حقتها.
- إذا مو شغالة يستخدم نظام داخلي (سجل، BOLO، قضايا) بدون أي ريسورس ثاني.

لو عندك سكربت ثاني (ديسباتش أو فواتير) عدّل جسم الدالة بس:
```lua
Integrations.Health.Dispatch = function(src, data)
    exports['ps-dispatch']:CustomAlert({ ... })
end
```

### اللغة
تتبع لغة الجوال (ar/en) تلقائياً. النصوص في `locales/client.lua` وداخل `html/*/app.js`.

## ملاحظات
- ESX: `Config.ESX.DutyMode = 'prefix'` لو تستخدم وظائف مثل `offpolice`، غيرها `'always'`.
- كل الكول باكات فيها rate limit، وكل أكشن يتحقق من الوظيفة والدوام والرتبة والميزة في السيرفر.

---

## English
Health, Police and DOJ apps for lb-phone in one resource. Auto-detects QBCore/Qbox/ESX and ox/qb inventory. Toggle any feature in each app's `Features` table (enforced server-side). Point integrations (dispatch, billing, insurance, plates, duty, case items) at your own scripts in `config/integrations.lua`; defaults use PixelHealth/PixelPolice/PixelDoj exports when running, otherwise built-in fallbacks. UI language follows the phone. Install: `ensure PixelGovApps` after lb-phone, remove the old pixel-*app resources.
