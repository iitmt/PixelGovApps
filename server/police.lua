PoliceBuiltin = {}

local C = Config.Police
local T = Config.Tables
local I = Integrations.Police
local F = function(key) return Gov.Feature('Police', key) end
local Res, Clean = Gov.Res, Gov.Clean

local Calls = {}
local CallCounter = 0
local Cooldowns = {}
local BoloCache = {}

local function IsLEO(src, needDuty)
    return (Gov.InJobs(src, C.Jobs, needDuty))
end

local function OnDutyLEO()
    return Gov.OnDuty(C.Jobs)
end

local function NormalizePlate(p)
    return tostring(p or ''):upper():gsub('%s+', '')
end

function PoliceBuiltin.GetFlaggedPlates()
    local rows = MySQL.query.await(('SELECT plate, reason, flagged_by, flagged_at FROM `%s` WHERE active = 1 ORDER BY flagged_at DESC LIMIT 60'):format(T.Bolos)) or {}
    for _, r in ipairs(rows) do
        local v = Bridge.FindVehicle(r.plate)
        if v then
            r.vehicle = v.vehicle
            r.owner_cid = v.owner_cid
            r.owner_name = v.owner_name
        end
    end
    return rows
end

function PoliceBuiltin.FlagPlate(src, plate, reason)
    if not IsLEO(src, true) then return false, 'not_leo' end
    local norm = NormalizePlate(plate)
    if norm == '' or #norm > 12 then return false, 'bad_plate' end
    reason = Clean(reason, 200)
    if reason == '' then return false, 'bad_reason' end
    if not Bridge.FindVehicle(norm) then return false, 'not_owned' end
    MySQL.query.await(([[
        INSERT INTO `%s` (plate, reason, active, flagged_by, flagged_at) VALUES (?, ?, 1, ?, ?)
        ON DUPLICATE KEY UPDATE reason = VALUES(reason), active = 1, flagged_by = VALUES(flagged_by), flagged_at = VALUES(flagged_at)
    ]]):format(T.Bolos), { norm, reason, Bridge.GetIdentifier(src), os.time() })
    BoloCache[norm] = reason
    for _, v in ipairs(OnDutyLEO()) do
        Bridge.Notify(v.source, 'BOLO: ' .. norm .. ' - ' .. reason, 'error')
    end
    return true, 'flagged'
end

function PoliceBuiltin.UnflagPlate(src, plate)
    if not IsLEO(src, true) then return false, 'not_leo' end
    local norm = NormalizePlate(plate)
    local changed = MySQL.update.await(('UPDATE `%s` SET active = 0 WHERE plate = ? AND active = 1'):format(T.Bolos), { norm })
    if (changed or 0) == 0 then return false, 'not_flagged' end
    BoloCache[norm] = nil
    return true, 'unflagged'
end

function PoliceBuiltin.LookupPlate(plate)
    local v = Bridge.FindVehicle(plate)
    if not v then return nil end
    local norm = NormalizePlate(v.plate)
    local row = MySQL.single.await(('SELECT reason, flagged_at FROM `%s` WHERE plate = ? AND active = 1'):format(T.Bolos), { norm })
    v.isflagged = row and 1 or 0
    v.reason = row and row.reason or nil
    v.flagged_at = row and row.flagged_at or nil
    return v
end

function PoliceBuiltin.GetVehicles(identifier)
    local list = Bridge.GetVehicles(identifier)
    for _, v in ipairs(list) do
        local reason = BoloCache[NormalizePlate(v.plate)]
        if reason then
            v.isflagged = 1
            v.reason = reason
        end
    end
    return list
end

local function PublicCall(call, forLEO)
    local hide = call.anonymous
    local unitList = {}
    if forLEO then
        for unit in pairs(call.units or {}) do unitList[#unitList + 1] = unit end
    end
    return {
        id = call.id,
        type = call.type,
        message = call.message,
        street = call.street,
        name = hide and nil or call.name,
        phone = hide and nil or call.phone,
        citizenid = (hide or not forLEO) and nil or call.citizenid,
        anonymous = hide,
        status = call.status,
        responder = call.responder and call.responder.name or nil,
        units = call.unitCount or 0,
        unitList = unitList,
        created = call.created,
        coords = { x = call.coords.x, y = call.coords.y, z = call.coords.z },
    }
end

local function GetOpenCall(src)
    for _, call in pairs(Calls) do
        if call.source == src and call.status ~= 'closed' then return call end
    end
end

local function OpenCalls()
    local list = {}
    for _, call in pairs(Calls) do
        if call.status ~= 'closed' then list[#list + 1] = PublicCall(call, true) end
    end
    table.sort(list, function(a, b) return a.id > b.id end)
    return list
end

local function RefreshLEO()
    for _, v in ipairs(OnDutyLEO()) do
        TriggerClientEvent('PixelGovApps:police:refreshStaff', v.source)
    end
end

local function NotifyCaller(call, status, key, args)
    if call.source and GetPlayerName(call.source) then
        TriggerClientEvent('PixelGovApps:police:callUpdate', call.source, { status = status, key = key, args = args or {} })
    end
end

local function CloseCall(call, key)
    if not call or call.status == 'closed' then return end
    call.status = 'closed'
    for unit in pairs(call.units or {}) do
        TriggerClientEvent('PixelGovApps:police:removeBlip', unit, call.id)
    end
    NotifyCaller(call, 'closed', key or 'cu_closed')
    RefreshLEO()
    SetTimeout(60000, function() Calls[call.id] = nil end)
end

local function ExternalDispatch(call, typeObj)
    local mode = C.Report.ExternalDispatch
    local title = Gov.LabelAr(typeObj.label)
    if mode == 'lb-tablet' and Gov.Started('lb-tablet') then
        exports['lb-tablet']:AddDispatch({
            priority = 'high',
            code = C.Report.Code,
            title = title,
            description = call.message .. ' (' .. call.street .. ')',
            location = { label = call.street, coords = { x = call.coords.x, y = call.coords.y } },
            time = C.Report.ExpireMinutes * 60,
            job = next(C.Jobs),
        })
    elseif mode == 'cd_dispatch' and Gov.Started('cd_dispatch') then
        local jobs = {}
        for name in pairs(C.Jobs) do jobs[#jobs + 1] = name end
        TriggerEvent('cd_dispatch:AddNotification', {
            job_table = jobs,
            coords = call.coords,
            title = C.Report.Code .. ' - ' .. title,
            message = call.message .. ' | ' .. call.street,
            flash = 0,
            unique_id = 'pgp' .. call.id,
            sound = 1,
            blip = { sprite = C.Report.Blip.sprite, scale = 1.2, colour = C.Report.Blip.colour, flashes = false, text = title, time = 5, radius = 0 },
        })
    elseif mode == 'custom' then
        Gov.Call(I.Dispatch, PublicCall(call, true))
    end
end

local function GetRecords(identifier, limit, citizenOnly)
    local rows = MySQL.query.await(('SELECT id, type, details, officer_name, officer_cid, created_at FROM `%s` WHERE citizenid = ? ORDER BY id DESC LIMIT ?'):format(T.PoliceRecords), {
        identifier, limit or 25
    }) or {}
    if not citizenOnly then return rows end
    local visible = {}
    for _, t in ipairs(C.RecordTypes) do visible[t.id] = t.citizenVisible == true end
    local out = {}
    for _, r in ipairs(rows) do
        if visible[r.type] then out[#out + 1] = r end
    end
    return out
end

local function Profile(identifier)
    local citizen = Bridge.GetCitizen(identifier)
    if not citizen then return nil end
    local p = Gov.Call(I.GetProfile, identifier, citizen) or {}
    local ch = citizen.character or {}
    p.citizenid = identifier
    p.name = ch.name
    p.birthdate = ch.birthdate
    p.gender = ch.gender
    p.nationality = ch.nationality
    p.phone = citizen.online and Bridge.GetPhone(citizen.source) or ch.phone
    p.job = citizen.jobLabel
    p.online = citizen.online
    return p
end

local function Vehicles(identifier)
    if not F('Vehicles') then return {} end
    return Gov.Call(I.GetVehicles, identifier) or {}
end

local Stations = Gov.Plain(C.Stations)
local JobsPlain = {}
for name, j in pairs(C.Jobs) do JobsPlain[name] = { label = j.label } end

local function CB(name, feature, fn)
    Gov.Callback('police:' .. name, function(src, data)
        if not C.Enabled then return Res(false, 'feature_disabled') end
        if feature and not F(feature) then return Res(false, 'feature_disabled') end
        return fn(src, data)
    end)
end

CB('getData', nil, function(src)
    local id = Bridge.GetIdentifier(src)
    local job = Bridge.GetJob(src)
    local isLEO = IsLEO(src) and F('StaffPanel')
    local myCall = GetOpenCall(src)
    return {
        ok = true,
        features = Gov.Features('Police'),
        player = { name = Bridge.GetName(src), citizenid = id, phone = Bridge.GetPhone(src), birthdate = (Bridge.GetCharacter(src) or {}).birthdate },
        profile = Profile(id),
        vehicles = Vehicles(id),
        leoCount = #OnDutyLEO(),
        myCall = myCall and PublicCall(myCall, false) or nil,
        isStaff = isLEO,
        onDuty = isLEO and job.onduty or false,
        job = { name = job.name, label = job.label, grade = job.gradeName },
        cooldownLeft = math.max(0, (Cooldowns[src] or 0) - os.time()),
        config = {
            reportTypes = C.ReportTypes,
            recordTypes = C.RecordTypes,
            licenses = C.Licenses,
            stations = Stations,
            jobs = JobsPlain,
            allowAnonymous = F('Anonymous'),
            cooldown = C.Report.Cooldown,
            maxMessage = C.Report.MaxLength,
        },
    }
end)

CB('sendReport', 'Report911', function(src, data)
    local now = os.time()
    if (Cooldowns[src] or 0) > now then return Res(false, 'report_wait', { s = Cooldowns[src] - now }) end
    if GetOpenCall(src) then return Res(false, 'report_open') end
    local message = Clean(data.message, C.Report.MaxLength)
    if message == '' then return Res(false, 'report_desc') end

    local typeObj = Gov.TypeById(C.ReportTypes, data.type)
    local anonymous = F('Anonymous') and data.anonymous == true
    CallCounter = CallCounter + 1
    local call = {
        id = CallCounter,
        source = src,
        citizenid = Bridge.GetIdentifier(src),
        name = Bridge.GetName(src),
        phone = Bridge.GetPhone(src),
        anonymous = anonymous,
        type = typeObj.id,
        message = message,
        street = Clean(data.street, 80),
        coords = GetEntityCoords(GetPlayerPed(src)),
        status = 'pending',
        created = now,
        units = {},
        unitCount = 0,
    }
    Calls[call.id] = call
    Cooldowns[src] = now + C.Report.Cooldown

    local leo = OnDutyLEO()
    if F('StaffCalls') then
        for _, v in ipairs(leo) do
            TriggerClientEvent('PixelGovApps:police:newCall', v.source, PublicCall(call, true))
        end
    end
    ExternalDispatch(call, typeObj)
    Gov.Log('Police', '911 #' .. call.id, '**' .. call.name .. '** [' .. call.citizenid .. ']' .. (anonymous and ' (anonymous)' or '') ..
        '\n' .. Gov.LabelAr(typeObj.label) .. ' - ' .. call.street .. '\n' .. message)

    return Res(true, #leo > 0 and 'report_sent' or 'report_sent_none', nil, { call = PublicCall(call, false) })
end)

CB('cancelReport', 'Report911', function(src)
    local call = GetOpenCall(src)
    if not call then return Res(false, 'no_open_call') end
    for unit in pairs(call.units) do
        TriggerClientEvent('PixelGovApps:police:notify', unit, 'n_call_cancelled_t', 'n_call_cancelled', { id = call.id })
    end
    CloseCall(call, 'cu_cancelled')
    return Res(true, 'call_cancelled')
end)

CB('getMyRecords', 'MyRecords', function(src)
    return { ok = true, records = GetRecords(Bridge.GetIdentifier(src), 40, true) }
end)

CB('getStaff', 'StaffPanel', function(src)
    if not IsLEO(src) then return Res(false, 'not_leo') end
    local job = Bridge.GetJob(src)
    local jcfg = C.Jobs[job.name]
    local staff = {}
    if F('Units') then
        for _, v in ipairs(OnDutyLEO()) do
            staff[#staff + 1] = { name = v.name, job = v.job, grade = v.grade, callsign = v.callsign, me = v.source == src }
        end
    end
    return {
        ok = true,
        features = Gov.Features('Police'),
        onDuty = job.onduty,
        points = (F('Points') and jcfg and jcfg.points) and (Bridge.GetMeta(src, jcfg.points) or 0) or nil,
        grade = job.gradeName,
        callsign = Bridge.GetMeta(src, Config.MetaKeys.Callsign),
        calls = F('StaffCalls') and OpenCalls() or {},
        staff = staff,
        bolos = F('Bolo') and (Gov.Call(I.GetFlaggedPlates) or {}) or {},
        mySrc = src,
        canServices = F('ManageServices') and (Gov.Call(I.CanManageServices, src) == true) or false,
    }
end)

CB('respondCall', 'StaffCalls', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    local call = Calls[tonumber(data.id) or 0]
    if not call or call.status == 'closed' then return Res(false, 'call_missing') end
    if call.units[src] then return Res(false, 'already_responding') end
    call.units[src] = true
    call.unitCount = call.unitCount + 1
    if call.status == 'pending' then
        local name = Bridge.GetName(src)
        call.status = 'accepted'
        call.responder = { source = src, name = name }
        NotifyCaller(call, 'accepted', 'cu_accepted', { name = name })
    end
    RefreshLEO()
    return Res(true, 'call_accepted', nil, { call = PublicCall(call, true) })
end)

CB('closeCall', 'StaffCalls', function(src, data)
    if not IsLEO(src) then return Res(false, 'not_leo') end
    local call = Calls[tonumber(data.id) or 0]
    if not call then return Res(false, 'call_missing') end
    if call.status == 'accepted' and not call.units[src] and not Bridge.GetJob(src).isboss then
        return Res(false, 'call_not_yours')
    end
    CloseCall(call, 'cu_closed_staff')
    return Res(true, 'call_closed')
end)

CB('search', 'Lookup', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    local q = Clean(data.query, 40)
    if #q < 2 then return Res(false, 'search_short') end
    return { ok = true, results = Bridge.SearchCitizens(q, 12) }
end)

CB('getCitizen', 'Lookup', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    local id = Clean(data.citizenid, 60)
    local profile = Profile(id)
    if not profile then return Res(false, 'citizen_missing') end
    return { ok = true, profile = profile, vehicles = Vehicles(id), records = F('Records') and GetRecords(id, 25) or {} }
end)

CB('addRecord', 'Records', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    if Bridge.GetJob(src).grade < C.RecordMinGrade then return Res(false, 'no_permission') end
    local id = Clean(data.citizenid, 60)
    local details = Clean(data.details, 400)
    if details == '' then return Res(false, 'record_empty') end
    if not Bridge.CitizenExists(id) then return Res(false, 'citizen_missing') end
    local rtype = Gov.TypeById(C.RecordTypes, data.type)
    local name = Bridge.GetName(src)

    MySQL.insert.await(('INSERT INTO `%s` (citizenid, type, details, officer_cid, officer_name, created_at) VALUES (?, ?, ?, ?, ?, ?)'):format(T.PoliceRecords), {
        id, rtype.id, details, Bridge.GetIdentifier(src), name, os.time()
    })
    Gov.Log('Police', 'New record', '**' .. name .. '** -> ' .. id .. '\n' .. Gov.LabelAr(rtype.label) .. ': ' .. details)

    local target = Bridge.GetSourceByIdentifier(id)
    if target and rtype.citizenVisible then
        TriggerClientEvent('PixelGovApps:police:notify', target, 'n_record_t', 'n_record', { type = rtype.id })
    end
    return Res(true, 'record_added', nil, { records = GetRecords(id, 25) })
end)

CB('deleteRecord', 'Records', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    local row = MySQL.single.await(('SELECT citizenid, officer_cid FROM `%s` WHERE id = ?'):format(T.PoliceRecords), { tonumber(data.id) or 0 })
    if not row then return Res(false, 'record_missing') end
    if row.officer_cid ~= Bridge.GetIdentifier(src) and not Bridge.GetJob(src).isboss then return Res(false, 'no_permission') end
    MySQL.query.await(('DELETE FROM `%s` WHERE id = ?'):format(T.PoliceRecords), { tonumber(data.id) })
    return Res(true, 'record_deleted', nil, { records = GetRecords(row.citizenid, 25) })
end)

CB('setServices', 'ManageServices', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    if Gov.Call(I.CanManageServices, src) ~= true then return Res(false, 'no_permission') end
    local ok, key = Gov.Call(I.SetServices, src, Clean(data.citizenid, 60), data.stop == true)
    return Res(ok == true, key or 'server_error')
end)

CB('flagPlate', 'Bolo', function(src, data)
    local ok, key = Gov.Call(I.FlagPlate, src, data.plate, data.reason)
    return Res(ok == true, key or 'server_error', { plate = Clean(data.plate, 12):upper() })
end)

CB('unflagPlate', 'Bolo', function(src, data)
    local ok, key = Gov.Call(I.UnflagPlate, src, data.plate)
    return Res(ok == true, key or 'server_error', { plate = Clean(data.plate, 12):upper() })
end)

CB('lookupPlate', 'Bolo', function(src, data)
    if not IsLEO(src, true) then return Res(false, 'must_duty') end
    local plate = Clean(data.plate, 12)
    local row = Gov.Call(I.LookupPlate, plate)
    if not row then return Res(false, 'plate_missing', { plate = plate:upper() }) end
    return { ok = true, vehicle = row }
end)

CB('toggleDuty', 'StaffPanel', function(src)
    if not IsLEO(src) then return Res(false, 'not_leo') end
    Gov.Call(Integrations.ToggleDuty, 'Police', src)
    return Res(true)
end)

AddEventHandler('playerDropped', function()
    local src = source
    local call = GetOpenCall(src)
    if call then
        call.source = nil
        CloseCall(call, 'cu_left')
    end
    for _, c in pairs(Calls) do
        if c.units and c.units[src] then
            c.units[src] = nil
            c.unitCount = math.max(0, c.unitCount - 1)
        end
    end
    Cooldowns[src] = nil
end)

CreateThread(function()
    while true do
        Wait(60000)
        local limit = os.time() - (C.Report.ExpireMinutes * 60)
        for _, call in pairs(Calls) do
            if call.status ~= 'closed' and call.created < limit then CloseCall(call, 'cu_expired') end
        end
    end
end)

MySQL.ready(function()
    if not C.Enabled then return end
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `citizenid` varchar(60) NOT NULL,
            `type` varchar(20) NOT NULL DEFAULT 'note',
            `details` text,
            `officer_cid` varchar(60) DEFAULT NULL,
            `officer_name` varchar(100) DEFAULT NULL,
            `created_at` int(11) NOT NULL,
            PRIMARY KEY (`id`),
            KEY `citizenid` (`citizenid`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.PoliceRecords))
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `plate` varchar(20) NOT NULL,
            `reason` varchar(255) DEFAULT '',
            `active` tinyint(1) NOT NULL DEFAULT 1,
            `flagged_by` varchar(60) DEFAULT NULL,
            `flagged_at` int(11) NOT NULL,
            PRIMARY KEY (`plate`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.Bolos))
    for _, r in ipairs(MySQL.query.await(('SELECT plate, reason FROM `%s` WHERE active = 1'):format(T.Bolos)) or {}) do
        BoloCache[r.plate] = r.reason
    end
end)
