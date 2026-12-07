Gov = {}

local Pending = {}
local ReqId = 0
local Blips = {}

Gov.Locale = Config.DefaultLocale

function Gov.ServerCall(name, data, cb)
    ReqId = ReqId + 1
    local id = ReqId
    Pending[id] = cb
    TriggerServerEvent('PixelGovApps:server:cb', name, id, data or {})
    SetTimeout(15000, function()
        if Pending[id] then
            Pending[id] = nil
            cb({ ok = false, key = 'server_error' })
        end
    end)
end

RegisterNetEvent('PixelGovApps:client:cb', function(id, res)
    local cb = Pending[id]
    if cb then
        Pending[id] = nil
        cb(res or { ok = false, key = 'server_error' })
    end
end)

function Gov.NormalizeLocale(locale)
    locale = tostring(locale or ''):lower()
    if locale:sub(1, 2) == 'ar' then return 'ar' end
    if locale:sub(1, 2) == 'en' then return 'en' end
    return Config.DefaultLocale
end

function Gov.Label(label)
    if type(label) == 'table' then return label[Gov.Locale] or label.en or label.ar or '' end
    return tostring(label or '')
end

function Gov.LabelById(list, id)
    for _, t in ipairs(list or {}) do
        if t.id == id then return Gov.Label(t.label) end
    end
    return tostring(id or '')
end

function Gov.T(app, key, args)
    local set = Locales[app] or {}
    local dict = set[Gov.Locale] or set.en or {}
    local str = dict[key] or (set.en and set.en[key]) or key
    if args then
        str = str:gsub('%%{(%w+)}', function(k)
            local v = args[k]
            return v ~= nil and tostring(v) or ''
        end)
    end
    return str
end

function Gov.PhoneReady()
    return GetResourceState('lb-phone') == 'started'
end

function Gov.SendApp(app, action, data)
    if not Gov.PhoneReady() or not Config[app].Enabled then return end
    exports['lb-phone']:SendCustomAppMessage(Config[app].Identifier, { action = action, data = data })
end

function Gov.Notify(app, title, content)
    if Gov.PhoneReady() and Config[app].Enabled then
        exports['lb-phone']:SendNotification({ app = Config[app].Identifier, title = title, content = content })
    else
        ClientIntegrations.Notify(title, content)
    end
end

function Gov.GetStreet()
    local coords = GetEntityCoords(PlayerPedId())
    local s1, s2 = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    local text = GetStreetNameFromHashKey(s1)
    if s2 ~= 0 then text = text .. ' / ' .. GetStreetNameFromHashKey(s2) end
    local zone = GetLabelText(GetNameOfZone(coords.x, coords.y, coords.z))
    if zone and zone ~= 'NULL' and zone ~= '' then text = text .. ' - ' .. zone end
    return text
end

function Gov.AddCallBlip(app, call, blipCfg, title)
    local key = app .. call.id
    if Blips[key] and DoesBlipExist(Blips[key]) then RemoveBlip(Blips[key]) end
    local blip = AddBlipForCoord(call.coords.x, call.coords.y, call.coords.z)
    SetBlipSprite(blip, blipCfg.sprite)
    SetBlipColour(blip, blipCfg.colour)
    SetBlipScale(blip, blipCfg.scale)
    SetBlipAsShortRange(blip, false)
    SetBlipRoute(blip, true)
    SetBlipRouteColour(blip, blipCfg.colour)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(title)
    EndTextCommandSetBlipName(blip)
    Blips[key] = blip
end

function Gov.RemoveCallBlip(app, id)
    local key = app .. id
    if Blips[key] then
        if DoesBlipExist(Blips[key]) then RemoveBlip(Blips[key]) end
        Blips[key] = nil
    end
end

CreateThread(function()
    while true do
        Wait(1000)
        local coords = GetEntityCoords(PlayerPedId())
        for key, blip in pairs(Blips) do
            if DoesBlipExist(blip) then
                if #(coords - GetBlipCoords(blip)) < 20.0 then SetBlipRoute(blip, false) end
            else
                Blips[key] = nil
            end
        end
    end
end)

local Apps = {}

local function AddApp(app)
    local cfg = Config[app]
    if not cfg.Enabled then return end
    local folder = Apps[app]
    local res = GetCurrentResourceName()
    local added, err = exports['lb-phone']:AddCustomApp({
        identifier = cfg.Identifier,
        name = cfg.AppName,
        description = cfg.Description,
        developer = Config.Developer,
        defaultApp = cfg.DefaultApp,
        size = cfg.Size,
        images = cfg.Images or {},
        fixBlur = cfg.FixBlur,
        ui = res .. '/html/' .. folder .. '/index.html',
        icon = 'https://cfx-nui-' .. res .. '/html/' .. folder .. '/app.png',
        onOpen = function()
            Gov.SendApp(app, 'refresh')
        end,
    })
    if not added then
        print(('^1[PixelGovApps] Could not add %s app: %s^0'):format(app, tostring(err)))
    end
end

local function AddAll()
    for app in pairs(Apps) do AddApp(app) end
end

-- prefix = NUI prefix used by the app UI (health_ / police_ / doj_)
-- serverPrefix = server callback namespace (health: / police: / doj:)
-- names = list of NUI callbacks forwarded straight to the server
function Gov.RegisterApp(app, folder, prefix, names)
    if not Config[app].Enabled then return end
    Apps[app] = folder

    RegisterNUICallback(prefix .. '_setLocale', function(data, cb)
        Gov.Locale = Gov.NormalizeLocale(data and data.locale)
        cb({ ok = true })
    end)

    RegisterNUICallback(prefix .. '_setWaypoint', function(data, cb)
        local x, y = tonumber(data.x), tonumber(data.y)
        if x and y then
            SetNewWaypoint(x, y)
            Gov.Notify(app, Gov.T(app, 'app_name'), Gov.T(app, 'waypoint_set'))
        end
        cb({ ok = x ~= nil })
    end)

    RegisterNUICallback(prefix .. '_callNumber', function(data, cb)
        local number = tostring(data.number or ''):gsub('[^%d]', '')
        if number ~= '' and Gov.PhoneReady() then
            exports['lb-phone']:CreateCall({ number = number, videoCall = false })
        end
        cb({ ok = number ~= '' })
    end)

    RegisterNUICallback(prefix .. '_callCompany', function(_, cb)
        if Config[app].PhoneCompany and Gov.PhoneReady() then
            exports['lb-phone']:CreateCall({ company = Config[app].PhoneCompany, videoCall = false, hideNumber = false })
        end
        cb({ ok = true })
    end)

    for _, name in ipairs(names) do
        RegisterNUICallback(prefix .. '_' .. name, function(data, cb)
            Gov.ServerCall(prefix .. ':' .. name, data, cb)
        end)
    end
end

function Gov.NUI(prefix, name, handler)
    RegisterNUICallback(prefix .. '_' .. name, handler)
end

CreateThread(function()
    while not Gov.PhoneReady() do Wait(500) end
    Wait(1000)
    AddAll()
    local ok, settings = pcall(function() return exports['lb-phone']:GetSettings() end)
    if ok and type(settings) == 'table' and settings.locale then
        Gov.Locale = Gov.NormalizeLocale(settings.locale)
    end
end)

AddEventHandler('onResourceStart', function(res)
    if res == 'lb-phone' then SetTimeout(1500, AddAll) end
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for _, blip in pairs(Blips) do
        if DoesBlipExist(blip) then RemoveBlip(blip) end
    end
    if Gov.PhoneReady() then
        for app in pairs(Apps) do
            pcall(function() exports['lb-phone']:RemoveCustomApp(Config[app].Identifier) end)
        end
    end
end)
