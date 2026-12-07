local C = Config.Police
if not C.Enabled then return end

local APP = 'Police'
local P = 'police'

Gov.RegisterApp(APP, 'police', P, {
    'cancelReport', 'getStaff', 'closeCall', 'search', 'getCitizen', 'addRecord', 'deleteRecord',
    'setServices', 'flagPlate', 'unflagPlate', 'lookupPlate', 'getMyRecords',
})

Gov.NUI(P, 'getData', function(_, cb)
    Gov.ServerCall('police:getData', {}, function(res)
        res.street = Gov.GetStreet()
        cb(res)
    end)
end)

Gov.NUI(P, 'sendReport', function(data, cb)
    data = data or {}
    data.street = Gov.GetStreet()
    Gov.ServerCall('police:sendReport', data, cb)
end)

Gov.NUI(P, 'respondCall', function(data, cb)
    Gov.ServerCall('police:respondCall', data, function(res)
        if res.ok and res.call then
            Gov.AddCallBlip(APP, res.call, C.Report.Blip, '911 #' .. res.call.id .. ' - ' .. Gov.LabelById(C.ReportTypes, res.call.type))
        end
        cb(res)
    end)
end)

Gov.NUI(P, 'toggleDuty', function(_, cb)
    Gov.ServerCall('police:toggleDuty', {}, function(res)
        SetTimeout(700, function()
            Gov.SendApp(APP, 'refreshMDT')
            Gov.SendApp(APP, 'refresh')
        end)
        cb(res)
    end)
end)

Gov.NUI(P, 'callPolice', function(_, cb)
    if C.PhoneCompany and Gov.PhoneReady() then
        exports['lb-phone']:CreateCall({ company = C.PhoneCompany, videoCall = false, hideNumber = false })
    end
    cb({ ok = true })
end)

RegisterNetEvent('PixelGovApps:police:newCall', function(call)
    Gov.Notify(APP, Gov.T(APP, 'n_new_call_t', { id = call.id }), Gov.T(APP, 'n_new_call', { type = Gov.LabelById(C.ReportTypes, call.type), street = call.street or '' }))
    PlaySoundFrontend(-1, 'Event_Start_Text', 'GTAO_FM_Events_Soundset', true)
    Gov.SendApp(APP, 'newCall', call)
end)

RegisterNetEvent('PixelGovApps:police:callUpdate', function(data)
    Gov.Notify(APP, Gov.T(APP, 'app_name'), Gov.T(APP, data.key, data.args))
    Gov.SendApp(APP, 'callUpdate', data)
end)

RegisterNetEvent('PixelGovApps:police:removeBlip', function(id)
    Gov.RemoveCallBlip(APP, id)
end)

RegisterNetEvent('PixelGovApps:police:refreshStaff', function()
    Gov.SendApp(APP, 'refreshMDT')
end)

RegisterNetEvent('PixelGovApps:police:notify', function(titleKey, contentKey, args)
    args = args or {}
    if args.type then args.type = Gov.LabelById(C.RecordTypes, args.type) end
    Gov.Notify(APP, Gov.T(APP, titleKey, args), Gov.T(APP, contentKey, args))
    Gov.SendApp(APP, 'refresh')
end)
