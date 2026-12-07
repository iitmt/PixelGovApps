Bridge = {}

local function Exists(res)
    local s = GetResourceState(res)
    return s ~= 'missing' and s ~= 'unknown'
end

local fw = Config.Framework
if fw == 'auto' then
    if Exists('qbx_core') then fw = 'qbx'
    elseif Exists('qb-core') then fw = 'qb'
    elseif Exists('es_extended') then fw = 'esx'
    end
end
Bridge.Framework = fw

local inv = Config.Inventory
if inv == 'auto' then
    inv = Exists('ox_inventory') and 'ox_inventory' or 'framework'
end
Bridge.Inventory = inv

local QB, ESX
if fw == 'qb' then
    QB = exports['qb-core']:GetCoreObject()
elseif fw == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
elseif fw ~= 'qbx' then
    print('^1[PixelGovApps] No supported framework found (qb-core / qbx_core / es_extended)^0')
end

local function DecodeJSON(v)
    if type(v) == 'table' then return v end
    if type(v) ~= 'string' or v == '' then return {} end
    local ok, r = pcall(json.decode, v)
    return ok and type(r) == 'table' and r or {}
end
Bridge.DecodeJSON = DecodeJSON

local function QBPlayer(src)
    if fw == 'qbx' then return exports.qbx_core:GetPlayer(src) end
    return QB.Functions.GetPlayer(src)
end

local function ESXPlayer(src)
    return ESX.GetPlayerFromId(src)
end

function Bridge.IsLoaded(src)
    if fw == 'esx' then return ESXPlayer(src) ~= nil end
    return QBPlayer(src) ~= nil
end

function Bridge.GetIdentifier(src)
    if fw == 'esx' then
        local x = ESXPlayer(src)
        return x and x.identifier
    end
    local p = QBPlayer(src)
    return p and p.PlayerData.citizenid
end

function Bridge.GetCharacter(src)
    if fw == 'esx' then
        local x = ESXPlayer(src)
        if not x then return nil end
        local first = x.get('firstName') or x.get('firstname') or ''
        local last = x.get('lastName') or x.get('lastname') or ''
        local sex = x.get('sex')
        return {
            firstname = first,
            lastname = last,
            name = (first ~= '' and (first .. ' ' .. last)) or x.getName(),
            birthdate = x.get('dateofbirth'),
            gender = (sex == 'f' or sex == 'F') and 1 or 0,
            nationality = nil,
            phone = x.get('phone_number'),
        }
    end
    local p = QBPlayer(src)
    if not p then return nil end
    local c = p.PlayerData.charinfo or {}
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

function Bridge.GetName(src)
    local c = Bridge.GetCharacter(src)
    return c and c.name or GetPlayerName(src) or 'Unknown'
end

function Bridge.GetJob(src)
    if fw == 'esx' then
        local x = ESXPlayer(src)
        if not x then return nil end
        local j = x.job
        local name, onduty = j.name, true
        if Config.ESX.DutyMode == 'prefix' and name:sub(1, #Config.ESX.OffDutyPrefix) == Config.ESX.OffDutyPrefix then
            name = name:sub(#Config.ESX.OffDutyPrefix + 1)
            onduty = false
        end
        return {
            name = name,
            label = j.label,
            grade = tonumber(j.grade) or 0,
            gradeName = j.grade_label or j.grade_name or '',
            onduty = onduty,
            isboss = j.grade_name == 'boss',
        }
    end
    local p = QBPlayer(src)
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
    if fw == 'esx' then
        local x = ESXPlayer(src)
        if not x then return nil end
        if x.getMeta then return x.getMeta(key) end
        return x.get(key)
    end
    local p = QBPlayer(src)
    return p and p.PlayerData.metadata and p.PlayerData.metadata[key]
end

function Bridge.SetMeta(src, key, value)
    if fw == 'esx' then
        local x = ESXPlayer(src)
        if not x then return false end
        if x.setMeta then x.setMeta(key, value) else x.set(key, value) end
        return true
    elseif fw == 'qbx' then
        exports.qbx_core:SetMetadata(src, key, value)
        return true
    end
    local p = QBPlayer(src)
    if not p then return false end
    p.Functions.SetMetaData(key, value)
    return true
end

function Bridge.GetSourceByIdentifier(identifier)
    if not identifier then return nil end
    if fw == 'esx' then
        local x = ESX.GetPlayerFromIdentifier(identifier)
        return x and x.source
    elseif fw == 'qbx' then
        local p = exports.qbx_core:GetPlayerByCitizenId(identifier)
        return p and p.PlayerData.source
    end
    local p = QB.Functions.GetPlayerByCitizenId(identifier)
    return p and p.PlayerData.source
end

function Bridge.GetPlayers()
    local list = {}
    if fw == 'esx' then
        for _, x in pairs(ESX.GetExtendedPlayers()) do list[#list + 1] = x.source end
    elseif fw == 'qbx' then
        for src in pairs(exports.qbx_core:GetQBPlayers()) do list[#list + 1] = src end
    else
        for src in pairs(QB.Functions.GetQBPlayers()) do list[#list + 1] = src end
    end
    return list
end

function Bridge.SetDuty(src, onduty)
    if fw == 'esx' then
        if Config.ESX.DutyMode ~= 'prefix' then return false end
        local x = ESXPlayer(src)
        if not x then return false end
        local job = Bridge.GetJob(src)
        local target = onduty and job.name or (Config.ESX.OffDutyPrefix .. job.name)
        x.setJob(target, job.grade)
        return true
    elseif fw == 'qbx' then
        exports.qbx_core:SetJobDuty(src, onduty)
        return true
    end
    local p = QBPlayer(src)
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
    if fw == 'esx' then
        local x = ESXPlayer(src)
        if not x then return false end
        x.addInventoryItem(item, count or 1)
        return true
    end
    local p = QBPlayer(src)
    if not p then return false end
    local ok = p.Functions.AddItem(item, count or 1, false, meta)
    if ok and QB then
        TriggerClientEvent('inventory:client:ItemBox', src, QB.Shared.Items[item], 'add', count or 1)
    end
    return ok
end

function Bridge.Notify(src, msg, nType)
    if fw == 'esx' then
        TriggerClientEvent('esx:showNotification', src, msg)
    elseif fw == 'qbx' then
        TriggerClientEvent('ox_lib:notify', src, { description = msg, type = nType or 'inform' })
    else
        TriggerClientEvent('QBCore:Notify', src, msg, nType or 'primary', 5000)
    end
end

local function QBOffline(identifier)
    local row = MySQL.single.await('SELECT charinfo, metadata, job FROM players WHERE citizenid = ?', { identifier })
    if not row then return nil end
    local c = DecodeJSON(row.charinfo)
    return {
        character = {
            firstname = c.firstname or '',
            lastname = c.lastname or '',
            name = (c.firstname or '') .. ' ' .. (c.lastname or ''),
            birthdate = c.birthdate,
            gender = tonumber(c.gender) or 0,
            nationality = c.nationality,
            phone = c.phone,
        },
        metadata = DecodeJSON(row.metadata),
        jobLabel = DecodeJSON(row.job).label,
    }
end

local function ESXOffline(identifier)
    local row = MySQL.single.await('SELECT * FROM users WHERE identifier = ?', { identifier })
    if not row then return nil end
    return {
        character = {
            firstname = row.firstname or '',
            lastname = row.lastname or '',
            name = (row.firstname or '') .. ' ' .. (row.lastname or ''),
            birthdate = row.dateofbirth,
            gender = (row.sex == 'f' or row.sex == 'F') and 1 or 0,
            phone = row.phone_number,
        },
        metadata = DecodeJSON(row.metadata),
        jobLabel = row.job,
    }
end

function Bridge.GetCitizen(identifier)
    local src = Bridge.GetSourceByIdentifier(identifier)
    if src then
        local job = Bridge.GetJob(src)
        local meta = {}
        for _, key in pairs(Config.MetaKeys) do meta[key] = Bridge.GetMeta(src, key) end
        return { online = true, source = src, character = Bridge.GetCharacter(src), metadata = meta, jobLabel = job and job.label }
    end
    local data = fw == 'esx' and ESXOffline(identifier) or QBOffline(identifier)
    if data then data.online = false end
    return data
end

function Bridge.CitizenExists(identifier)
    if fw == 'esx' then
        return MySQL.scalar.await('SELECT 1 FROM users WHERE identifier = ?', { identifier }) ~= nil
    end
    return MySQL.scalar.await('SELECT 1 FROM players WHERE citizenid = ?', { identifier }) ~= nil
end

function Bridge.SearchCitizens(query, limit)
    local like = '%' .. query:gsub('[%%_]', '') .. '%'
    local rows
    if fw == 'esx' then
        rows = MySQL.query.await([[
            SELECT identifier AS id, firstname, lastname, dateofbirth AS birthdate FROM users
            WHERE identifier = ? OR CONCAT(firstname, ' ', lastname) LIKE ? LIMIT ?
        ]], { query, like, limit or 12 })
    else
        rows = MySQL.query.await([[
            SELECT citizenid AS id,
                   JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.firstname')) AS firstname,
                   JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.lastname')) AS lastname,
                   JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.birthdate')) AS birthdate
            FROM players
            WHERE citizenid = ? OR CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.firstname')), ' ', JSON_UNQUOTE(JSON_EXTRACT(charinfo, '$.lastname'))) LIKE ?
            LIMIT ?
        ]], { query, like, limit or 12 })
    end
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

local function ModelName(v)
    if type(v) == 'string' and v:sub(1, 1) == '{' then
        local d = DecodeJSON(v)
        return d.model and tostring(d.model) or ''
    end
    return v
end

function Bridge.GetVehicles(identifier)
    local rows
    if fw == 'esx' then
        rows = MySQL.query.await('SELECT plate, vehicle, stored FROM owned_vehicles WHERE owner = ? LIMIT 30', { identifier })
        for _, r in ipairs(rows or {}) do
            r.vehicle = ModelName(r.vehicle)
            r.state = tonumber(r.stored) == 1 and 1 or 0
        end
    else
        rows = MySQL.query.await('SELECT plate, vehicle, state FROM player_vehicles WHERE citizenid = ? LIMIT 30', { identifier })
    end
    return rows or {}
end

function Bridge.FindVehicle(plate)
    local norm = tostring(plate or ''):upper():gsub('%s+', '')
    local row
    if fw == 'esx' then
        row = MySQL.single.await([[
            SELECT v.plate, v.vehicle, v.stored, v.owner AS owner_cid, CONCAT(u.firstname, ' ', u.lastname) AS owner_name
            FROM owned_vehicles v LEFT JOIN users u ON u.identifier = v.owner
            WHERE REPLACE(UPPER(v.plate), ' ', '') = ? LIMIT 1
        ]], { norm })
        if row then
            row.vehicle = ModelName(row.vehicle)
            row.state = tonumber(row.stored) == 1 and 1 or 0
        end
    else
        row = MySQL.single.await([[
            SELECT v.plate, v.vehicle, v.state, v.citizenid AS owner_cid,
                   CONCAT(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, '$.firstname')), ' ', JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, '$.lastname'))) AS owner_name
            FROM player_vehicles v LEFT JOIN players p ON p.citizenid = v.citizenid
            WHERE REPLACE(UPPER(v.plate), ' ', '') = ? LIMIT 1
        ]], { norm })
    end
    return row
end

function Bridge.GetPhone(src)
    if GetResourceState('lb-phone') == 'started' then
        local ok, number = pcall(function() return exports['lb-phone']:GetEquippedPhoneNumber(src) end)
        if ok and number then return number end
    end
    local c = Bridge.GetCharacter(src)
    return c and c.phone or nil
end

AddEventHandler('onResourceStart', function(res)
    if res == GetCurrentResourceName() then
        print(('^2[PixelGovApps] Framework: %s | Inventory: %s^0'):format(tostring(fw), tostring(inv)))
    end
end)
