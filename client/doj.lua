local C = Config.DOJ
if not C.Enabled then return end

local APP = 'DOJ'
local P = 'doj'

Gov.RegisterApp(APP, 'doj', P, {
    'getData', 'fileCase', 'cancelCase', 'getCase', 'addNote',
    'getStaff', 'acceptCase', 'rejectCase', 'closeCase', 'toggleDuty',
})

RegisterNetEvent('PixelDoj:client:newCase', function(data)
    if type(data) ~= 'table' then return end
    Gov.Notify(APP, Gov.T(APP, 'n_new_case_t', { id = data.id }), Gov.T(APP, 'n_new_case', { client = data.client or '' }))
    PlaySoundFrontend(-1, 'Text_Arrive_Tone', 'Phone_SoundSet_Default', true)
    Gov.SendApp(APP, 'refreshOffice')
    Gov.SendApp(APP, 'newCase', data)
end)

RegisterNetEvent('PixelDoj:client:caseUpdate', function(data)
    if type(data) ~= 'table' then return end
    local keys = { accepted = 'n_accepted', rejected = 'n_rejected', closed = 'n_closed', note = 'n_note' }
    if keys[data.status] then
        Gov.Notify(APP, Gov.T(APP, 'app_name'), Gov.T(APP, keys[data.status], { id = data.id, lawyer = data.lawyer or '', author = data.author or '' }))
    end
    Gov.SendApp(APP, 'caseUpdate', data)
    Gov.SendApp(APP, 'refresh')
    Gov.SendApp(APP, 'refreshOffice')
end)

RegisterNetEvent('PixelDoj:client:SetDuty', function()
    Gov.SendApp(APP, 'refreshOffice')
    Gov.SendApp(APP, 'refresh')
end)
