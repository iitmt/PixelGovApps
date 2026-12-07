Bridge = {}

local QBCore = exports['qb-core']:GetCoreObject()
local inv = GetResourceState('ox_inventory') ~= 'missing' and 'ox_inventory' or 'qb'
Bridge.Inventory = inv

local function DecodeJSON(v)
    if type(v) == 'table' then return v end
    if type(v) ~= 'string' or v == '' then return {} end
    local ok, r = pcall(json.decode, v)
    return ok and type(r) == 'table' and r or {}
end
Bridge.DecodeJSON = DecodeJSON

local function GetPlayer(src)
    return QBCore.Functions.GetPlayer(src)
end

local function CharFrom(c)
    c = c or {}
    return {
        firstname = c.firstname or '',
        lastname = c.lastname or '',
        name = (c.firstname or '') .. ' ' .. (c.lastname or ''),
        birthdate = c.birthdate,
        gender = tonumber(c.gender) or 0,
        nationality = c.nationality,
        phone = c.phone,
    }
end

function Bridge.IsLoaded(src)
    return GetPlayer(src) ~= nil
end

function Bridge.GetIdentifier(src)
    local p = GetPlayer(src)
    return p and p.PlayerData.citizenid
end

function Bridge.GetCharacter(src)
    local p = GetPlayer(src)
    return p and CharFrom(p.PlayerData.charinfo)
end

function Bridge.GetName(src)
    local c = Bridge.GetCharacter(src)
    return c and c.name or GetPlayerName(src) or 'Unknown'
end

function Bridge.GetJob(src)
    local p = GetPlayer(src)
    if not p then return nil end
    local j = p.PlayerData.job or {}
    local g = j.grade or {}
    return {
        name = j.name,
        label = j.label,
        grade = tonumber(g.level) or 0,
        gradeName = g.name or '',
        onduty = j.onduty == true,
        isboss = j.isboss == true or g.isboss == true,
    }
end

function Bridge.GetMeta(src, key)
    local p = GetPlayer(src)
    return p and p.PlayerData.metadata and p.PlayerData.metadata[key]
end

function Bridge.SetMeta(src, key, value)
    local p = GetPlayer(src)
    if not p then return false end
    p.Functions.SetMetaData(key, value)
    return true
end

function Bridge.GetSourceByIdentifier(identifier)
    if not identifier then return nil end
    local p = QBCore.Functions.GetPlayerByCitizenId(identifier)
    return p and p.PlayerData.source
end

function Bridge.GetPlayers()
    local list = {}
    for src in pairs(QBCore.Functions.GetQBPlayers()) do list[#list + 1] = src end
    return list
end

function Bridge.SetDuty(src, onduty)
    local p = GetPlayer(src)
    if not p then return false end
    p.Functions.SetJobDuty(onduty)
    TriggerEvent('QBCore:Server:SetDuty', src, onduty)
    TriggerClientEvent('QBCore:Client:SetDuty', src, onduty)
    return true
end

function Bridge.AddItem(src, item, count, meta)
    if inv == 'ox_inventory' then
        return exports.ox_inventory:AddItem(src, item, count or 1, meta) == true
    end
    local p = GetPlayer(src)
    if not p then return false end
    local ok = p.Functions.AddItem(item, count or 1, false, meta)
    if ok then
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[item], 'add', count or 1)
    end
    return ok
end

function Bridge.Notify(src, msg, nType)
    TriggerClientEvent('QBCore:Notify', src, msg, nType or 'primary', 5000)
end

function Bridge.GetCitizen(identifier)
    local src = Bridge.GetSourceByIdentifier(identifier)
    if src then
        local job = Bridge.GetJob(src)
        local meta = {}
        for _, key in pairs(Config.MetaKeys) do meta[key] = Bridge.GetMeta(src, key) end
        return { online = true, source = src, character = Bridge.GetCharacter(src), metadata = meta, jobLabel = job and job.label }
    end
    local row = MySQL.single.await('SELECT charinfo, metadata, job FROM players WHERE citizenid = ?', { identifier })
    if not row then return nil end
    return {
        online = false,
        character = CharFrom(DecodeJSON(row.charinfo)),
        metadata = DecodeJSON(row.metadata),
        jobLabel = DecodeJSON(row.job).label,
    }
end

function Bridge.CitizenExists(identifier)
    return MySQL.scalar.await('SELECT 1 FROM players WHERE citizenid = ?', { identifier }) ~= nil
end

function Bridge.SearchCitizens(query, limit)
    local like = '%' .. query:gsub('[%%_]', '') .. '%'
    local rows = MySQL.query.await([[
        SELECT citizenid AS id,
               JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.firstname')) AS firstname,
               JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.lastname')) AS lastname,
               JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.birthdate')) AS birthdate
        FROM players
        WHERE citizenid = ? OR CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.firstname')), ' ', JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.lastname'))) LIKE ?
        LIMIT ?
    ]], { query, like, limit or 12 })
    local out = {}
    for _, r in ipairs(rows or {}) do
        out[#out + 1] = {
            citizenid = r.id,
            name = (r.firstname or '') .. ' ' .. (r.lastname or ''),
            birthdate = r.birthdate,
            online = Bridge.GetSourceByIdentifier(r.id) ~= nil,
        }
    end
    return out
end

function Bridge.GetVehicles(identifier)
    return MySQL.query.await('SELECT plate, vehicle, state FROM player_vehicles WHERE citizenid = ? LIMIT 30', { identifier }) or {}
end

function Bridge.FindVehicle(plate)
    local norm = tostring(plate or ''):upper():gsub('%s+', '')
    return MySQL.single.await([[
        SELECT v.plate, v.vehicle, v.state, v.citizenid AS owner_cid,
               CONCAT(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, '$.firstname')), ' ', JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, '$.lastname'))) AS owner_name
        FROM player_vehicles v LEFT JOIN players p ON p.citizenid = v.citizenid
        WHERE REPLACE(UPPER(v.plate), ' ', '') = ? LIMIT 1
    ]], { norm })
end

function Bridge.GetPhone(src)
    if GetResourceState('lb-phone') == 'started' then
        local ok, number = pcall(function() return exports['lb-phone']:GetEquippedPhoneNumber(src) end)
        if ok and number then return number end
    end
    local c = Bridge.GetCharacter(src)
    return c and c.phone or nil
end
