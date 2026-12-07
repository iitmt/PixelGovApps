local C = Config.Health
if not C.Enabled then return end

local APP = 'Health'
local P = 'health'

Gov.RegisterApp(APP, 'health', P, {
    'getHistory', 'cancelSOS', 'buyInsurance', 'payDebt', 'saveMedical',
    'bookAppointment', 'cancelAppointment', 'getStaff', 'closeCall',
    'respondAppointment', 'getPatientFile', 'addPatientNote',
})

local function HealthStatus()
    if not C.Features.HealthStatus then return nil end
    local ok, status = pcall(ClientIntegrations.GetHealthStatus)
    if not ok or type(status) ~= 'table' then return nil end
    if not C.Features.BodyMap then status.injuries = {} end
    return status
end

Gov.NUI(P, 'getData', function(_, cb)
    Gov.ServerCall('health:getData', {}, function(res)
        res.health = HealthStatus()
        res.street = Gov.GetStreet()
        cb(res)
    end)
end)

Gov.NUI(P, 'getHealth', function(_, cb)
    cb(HealthStatus() or {})
end)

Gov.NUI(P, 'sendSOS', function(data, cb)
    data = data or {}
    data.street = Gov.GetStreet()
    Gov.ServerCall('health:sendSOS', data, cb)
end)

Gov.NUI(P, 'acceptCall', function(data, cb)
    Gov.ServerCall('health:acceptCall', data, function(res)
        if res.ok and res.call then
            Gov.AddCallBlip(APP, res.call, C.SOS.Blip, '#' .. res.call.id .. ' - ' .. Gov.LabelById(C.EmergencyTypes, res.call.type))
        end
        cb(res)
    end)
end)

Gov.NUI(P, 'toggleDuty', function(_, cb)
    Gov.ServerCall('health:toggleDuty', {}, function(res)
        SetTimeout(700, function()
            Gov.SendApp(APP, 'refreshEMS')
            Gov.SendApp(APP, 'refresh')
        end)
        cb(res)
    end)
end)

Gov.NUI(P, 'callEMS', function(_, cb)
    if C.PhoneCompany and Gov.PhoneReady() then
        exports['lb-phone']:CreateCall({ company = C.PhoneCompany, videoCall = false, hideNumber = false })
    end
    cb({ ok = true })
end)

RegisterNetEvent('PixelGovApps:health:newCall', function(call)
    Gov.Notify(APP, Gov.T(APP, 'n_new_call_t', { id = call.id }), Gov.T(APP, 'n_new_call', { type = Gov.LabelById(C.EmergencyTypes, call.type), street = call.street or '' }))
    PlaySoundFrontend(-1, 'Event_Start_Text', 'GTAO_FM_Events_Soundset', true)
    Gov.SendApp(APP, 'newCall', call)
end)

RegisterNetEvent('PixelGovApps:health:callUpdate', function(data)
    Gov.Notify(APP, Gov.T(APP, 'app_name'), Gov.T(APP, data.key, data.args))
    if data.status == 'accepted' then PlaySoundFrontend(-1, 'Text_Arrive_Tone', 'Phone_SoundSet_Default', true) end
    Gov.SendApp(APP, 'callUpdate', data)
end)

RegisterNetEvent('PixelGovApps:health:removeBlip', function(id)
    Gov.RemoveCallBlip(APP, id)
end)

RegisterNetEvent('PixelGovApps:health:refreshStaff', function()
    Gov.SendApp(APP, 'refreshEMS')
end)

RegisterNetEvent('PixelGovApps:health:notify', function(titleKey, contentKey, args)
    args = args or {}
    if args.reason then args.reason = Gov.LabelById(C.AppointmentReasons, args.reason) end
    if args.resp ~= nil then args.resp = args.resp ~= '' and (' - ' .. args.resp) or '' end
    Gov.Notify(APP, Gov.T(APP, titleKey, args), Gov.T(APP, contentKey, args))
    Gov.SendApp(APP, 'refresh')
    Gov.SendApp(APP, 'refreshEMS')
end)
