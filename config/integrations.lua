-- ===================================================================
--  Integrations (server) / ربط التطبيقات مع سكربتاتك
--  Edit these functions to connect the apps with your own scripts.
--  Every function is optional: return nil and the feature shows as empty.
--  The defaults below work with PixelHealth / PixelPolice / PixelDoj and
--  fall back to the builtin systems when those resources are not running.
-- ===================================================================

Integrations = {}

local function On(res)
    return GetResourceState(res) == 'started'
end

-- Discord / log hook
Integrations.Log = function(app, title, message)
    TriggerEvent('PixelLog:server:CreateLog', app == 'Health' and 'health' or (app == 'Police' and 'police' or 'doj'), title, 'blue', message, false)
end

-- Duty toggle used by the duty switch in every app
-- app = 'Health' | 'Police' | 'DOJ'
Integrations.ToggleDuty = function(app, src)
    if app == 'DOJ' and On('PixelDoj') then
        return exports.PixelDoj:ToggleDuty(src)
    end
    local job = Bridge.GetJob(src)
    local new = not job.onduty
    if not Bridge.SetDuty(src, new) then return job.onduty end
    return new
end

-- ===================================================================
-- Health
-- ===================================================================
Integrations.Health = {}

-- Returns: { active, expire, daysLeft, price, discount, durationDays, treatmentCost, fullCost } or nil
Integrations.Health.GetInsurance = function(src)
    if On('PixelHealth') then return exports.PixelHealth:GetInsuranceInfo(src) end
end

-- Returns: ok, messageKey, args
Integrations.Health.BuyInsurance = function(src)
    if On('PixelHealth') then
        local ok, _, key, args = exports.PixelHealth:BuyInsurance(src)
        return ok, key, args
    end
    return false, 'feature_disabled'
end

-- Returns: { hasDebt, amount, dueText, daysLeft, overdue }
Integrations.Health.GetDebt = function(src)
    if On('PixelHealth') then return exports.PixelHealth:GetDebt(src) end
end

Integrations.Health.GetDebtByIdentifier = function(identifier)
    if On('PixelHealth') then return exports.PixelHealth:GetDebtByCitizenId(identifier) end
end

-- method = 'bank' | 'cash'  -> ok, messageKey, args
Integrations.Health.PayDebt = function(src, method)
    if On('PixelHealth') then
        local ok, _, key, args = exports.PixelHealth:PayDebt(src, method)
        return ok, key, args
    end
    return false, 'feature_disabled'
end

-- Returns: cost, insured
Integrations.Health.GetTreatmentCost = function(src)
    if On('PixelHealth') then return exports.PixelHealth:GetTreatmentCost(src) end
end

-- Returns: free, total
Integrations.Health.GetFreeBeds = function()
    if On('PixelHealth') then return exports.PixelHealth:GetFreeBeds() end
end

-- Returns: { bleeding = 0-4, limbs = { { part = 'LLEG', label = 'Left Leg', severity = 1-4 } } }
Integrations.Health.GetInjuries = function(src)
    if On('PixelHealth') then return exports.PixelHealth:GetInjuries(src) end
end

-- Returns: progress, needed (minutes) for the next duty point
Integrations.Health.GetDutyProgress = function(src)
    if On('PixelHealth') then return exports.PixelHealth:GetDutyProgress(src) end
end

-- Medical history (default: PixelHealth table, otherwise the builtin table)
Integrations.Health.GetHistory = function(identifier, limit)
    if On('PixelHealth') then return exports.PixelHealth:GetHistory(identifier, limit) end
    return HealthBuiltin.GetHistory(identifier, limit)
end

Integrations.Health.AddHistory = function(identifier, kind, title, details, amount, actor)
    if On('PixelHealth') then return exports.PixelHealth:AddHistory(identifier, kind, title, details, amount, actor) end
    return HealthBuiltin.AddHistory(identifier, kind, title, details, amount, actor)
end

-- Used when Config.Health.SOS.ExternalDispatch = 'custom'
Integrations.Health.Dispatch = function(call)
end

-- ===================================================================
-- Police
-- ===================================================================
Integrations.Police = {}

-- Build the citizen security profile from metadata.
-- citizen = { online, source, character, metadata, jobLabel }
Integrations.Police.GetProfile = function(identifier, citizen)
    local m = citizen.metadata or {}
    local keys = Config.MetaKeys
    local record = m[keys.CriminalRecord] or {}
    local recDate
    if type(record) == 'table' and type(record.date) == 'table' and record.date.year then
        recDate = os.time({ year = record.date.year, month = record.date.month or 1, day = record.date.day or 1, hour = 12 })
    end
    local lic = m[keys.Licenses] or {}
    local licenses = {}
    for _, l in ipairs(Config.Police.Licenses) do
        licenses[#licenses + 1] = { key = l.key, has = lic[l.key] == true }
    end
    return {
        servicesStopped = m[keys.StopServices] == true,
        jail = tonumber(m[keys.Jail]) or 0,
        hasRecord = type(record) == 'table' and record.hasRecord == true,
        recordDate = recDate,
        licenses = licenses,
        bloodtype = m[keys.BloodType],
        fingerprint = m.fingerprint,
    }
end

Integrations.Police.CanManageServices = function(src)
    if On('PixelPolice') then return exports.PixelPolice:CanManageServices(src) end
    return Gov.InJobs(src, Config.Police.Jobs, true)
end

-- Returns: ok, messageKey
Integrations.Police.SetServices = function(src, identifier, stop)
    if On('PixelPolice') then return exports.PixelPolice:SetCitizenServices(src, identifier, stop) end
    local target = Bridge.GetSourceByIdentifier(identifier)
    if not target then return false, 'not_online' end
    Bridge.SetMeta(target, Config.MetaKeys.StopServices, stop == true)
    return true, stop and 'services_stopped' or 'services_activated'
end

-- Vehicles of a citizen: { { plate, vehicle, state (0 out / 1 garage / 2 impound), isflagged, reason } }
Integrations.Police.GetVehicles = function(identifier)
    if On('PixelPolice') then return exports.PixelPolice:GetCitizenVehicles(identifier) end
    return PoliceBuiltin.GetVehicles(identifier)
end

-- BOLO (flagged plates). Default: PixelPolice flag system, otherwise the builtin table
Integrations.Police.FlagPlate = function(src, plate, reason)
    if On('PixelPolice') then return exports.PixelPolice:FlagPlate(src, plate, reason) end
    return PoliceBuiltin.FlagPlate(src, plate, reason)
end

Integrations.Police.UnflagPlate = function(src, plate)
    if On('PixelPolice') then return exports.PixelPolice:UnflagPlate(src, plate) end
    return PoliceBuiltin.UnflagPlate(src, plate)
end

Integrations.Police.GetFlaggedPlates = function()
    if On('PixelPolice') then return exports.PixelPolice:GetFlaggedPlates() end
    return PoliceBuiltin.GetFlaggedPlates()
end

Integrations.Police.LookupPlate = function(plate)
    if On('PixelPolice') then return exports.PixelPolice:LookupPlate(plate) end
    return PoliceBuiltin.LookupPlate(plate)
end

-- Used when Config.Police.Report.ExternalDispatch = 'custom'
Integrations.Police.Dispatch = function(call)
end

-- ===================================================================
-- DOJ
-- ===================================================================
Integrations.DOJ = {}

-- Called after a lawyer accepts a case (builtin provider only)
Integrations.DOJ.OnCaseAccepted = function(lawyerSrc, case)
    Bridge.AddItem(lawyerSrc, 'case', 1, {
        caseid = case.id,
        case = case.reason,
        send = case.evidence,
        send_2 = case.evidence2,
        send_3 = case.evidence3,
        name = case.client_name,
    })
end

-- Called after a case is created (builtin provider only)
Integrations.DOJ.OnCaseCreated = function(case, lawyerSrc)
end
