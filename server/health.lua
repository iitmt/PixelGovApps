HealthBuiltin = {}

local C = Config.Health
local T = Config.Tables
local I = Integrations.Health
local F = function(key) return Gov.Feature('Health', key) end
local Res, Clean, HKey = Gov.Res, Gov.Clean, Gov.HKey

local Calls = {}
local CallCounter = 0
local SOSCooldowns = {}

function HealthBuiltin.GetHistory(identifier, limit)
    return MySQL.query.await(('SELECT id, type, title, details, amount, actor, created_at FROM `%s` WHERE citizenid = ? ORDER BY id DESC LIMIT ?'):format(T.HealthHistory), {
        identifier, tonumber(limit) or 30
    }) or {}
end

function HealthBuiltin.AddHistory(identifier, kind, title, details, amount, actor)
    MySQL.insert(('INSERT INTO `%s` (citizenid, type, title, details, amount, actor, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)'):format(T.HealthHistory), {
        identifier, kind or 'other', title or '', details or '', math.floor(tonumber(amount) or 0), actor, os.time()
    })
end

local function AddHistory(identifier, kind, title, details, amount, actor)
    if F('History') then Gov.Call(I.AddHistory, identifier, kind, title, details, amount, actor) end
end

local function IsEMS(src, needDuty)
    return (Gov.InJobs(src, C.Jobs, needDuty))
end

local function OnDutyEMS()
    return Gov.OnDuty(C.Jobs)
end

local function PublicCall(call)
    return {
        id = call.id,
        type = call.type,
        typeLabel = call.typeLabel,
        icon = call.icon,
        message = call.message,
        street = call.street,
        name = call.name,
        phone = call.phone,
        citizenid = call.citizenid,
        status = call.status,
        responder = call.responder and call.responder.name or nil,
        responderSrc = call.responder and call.responder.source or nil,
        created = call.created,
        coords = { x = call.coords.x, y = call.coords.y, z = call.coords.z },
        bloodtype = call.bloodtype,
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
        if call.status ~= 'closed' then list[#list + 1] = PublicCall(call) end
    end
    table.sort(list, function(a, b) return a.id > b.id end)
    return list
end

local function RefreshEMS()
    for _, v in ipairs(OnDutyEMS()) do
        TriggerClientEvent('PixelGovApps:health:refreshStaff', v.source)
    end
end

local function NotifyCaller(call, status, key, args)
    if call.source and GetPlayerName(call.source) then
        TriggerClientEvent('PixelGovApps:health:callUpdate', call.source, { status = status, key = key, args = args or {}, call = PublicCall(call) })
    end
end

local function Notify(src, titleKey, contentKey, args)
    TriggerClientEvent('PixelGovApps:health:notify', src, titleKey, contentKey, args or {})
end

local function CloseCall(call, key)
    if not call or call.status == 'closed' then return end
    call.status = 'closed'
    if call.responder then
        TriggerClientEvent('PixelGovApps:health:removeBlip', call.responder.source, call.id)
    end
    NotifyCaller(call, 'closed', key or 'cu_closed')
    RefreshEMS()
    SetTimeout(60000, function() Calls[call.id] = nil end)
end

local function ExternalDispatch(call)
    local mode = C.SOS.ExternalDispatch
    if mode == 'lb-tablet' and Gov.Started('lb-tablet') then
        exports['lb-tablet']:AddDispatch({
            priority = 'high',
            code = C.SOS.Code,
            title = call.typeLabel,
            description = call.message .. ' (' .. call.street .. ')',
            location = { label = call.street, coords = { x = call.coords.x, y = call.coords.y } },
            time = C.SOS.ExpireMinutes * 60,
            job = next(C.Jobs),
        })
    elseif mode == 'cd_dispatch' and Gov.Started('cd_dispatch') then
        local jobs = {}
        for name in pairs(C.Jobs) do jobs[#jobs + 1] = name end
        TriggerEvent('cd_dispatch:AddNotification', {
            job_table = jobs,
            coords = call.coords,
            title = C.SOS.Code .. ' - ' .. call.typeLabel,
            message = call.message .. ' | ' .. call.street,
            flash = 0,
            unique_id = 'pgh' .. call.id,
            sound = 1,
            blip = { sprite = C.SOS.Blip.sprite, scale = 1.2, colour = C.SOS.Blip.colour, flashes = false, text = call.typeLabel, time = 5, radius = 0 },
        })
    elseif mode == 'custom' then
        Gov.Call(I.Dispatch, PublicCall(call))
    end
end

local function GetMedical(identifier)
    return MySQL.single.await(('SELECT * FROM `%s` WHERE citizenid = ?'):format(T.MedicalID), { identifier }) or {}
end

local function GetMyAppointments(identifier)
    return MySQL.query.await(('SELECT * FROM `%s` WHERE citizenid = ? ORDER BY id DESC LIMIT 8'):format(T.Appointments), { identifier }) or {}
end

local function ReasonById(id)
    for _, r in ipairs(C.AppointmentReasons) do
        if r.id == id then return r end
    end
end

local Places = Gov.Plain(C.Hospitals)

local function CB(name, feature, fn)
    Gov.Callback('health:' .. name, function(src, data)
        if not C.Enabled then return Res(false, 'feature_disabled') end
        if feature and not F(feature) then return Res(false, 'feature_disabled') end
        return fn(src, data)
    end)
end

CB('getData', nil, function(src)
    local id = Bridge.GetIdentifier(src)
    local char = Bridge.GetCharacter(src)
    local ems = OnDutyEMS()
    local isEMS = IsEMS(src) and F('StaffPanel')
    local job = Bridge.GetJob(src)

    local emsList = {}
    if F('StaffList') then
        for _, v in ipairs(ems) do emsList[#emsList + 1] = { name = v.name, grade = v.grade, callsign = v.callsign } end
    end

    local freeBeds, totalBeds
    if F('Beds') then freeBeds, totalBeds = Gov.Call(I.GetFreeBeds) end
    local cost, insured
    if F('TreatmentCost') then cost, insured = Gov.Call(I.GetTreatmentCost, src) end
    local myCall = F('SOS') and GetOpenCall(src) or nil

    return {
        ok = true,
        features = Gov.Features('Health'),
        player = {
            name = char.name,
            firstname = char.firstname,
            citizenid = id,
            phone = Bridge.GetPhone(src),
            gender = char.gender,
            birthdate = char.birthdate,
            bloodtype = Bridge.GetMeta(src, Config.MetaKeys.BloodType),
        },
        insurance = F('Insurance') and Gov.Call(I.GetInsurance, src) or nil,
        debt = F('Bills') and (Gov.Call(I.GetDebt, src) or { hasDebt = false }) or { hasDebt = false },
        treatment = cost and { cost = cost, insured = insured } or nil,
        ems = { count = #ems, list = emsList },
        beds = freeBeds and { free = freeBeds, total = totalBeds } or nil,
        medical = F('MedicalID') and GetMedical(id) or {},
        myCall = myCall and PublicCall(myCall) or nil,
        appointments = F('Appointments') and GetMyAppointments(id) or {},
        isEMS = isEMS,
        onDuty = isEMS and job.onduty or false,
        job = { name = job.name, label = job.label, grade = job.gradeName },
        config = {
            emergencyTypes = C.EmergencyTypes,
            reasons = C.AppointmentReasons,
            hospitals = Places,
            bloodTypes = C.BloodTypes,
            allowBloodEdit = C.AllowBloodTypeEdit,
            sosCooldown = C.SOS.Cooldown,
            maxMessage = C.SOS.MaxLength,
        },
        cooldownLeft = math.max(0, (SOSCooldowns[src] or 0) - os.time()),
    }
end)

CB('getHistory', 'History', function(src)
    return { ok = true, history = Gov.Call(I.GetHistory, Bridge.GetIdentifier(src), 40) or {} }
end)

CB('sendSOS', 'SOS', function(src, data)
    local now = os.time()
    if (SOSCooldowns[src] or 0) > now then return Res(false, 'sos_wait', { s = SOSCooldowns[src] - now }) end
    if GetOpenCall(src) then return Res(false, 'sos_open') end

    local message = Clean(data.message, C.SOS.MaxLength)
    if message == '' then return Res(false, 'sos_desc') end

    local etype = Gov.TypeById(C.EmergencyTypes, data.type)
    CallCounter = CallCounter + 1
    local call = {
        id = CallCounter,
        source = src,
        citizenid = Bridge.GetIdentifier(src),
        name = Bridge.GetName(src),
        phone = Bridge.GetPhone(src),
        bloodtype = Bridge.GetMeta(src, Config.MetaKeys.BloodType),
        type = etype.id,
        typeLabel = Gov.LabelAr(etype.label),
        icon = etype.icon,
        message = message,
        street = Clean(data.street, 80),
        coords = GetEntityCoords(GetPlayerPed(src)),
        status = 'pending',
        created = now,
    }
    Calls[call.id] = call
    SOSCooldowns[src] = now + C.SOS.Cooldown

    local ems = OnDutyEMS()
    if F('StaffCalls') then
        for _, v in ipairs(ems) do
            TriggerClientEvent('PixelGovApps:health:newCall', v.source, PublicCall(call))
        end
    end
    ExternalDispatch(call)
    Gov.Log('Health', 'EMS request #' .. call.id, '**' .. call.name .. '** [' .. call.citizenid .. ']\n' .. call.typeLabel .. ' - ' .. call.street .. '\n' .. message)

    return Res(true, #ems > 0 and 'sos_sent' or 'sos_sent_noems', nil, { call = PublicCall(call), emsCount = #ems })
end)

CB('cancelSOS', 'SOS', function(src)
    local call = GetOpenCall(src)
    if not call then return Res(false, 'no_open_call') end
    if call.responder then
        Notify(call.responder.source, 'n_call_cancelled_t', 'n_call_cancelled', { name = call.name, id = call.id })
    end
    CloseCall(call, 'cu_cancelled')
    return Res(true, 'call_cancelled')
end)

CB('buyInsurance', 'Insurance', function(src)
    local ok, key, args = Gov.Call(I.BuyInsurance, src)
    return Res(ok == true, key or (ok and 'ins_bought' or 'server_error'), args)
end)

CB('payDebt', 'Bills', function(src, data)
    if data.method ~= 'bank' and data.method ~= 'cash' then return Res(false, 'debt_bad_method') end
    local ok, key, args = Gov.Call(I.PayDebt, src, data.method)
    return Res(ok == true, key or (ok and 'debt_paid' or 'server_error'), args)
end)

CB('saveMedical', 'MedicalID', function(src, data)
    local id = Bridge.GetIdentifier(src)
    MySQL.query.await(([[
        INSERT INTO `%s` (citizenid, allergies, conditions, medications, contact_name, contact_phone, notes, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE allergies = VALUES(allergies), conditions = VALUES(conditions), medications = VALUES(medications),
        contact_name = VALUES(contact_name), contact_phone = VALUES(contact_phone), notes = VALUES(notes), updated_at = VALUES(updated_at)
    ]]):format(T.MedicalID), {
        id, Clean(data.allergies, 200), Clean(data.conditions, 200), Clean(data.medications, 200),
        Clean(data.contact_name, 60), Clean(data.contact_phone, 20), Clean(data.notes, 300), os.time(),
    })

    if C.AllowBloodTypeEdit and data.bloodtype and not Bridge.GetMeta(src, Config.MetaKeys.BloodType) then
        for _, b in ipairs(C.BloodTypes) do
            if b == data.bloodtype then
                Bridge.SetMeta(src, Config.MetaKeys.BloodType, b)
                break
            end
        end
    end
    return Res(true, 'saved_medical', nil, { medical = GetMedical(id) })
end)

CB('bookAppointment', 'Appointments', function(src, data)
    local id = Bridge.GetIdentifier(src)
    local active = MySQL.scalar.await(("SELECT COUNT(*) FROM `%s` WHERE citizenid = ? AND status IN ('pending','accepted')"):format(T.Appointments), { id }) or 0
    if active >= C.MaxActiveAppointments then return Res(false, 'appt_limit') end

    local reason = ReasonById(data.reason)
    if not reason then return Res(false, 'appt_reason') end
    local preferred = Clean(data.preferred, 60)
    if preferred == '' then return Res(false, 'appt_time') end

    local name = Bridge.GetName(src)
    local newId = MySQL.insert.await(([[
        INSERT INTO `%s` (citizenid, name, phone, reason, preferred, note, status, created_at)
        VALUES (?, ?, ?, ?, ?, ?, 'pending', ?)
    ]]):format(T.Appointments), { id, name, Bridge.GetPhone(src) or '', reason.id, preferred, Clean(data.note, 200), os.time() })

    if F('StaffAppointments') then
        for _, v in ipairs(OnDutyEMS()) do
            Notify(v.source, 'n_new_appt_t', 'n_new_appt', { name = name, reason = reason.id })
            TriggerClientEvent('PixelGovApps:health:refreshStaff', v.source)
        end
    end
    AddHistory(id, 'appointment', 'Appointment', HKey('h_appt_booked', { reason = reason.id, time = preferred }), 0, nil)
    return Res(true, 'appt_booked', nil, { id = newId, appointments = GetMyAppointments(id) })
end)

CB('cancelAppointment', 'Appointments', function(src, data)
    local id = Bridge.GetIdentifier(src)
    local affected = MySQL.update.await(("UPDATE `%s` SET status = 'cancelled' WHERE id = ? AND citizenid = ? AND status IN ('pending','accepted')"):format(T.Appointments), {
        tonumber(data.id) or 0, id
    })
    if (affected or 0) == 0 then return Res(false, 'appt_cant_cancel') end
    RefreshEMS()
    return Res(true, 'appt_cancelled', nil, { appointments = GetMyAppointments(id) })
end)

CB('getStaff', 'StaffPanel', function(src)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    local job = Bridge.GetJob(src)
    local id = Bridge.GetIdentifier(src)
    local progress, needed
    if F('DutyProgress') then progress, needed = Gov.Call(I.GetDutyProgress, src) end

    local appointments = {}
    if F('StaffAppointments') then
        appointments = MySQL.query.await(([[
            SELECT * FROM `%s`
            WHERE status = 'pending' OR (status = 'accepted' AND (doctor_cid = ? OR doctor_cid IS NULL))
            ORDER BY FIELD(status, 'pending', 'accepted'), id DESC LIMIT 40
        ]]):format(T.Appointments), { id }) or {}
    end

    local staff = {}
    if F('StaffList') then
        for _, v in ipairs(OnDutyEMS()) do
            staff[#staff + 1] = { name = v.name, grade = v.grade, callsign = v.callsign, me = v.source == src }
        end
    end

    return {
        ok = true,
        features = Gov.Features('Health'),
        onDuty = job.onduty,
        points = (F('Points') and C.PointsMetaKey) and (Bridge.GetMeta(src, C.PointsMetaKey) or 0) or nil,
        progress = progress,
        needed = needed,
        grade = job.gradeName,
        calls = F('StaffCalls') and OpenCalls() or {},
        appointments = appointments,
        staff = staff,
        mySrc = src,
    }
end)

CB('acceptCall', 'StaffCalls', function(src, data)
    if not IsEMS(src, true) then return Res(false, 'must_duty') end
    local call = Calls[tonumber(data.id) or 0]
    if not call or call.status == 'closed' then return Res(false, 'call_missing') end
    if call.responder and call.responder.source ~= src then return Res(false, 'call_taken', { name = call.responder.name }) end

    local name = Bridge.GetName(src)
    call.status = 'accepted'
    call.responder = { source = src, name = name }
    NotifyCaller(call, 'accepted', 'cu_accepted', { name = name })
    AddHistory(call.citizenid, 'call', 'EMS call', HKey('h_call', { type = call.type, by = name }), 0, name)
    RefreshEMS()
    return Res(true, 'call_accepted', nil, { call = PublicCall(call) })
end)

CB('closeCall', 'StaffCalls', function(src, data)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    local call = Calls[tonumber(data.id) or 0]
    if not call then return Res(false, 'call_missing') end
    if call.responder and call.responder.source ~= src and not Bridge.GetJob(src).isboss then
        return Res(false, 'call_other_medic')
    end
    CloseCall(call, 'cu_closed_staff')
    return Res(true, 'call_closed')
end)

CB('respondAppointment', 'StaffAppointments', function(src, data)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    local status = data.status
    if status ~= 'accepted' and status ~= 'declined' and status ~= 'done' then return Res(false, 'server_error') end
    local row = MySQL.single.await(('SELECT * FROM `%s` WHERE id = ?'):format(T.Appointments), { tonumber(data.id) or 0 })
    if not row then return Res(false, 'appt_missing') end

    local name = Bridge.GetName(src)
    local resp = Clean(data.response, 120)
    MySQL.update.await(('UPDATE `%s` SET status = ?, doctor = ?, doctor_cid = ?, response = ? WHERE id = ?'):format(T.Appointments), {
        status, name, Bridge.GetIdentifier(src), resp, row.id
    })

    local target = Bridge.GetSourceByIdentifier(row.citizenid)
    if target then
        Notify(target, 'n_appt_' .. status, 'n_appt_body', { reason = row.reason, resp = resp, doctor = name })
    end
    if status == 'done' then
        AddHistory(row.citizenid, 'appointment', 'Visit', HKey('h_appt_done', { reason = row.reason, by = name, resp = resp }), 0, name)
    end
    return Res(true, 'appt_' .. status)
end)

CB('getPatientFile', 'PatientFile', function(src, data)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    local id = Clean(data.citizenid, 60)
    local info = { citizenid = id }
    local target = Bridge.GetSourceByIdentifier(id)
    if target then
        info.name = Bridge.GetName(target)
        info.bloodtype = Bridge.GetMeta(target, Config.MetaKeys.BloodType)
        info.phone = Bridge.GetPhone(target)
        if F('Insurance') then info.insurance = Gov.Call(I.GetInsurance, target) end
        info.injuries = Gov.Call(I.GetInjuries, target)
    end
    if F('Bills') then info.debt = Gov.Call(I.GetDebtByIdentifier, id) end
    return {
        ok = true,
        patient = info,
        medical = F('MedicalID') and GetMedical(id) or {},
        history = F('History') and (Gov.Call(I.GetHistory, id, 15) or {}) or {},
    }
end)

CB('addPatientNote', 'PatientNotes', function(src, data)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    local note = Clean(data.note, 300)
    if note == '' then return Res(false, 'note_empty') end
    AddHistory(Clean(data.citizenid, 60), 'note', 'Medical note', note, 0, Bridge.GetName(src))
    return Res(true, 'note_added')
end)

CB('toggleDuty', 'StaffPanel', function(src)
    if not IsEMS(src) then return Res(false, 'not_ems') end
    Gov.Call(Integrations.ToggleDuty, 'Health', src)
    return Res(true)
end)

for _, ev in ipairs(C.ReviveEvents or {}) do
    AddEventHandler(ev, function(patientSrc)
        local call = GetOpenCall(tonumber(patientSrc) or -1)
        if call then CloseCall(call, 'cu_revived') end
    end)
end

AddEventHandler('playerDropped', function()
    local src = source
    local call = GetOpenCall(src)
    if call then
        call.source = nil
        CloseCall(call, 'cu_left')
    end
    SOSCooldowns[src] = nil
end)

CreateThread(function()
    while true do
        Wait(60000)
        local limit = os.time() - (C.SOS.ExpireMinutes * 60)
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
            `type` varchar(30) NOT NULL DEFAULT 'other',
            `title` varchar(100) NOT NULL DEFAULT '',
            `details` text,
            `amount` int(11) NOT NULL DEFAULT 0,
            `actor` varchar(100) DEFAULT NULL,
            `created_at` int(11) NOT NULL,
            PRIMARY KEY (`id`),
            KEY `citizenid` (`citizenid`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.HealthHistory))
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `citizenid` varchar(60) NOT NULL,
            `allergies` varchar(255) DEFAULT '',
            `conditions` varchar(255) DEFAULT '',
            `medications` varchar(255) DEFAULT '',
            `contact_name` varchar(80) DEFAULT '',
            `contact_phone` varchar(30) DEFAULT '',
            `notes` text,
            `updated_at` int(11) DEFAULT NULL,
            PRIMARY KEY (`citizenid`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.MedicalID))
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `citizenid` varchar(60) NOT NULL,
            `name` varchar(100) DEFAULT '',
            `phone` varchar(30) DEFAULT '',
            `reason` varchar(80) DEFAULT '',
            `preferred` varchar(80) DEFAULT '',
            `note` varchar(255) DEFAULT '',
            `status` varchar(20) NOT NULL DEFAULT 'pending',
            `doctor` varchar(100) DEFAULT NULL,
            `doctor_cid` varchar(60) DEFAULT NULL,
            `response` varchar(255) DEFAULT NULL,
            `created_at` int(11) NOT NULL,
            PRIMARY KEY (`id`),
            KEY `citizenid` (`citizenid`),
            KEY `status` (`status`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.Appointments))
end)
