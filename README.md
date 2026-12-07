<div align="center">

<img src="docs/health_icon.png" width="80"> <img src="docs/police_icon.png" width="80"> <img src="docs/doj_icon.png" width="80">

# PixelGovApps

**تطبيقات الحكومة لـ lb-phone — الصحة · الشرطة · العدل**

QBCore · lb-phone · oxmysql · Pixel RP

</div>

---

## 🏥 Health
<img src="docs/health.png">

- حالتي الصحية على شكل جسم (الإصابات، النزيف، الدرع)
- طلب إسعاف SOS مع موقع وبلب للمسعفين
- التأمين، الفواتير، تكلفة العلاج، الأسرّة الفاضية
- المواعيد، الهوية الطبية، المستشفيات، السجل
- لوحة المسعفين: البلاغات، المواعيد، الطاقم، ملف المريض، النقاط والدوام

## 🚓 Police
<img src="docs/police.png">

- بلاغ 911 (مع خيار مجهول الهوية) واتصال مباشر
- ملفي الأمني: الخدمات، السجل الجنائي، السجن، الرخص، مركباتي
- MDT: البلاغات، البحث عن مواطن، السجلات، إيقاف الخدمات، BOLO للوحات، الوحدات

## ⚖️ DOJ
<img src="docs/doj.png">

- المحامين المتواجدين واتصال مباشر
- رفع قضية مع أدلة، متابعة القضايا والملاحظات
- مكتب المحاماة: قبول/رفض/إغلاق القضايا، الزملاء، الدوام

---

## التركيب
```cfg
ensure qb-core
ensure oxmysql
ensure lb-phone
ensure PixelGovApps
```
الجداول تنسوى تلقائياً أول تشغيل.

## الملفات
| الملف | وش فيه |
|---|---|
| `config/main.lua` | اللغة الافتراضية، الجداول، مفاتيح الميتاداتا |
| `config/health.lua` | الصحة + `Features` |
| `config/police.lua` | الشرطة + `Features` |
| `config/doj.lua` | العدل + `Features` |
| `config/integrations.lua` | الربط مع PixelHealth / PixelPolice / PixelDoj والديسباتش |
| `config/client_integrations.lua` | الحالة الصحية والإشعارات |

أي ميزة تبي تقفلها:
```lua
Config.Police.Features.Bolo = false
```
