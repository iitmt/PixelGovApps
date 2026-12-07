<p align="center">
<img src="docs/health_icon.png" width="76"> <img src="docs/police_icon.png" width="76"> <img src="docs/doj_icon.png" width="76">
</p>
 
# PixelGovApps
 
Health, Police and DOJ apps for lb-phone, all in one resource.
 
Works on QBCore, Qbox and ESX.
 
## Health
<img src="docs/health.png">
 
## Police
<img src="docs/police.png">
 
## DOJ
<img src="docs/doj.png">
 
## Requirements
 
- QBCore, Qbox (qbx_core) or ESX. It picks up your framework automatically, or you can set it yourself in `Config.Framework`
- ox_inventory or qb-inventory (also detected automatically)
- oxmysql
- lb-phone
 
## Installation
 
Drop `PixelGovApps` into your resources folder. The database tables get created on first start, and the fonts and icons are already included.
 
Add this to your server.cfg, after lb-phone and your framework:
 
```
ensure PixelGovApps
```
 
Then run `refresh` and `ensure PixelGovApps` in the console.
 
## Config
 
| File | What's in it |
|---|---|
| `config/main.lua` | Framework, language, table names, metadata keys, ESX duty mode |
| `config/health.lua` | Jobs, hospitals, insurance, appointments, SOS, features |
| `config/police.lua` | Jobs, report types, records, licenses, stations, features |
| `config/doj.lua` | Jobs, case categories, locations, features |
| `config/integrations.lua` | Server side hooks: insurance, billing, beds, dispatch, plates, duty, case items |
| `config/client_integrations.lua` | Client side hooks: health status, notifications |
 
### Features
 
Each app has its own `Features` table. Set anything to `false` and it's removed from the app and blocked on the server too.
 
```lua
Config.Police.Features.Bolo = false
Config.Health.Features.Insurance = false
```
 
### Integrations
 
Every function in `config/integrations.lua` can be edited. Out of the box the apps use their own built-in systems (medical records, BOLOs, cases), so you don't need any other resource for them to work.
 
If you already have a dispatch or billing script, just change what's inside the function:
 
```lua
Integrations.Health.Dispatch = function(src, data)
    exports['ps-dispatch']:CustomAlert({ ... })
end
```
 
### Language
 
The apps follow the phone's language (Arabic or English). Text lives in `locales/client.lua` and inside `html/*/app.js`.
 
## Notes
 
- On ESX, keep `Config.ESX.DutyMode = 'prefix'` if your off-duty jobs are named like `offpolice`. If you don't use that, set it to `'always'`.
- All callbacks are rate limited, and every action checks job, duty, grade and whether the feature is enabled on the server before it goes through.
 
