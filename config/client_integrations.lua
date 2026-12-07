-- ===================================================================
--  Integrations (client) / ربط الكلاينت
-- ===================================================================

ClientIntegrations = {}

-- Health status shown in the Health app.
-- Return: { health = 0-100, armor = 0-100, bleeding = 0-4, isDead = bool, onPainkillers = bool,
--           injuries = { { part = 'LLEG', severity = 1-4 } } }
-- Body parts: HEAD NECK SPINE UPPER_BODY LOWER_BODY LARM LHAND LFINGER LLEG LFOOT RARM RHAND RFINGER RLEG RFOOT
ClientIntegrations.GetHealthStatus = function()
    if GetResourceState('PixelHealth') == 'started' then
        local ok, status = pcall(function() return exports.PixelHealth:GetHealthStatus() end)
        if ok and status then return status end
    end
    local ped = PlayerPedId()
    local max = math.max(1, GetEntityMaxHealth(ped) - 100)
    return {
        health = math.max(0, math.floor((GetEntityHealth(ped) - 100) / max * 100)),
        armor = GetPedArmour(ped),
        bleeding = 0,
        injuries = {},
        isDead = IsEntityDead(ped) or IsPedDeadOrDying(ped, true),
    }
end

-- Notification used when lb-phone is not running
ClientIntegrations.Notify = function(title, message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(title .. ': ' .. message)
    EndTextCommandThefeedPostTicker(false, true)
end
