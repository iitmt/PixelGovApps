local C = Config.DOJ
local F = function(key) return Gov.Feature('DOJ', key) end
local Res = Gov.Res

local function Provider()
    local p = C.CaseProvider
    if p == 'PixelDoj' or (p == 'auto' and Gov.Started('PixelDoj')) then
        return setmetatable({}, {
            __index = function(_, fn)
                return function(...) return exports.PixelDoj[fn](exports.PixelDoj, ...) end
            end,
        })
    end
    return CaseBuiltin
end

local function IsLawyer(src)
    return (Gov.InJobs(src, C.Jobs, false))
end

local function PublicCase(c, viewer)
    if not c then return nil end
    return {
        id = c.id,
        client = c.client_name,
        clientCid = c.client_cid,
        clientPhone = c.client_phone,
        lawyer = c.lawyer_name,
        lawyerCid = c.lawyer_cid,
        category = c.category or 'other',
        reason = c.reason,
        evidence = { c.evidence or '', c.evidence2 or '', c.evidence3 or '' },
        status = c.status,
        verdict = c.verdict,
        created = c.created_at,
        updated = c.updated_at,
    }
end

local function PublicList(rows, viewer)
    local list = {}
    for _, c in ipairs(rows or {}) do list[#list + 1] = PublicCase(c, viewer) end
    return list
end

local function Lawyers(src)
    local list = {}
    for _, l in ipairs(Provider().GetLawyers(C.ListOnlyOnDuty) or {}) do
        list[#list + 1] = {
            id = l.id,
            name = l.name,
            phone = F('CallLawyer') and l.phone ~= 'No Phone' and l.phone or nil,
            grade = l.grade,
            onduty = l.onduty,
            me = l.id == src,
        }
    end
    table.sort(list, function(a, b)
        if a.onduty ~= b.onduty then return a.onduty end
        return a.name < b.name
    end)
    return list
end

local Places = Gov.Plain(C.Places)

local function CB(name, feature, fn)
    Gov.Callback('doj:' .. name, function(src, data)
        if not C.Enabled then return Res(false, 'feature_disabled') end
        if feature and not F(feature) then return Res(false, 'feature_disabled') end
        return fn(src, data)
    end)
end

CB('getData', nil, function(src)
    local id = Bridge.GetIdentifier(src)
    local lawyers = F('Lawyers') and Lawyers(src) or {}
    local onDuty = 0
    for _, l in ipairs(lawyers) do
        if l.onduty then onDuty = onDuty + 1 end
    end
    local isLawyer = IsLawyer(src) and F('StaffPanel')
    local job = Bridge.GetJob(src)
    local lic = Bridge.GetMeta(src, Config.MetaKeys.Licenses) or {}
    return {
        ok = true,
        features = Gov.Features('DOJ'),
        player = { name = Bridge.GetName(src), citizenid = id, phone = Bridge.GetPhone(src) },
        servicesStopped = Bridge.GetMeta(src, Config.MetaKeys.StopServices) == true,
        hasLawLicense = C.LawLicenseKey and lic[C.LawLicenseKey] == true or false,
        lawyers = lawyers,
        lawyersOnDuty = onDuty,
        myCases = F('MyCases') and PublicList(Provider().GetClientCases(id), id) or {},
        isStaff = isLawyer,
        onDuty = isLawyer and job.onduty or false,
        job = { label = job.label, grade = job.gradeName },
        config = { categories = C.CaseCategories, places = Places },
    }
end)

CB('fileCase', 'FileCase', function(src, data)
    local valid = false
    for _, c in ipairs(C.CaseCategories) do
        if c.id == data.category then valid = true break end
    end
    if not valid then return Res(false, 'case_category') end
    local lawyer = tonumber(data.lawyer)
    if lawyer == 0 then lawyer = nil end
    local ok, key, id = Provider().CreateCase(src, lawyer, data.reason, data.ev1, data.ev2, data.ev3, data.category)
    return Res(ok == true, key, nil, { id = id })
end)

CB('cancelCase', 'CancelCase', function(src, data)
    local ok, key = Provider().CancelCase(src, data.id)
    return Res(ok == true, key)
end)

CB('getCase', nil, function(src, data)
    local P = Provider()
    local c = P.GetCase(data.id)
    if not c then return Res(false, 'case_missing') end
    local me = Bridge.GetIdentifier(src)
    local isParty = c.client_cid == me or c.lawyer_cid == me
    local lawyer = IsLawyer(src)
    local canSeePending = lawyer and c.status == 'pending' and (not c.lawyer_cid or c.lawyer_cid == me)
    if not isParty and not canSeePending and not (lawyer and Bridge.GetJob(src).isboss) then
        return Res(false, 'case_other')
    end
    return { ok = true, case = PublicCase(c, me), notes = F('CaseNotes') and (P.GetNotes(c.id) or {}) or {}, me = me, features = Gov.Features('DOJ') }
end)

CB('addNote', 'CaseNotes', function(src, data)
    local ok, key = Provider().AddNote(src, data.id, data.note)
    return Res(ok == true, key)
end)

CB('getStaff', 'StaffPanel', function(src)
    if not IsLawyer(src) then return Res(false, 'not_lawyer') end
    local job = Bridge.GetJob(src)
    return {
        ok = true,
        features = Gov.Features('DOJ'),
        onDuty = job.onduty,
        grade = job.gradeName,
        cases = PublicList(Provider().GetLawyerCases(Bridge.GetIdentifier(src))),
        lawyers = F('Colleagues') and Lawyers(src) or {},
    }
end)

CB('acceptCase', 'AcceptCases', function(src, data)
    local ok, key = Provider().AcceptCase(src, data.id)
    return Res(ok == true, key)
end)

CB('rejectCase', 'AcceptCases', function(src, data)
    local ok, key = Provider().RejectCase(src, data.id)
    return Res(ok == true, key)
end)

CB('closeCase', 'CloseCases', function(src, data)
    local ok, key = Provider().CloseCase(src, data.id, data.verdict)
    return Res(ok == true, key)
end)

CB('toggleDuty', 'Duty', function(src)
    if not IsLawyer(src) then return Res(false, 'not_lawyer') end
    local status = Gov.Call(Integrations.ToggleDuty, 'DOJ', src)
    return Res(true, status and 'duty_on' or 'duty_off')
end)
