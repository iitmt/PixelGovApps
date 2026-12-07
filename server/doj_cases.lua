CaseBuiltin = {}

local C = Config.DOJ
local T = Config.Tables
local Clean = Gov.Clean
local Cooldowns = {}

local function Cooldown(src, key, sec)
    Cooldowns[src] = Cooldowns[src] or {}
    local now = os.time()
    if Cooldowns[src][key] and now < Cooldowns[src][key] then return false end
    Cooldowns[src][key] = now + sec
    return true
end

local function IsLawyer(src, needDuty)
    return (Gov.InJobs(src, C.Jobs, needDuty))
end

local function NotifyCitizen(identifier, payload)
    local src = Bridge.GetSourceByIdentifier(identifier)
    if src then
        TriggerClientEvent('PixelDoj:client:caseUpdate', src, payload)
    end
    return src
end

function CaseBuiltin.GetLawyers(onlyDuty)
    local list = {}
    for _, src in ipairs(Bridge.GetPlayers()) do
        local ok, job = Gov.InJobs(src, C.Jobs, onlyDuty)
        if ok then
            list[#list + 1] = {
                id = src,
                citizenid = Bridge.GetIdentifier(src),
                name = Bridge.GetName(src),
                phone = Bridge.GetPhone(src),
                grade = job.gradeName,
                onduty = job.onduty,
            }
        end
    end
    return list
end

function CaseBuiltin.GetCase(id)
    return MySQL.single.await(('SELECT * FROM `%s` WHERE id = ?'):format(T.Cases), { tonumber(id) or 0 })
end

function CaseBuiltin.CreateCase(src, lawyerSrc, reason, ev1, ev2, ev3, category)
    if not Cooldown(src, 'case', C.CaseCooldown) then return false, 'case_wait' end
    reason = Clean(reason, 500)
    if reason == '' then return false, 'case_reason' end
    local id = Bridge.GetIdentifier(src)

    local active = MySQL.scalar.await(("SELECT COUNT(*) FROM `%s` WHERE client_cid = ? AND status IN ('pending','accepted')"):format(T.Cases), { id }) or 0
    if active >= C.MaxActiveCases then return false, 'case_limit' end

    local lawyerId, lawyerName
    if lawyerSrc then
        lawyerSrc = tonumber(lawyerSrc)
        if not lawyerSrc or not IsLawyer(lawyerSrc) then return false, 'lawyer_missing' end
        if lawyerSrc == src then return false, 'self_case' end
        lawyerId, lawyerName = Bridge.GetIdentifier(lawyerSrc), Bridge.GetName(lawyerSrc)
    end

    local clientName = Bridge.GetName(src)
    local newId = MySQL.insert.await(([[
        INSERT INTO `%s` (client_cid, client_name, client_phone, lawyer_cid, lawyer_name, category, reason, evidence, evidence2, evidence3, status, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pending', ?, ?)
    ]]):format(T.Cases), {
        id, clientName, Bridge.GetPhone(src) or '', lawyerId, lawyerName, Clean(category or 'other', 20),
        reason, Clean(ev1, 300), Clean(ev2, 300), Clean(ev3, 300), os.time(), os.time(),
    })

    local payload = { id = newId, client = clientName }
    if lawyerSrc then
        TriggerClientEvent('PixelDoj:client:newCase', lawyerSrc, payload)
    else
        for _, l in ipairs(CaseBuiltin.GetLawyers(true)) do
            TriggerClientEvent('PixelDoj:client:newCase', l.id, payload)
        end
    end
    Gov.Call(Integrations.DOJ.OnCaseCreated, CaseBuiltin.GetCase(newId), lawyerSrc)
    Gov.Log('DOJ', 'New case #' .. newId, '**' .. clientName .. '** -> ' .. (lawyerName or 'Any') .. '\n' .. reason)
    return true, 'case_sent', newId
end

function CaseBuiltin.AcceptCase(src, caseId)
    if not IsLawyer(src) then return false, 'not_lawyer' end
    local case = CaseBuiltin.GetCase(caseId)
    local me = Bridge.GetIdentifier(src)
    if not case or case.status ~= 'pending' then return false, 'case_missing' end
    if case.lawyer_cid and case.lawyer_cid ~= me then return false, 'case_other' end
    if case.client_cid == me then return false, 'self_case' end

    local name = Bridge.GetName(src)
    local changed = MySQL.update.await(("UPDATE `%s` SET status = 'accepted', lawyer_cid = ?, lawyer_name = ?, updated_at = ? WHERE id = ? AND status = 'pending'"):format(T.Cases), {
        me, name, os.time(), case.id
    })
    if (changed or 0) == 0 then return false, 'case_missing' end
    Gov.Call(Integrations.DOJ.OnCaseAccepted, src, case)
    NotifyCitizen(case.client_cid, { id = case.id, status = 'accepted', lawyer = name })
    Gov.Log('DOJ', 'Case accepted #' .. case.id, '**' .. name .. '** accepted case of **' .. case.client_name .. '**')
    return true, 'case_accepted'
end

function CaseBuiltin.RejectCase(src, caseId)
    if not IsLawyer(src) then return false, 'not_lawyer' end
    local case = CaseBuiltin.GetCase(caseId)
    local me = Bridge.GetIdentifier(src)
    if not case or case.status ~= 'pending' then return false, 'case_missing' end
    if case.lawyer_cid and case.lawyer_cid ~= me then return false, 'case_other' end
    if case.lawyer_cid then
        MySQL.update.await(("UPDATE `%s` SET status = 'rejected', updated_at = ? WHERE id = ?"):format(T.Cases), { os.time(), case.id })
        NotifyCitizen(case.client_cid, { id = case.id, status = 'rejected', lawyer = Bridge.GetName(src) })
    end
    return true, 'case_rejected'
end

function CaseBuiltin.CloseCase(src, caseId, verdict)
    if not IsLawyer(src) then return false, 'not_lawyer' end
    local case = CaseBuiltin.GetCase(caseId)
    if not case or case.status ~= 'accepted' then return false, 'case_missing' end
    if case.lawyer_cid ~= Bridge.GetIdentifier(src) and not Bridge.GetJob(src).isboss then return false, 'case_other' end
    verdict = Clean(verdict, 300)
    MySQL.update.await(("UPDATE `%s` SET status = 'closed', verdict = ?, updated_at = ? WHERE id = ?"):format(T.Cases), { verdict, os.time(), case.id })
    NotifyCitizen(case.client_cid, { id = case.id, status = 'closed', lawyer = Bridge.GetName(src), verdict = verdict })
    return true, 'case_closed'
end

function CaseBuiltin.CancelCase(src, caseId)
    local changed = MySQL.update.await(("UPDATE `%s` SET status = 'cancelled', updated_at = ? WHERE id = ? AND client_cid = ? AND status = 'pending'"):format(T.Cases), {
        os.time(), tonumber(caseId) or 0, Bridge.GetIdentifier(src)
    })
    if (changed or 0) == 0 then return false, 'case_cant_cancel' end
    return true, 'case_cancelled'
end

function CaseBuiltin.AddNote(src, caseId, note)
    local case = CaseBuiltin.GetCase(caseId)
    if not case or (case.status ~= 'accepted' and case.status ~= 'pending') then return false, 'case_missing' end
    local me = Bridge.GetIdentifier(src)
    if case.client_cid ~= me and case.lawyer_cid ~= me then return false, 'case_other' end
    note = Clean(note, 400)
    if note == '' then return false, 'note_empty' end
    if not Cooldown(src, 'note', 3) then return false, 'case_wait' end
    local name = Bridge.GetName(src)
    MySQL.insert.await(('INSERT INTO `%s` (case_id, author_cid, author_name, note, created_at) VALUES (?, ?, ?, ?, ?)'):format(T.CaseNotes), {
        case.id, me, name, note, os.time()
    })
    MySQL.update.await(('UPDATE `%s` SET updated_at = ? WHERE id = ?'):format(T.Cases), { os.time(), case.id })
    local other = case.client_cid == me and case.lawyer_cid or case.client_cid
    if other then NotifyCitizen(other, { id = case.id, status = 'note', author = name }) end
    return true, 'note_added'
end

function CaseBuiltin.GetNotes(caseId)
    return MySQL.query.await(('SELECT author_cid, author_name, note, created_at FROM `%s` WHERE case_id = ? ORDER BY id ASC'):format(T.CaseNotes), { tonumber(caseId) or 0 }) or {}
end

function CaseBuiltin.GetClientCases(identifier)
    return MySQL.query.await(('SELECT * FROM `%s` WHERE client_cid = ? ORDER BY id DESC LIMIT 20'):format(T.Cases), { identifier }) or {}
end

function CaseBuiltin.GetLawyerCases(identifier)
    return MySQL.query.await(([[
        SELECT * FROM `%s`
        WHERE (status = 'pending' AND (lawyer_cid IS NULL OR lawyer_cid = ?))
           OR (lawyer_cid = ? AND status IN ('accepted','closed'))
        ORDER BY FIELD(status, 'pending', 'accepted', 'closed'), updated_at DESC LIMIT 40
    ]]):format(T.Cases), { identifier, identifier }) or {}
end

AddEventHandler('playerDropped', function()
    Cooldowns[source] = nil
end)

MySQL.ready(function()
    if not C.Enabled then return end
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `client_cid` varchar(60) NOT NULL,
            `client_name` varchar(100) DEFAULT '',
            `client_phone` varchar(30) DEFAULT '',
            `lawyer_cid` varchar(60) DEFAULT NULL,
            `lawyer_name` varchar(100) DEFAULT NULL,
            `category` varchar(20) DEFAULT 'other',
            `reason` text,
            `evidence` varchar(300) DEFAULT '',
            `evidence2` varchar(300) DEFAULT '',
            `evidence3` varchar(300) DEFAULT '',
            `status` varchar(20) NOT NULL DEFAULT 'pending',
            `verdict` varchar(300) DEFAULT NULL,
            `created_at` int(11) NOT NULL,
            `updated_at` int(11) NOT NULL,
            PRIMARY KEY (`id`),
            KEY `client_cid` (`client_cid`),
            KEY `lawyer_cid` (`lawyer_cid`),
            KEY `status` (`status`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.Cases))
    MySQL.query.await(([[
        CREATE TABLE IF NOT EXISTS `%s` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `case_id` int(11) NOT NULL,
            `author_cid` varchar(60) NOT NULL,
            `author_name` varchar(100) DEFAULT '',
            `note` text,
            `created_at` int(11) NOT NULL,
            PRIMARY KEY (`id`),
            KEY `case_id` (`case_id`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]]):format(T.CaseNotes))
end)
