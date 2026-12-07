Gov = {}

local Callbacks = {}
local Throttle = {}

function Gov.Callback(name, fn)
    Callbacks[name] = fn
end

function Gov.Res(ok, key, args, extra)
    local r = extra or {}
    r.ok = ok
    r.key = key
    r.args = args
    return r
end

function Gov.Clean(str, max)
    str = tostring(str or '')
    str = str:gsub('[<>]', ''):gsub('^%s+', ''):gsub('%s+$', '')
    max = max or 200
    if #str > max then str = str:sub(1, max) end
    return str
end

function Gov.HKey(key, args)
    return '@' .. key .. json.encode(args or {})
end

function Gov.Started(res)
    return GetResourceState(res) == 'started'
end

function Gov.LabelAr(l)
    return type(l) == 'table' and (l.ar or l.en) or tostring(l or '')
end

function Gov.Feature(app, key)
    local cfg = Config[app]
    return cfg and cfg.Enabled and cfg.Features and cfg.Features[key] == true or false
end

function Gov.Features(app)
    local out = {}
    for k, v in pairs(Config[app].Features or {}) do out[k] = v == true end
    return out
end

function Gov.InJobs(src, jobs, needDuty)
    local job = Bridge.GetJob(src)
    if not job or not jobs[job.name] then return false end
    if needDuty and not job.onduty then return false end
    return true, job
end

function Gov.OnDuty(jobs)
    local list = {}
    for _, src in ipairs(Bridge.GetPlayers()) do
        local ok, job = Gov.InJobs(src, jobs, true)
        if ok then
            list[#list + 1] = {
                source = src,
                name = Bridge.GetName(src),
                job = job.name,
                jobLabel = job.label,
                grade = job.gradeName,
                callsign = Bridge.GetMeta(src, Config.MetaKeys.Callsign),
            }
        end
    end
    return list
end

function Gov.Plain(list)
    local out = {}
    for i, v in ipairs(list or {}) do
        local item = {}
        for k, val in pairs(v) do
            if type(val) == 'vector3' or type(val) == 'vector4' then
                item[k] = { x = val.x, y = val.y, z = val.z }
            else
                item[k] = val
            end
        end
        out[i] = item
    end
    return out
end

function Gov.TypeById(list, id)
    for _, t in ipairs(list) do
        if t.id == id then return t end
    end
    return list[#list]
end

function Gov.Log(app, title, message)
    if Integrations and Integrations.Log then
        pcall(Integrations.Log, app, title, message)
    end
end

function Gov.Call(fn, ...)
    if type(fn) ~= 'function' then return nil end
    local ok, a, b, c, d = pcall(fn, ...)
    if not ok then
        print('^1[PixelGovApps] integration error: ' .. tostring(a) .. '^0')
        return nil
    end
    return a, b, c, d
end

RegisterNetEvent('PixelGovApps:server:cb', function(name, reqId, data)
    local src = source
    local now = GetGameTimer()
    local t = Throttle[src]
    if not t or now - t.start > 2000 then
        t = { start = now, count = 0 }
        Throttle[src] = t
    end
    t.count = t.count + 1
    if t.count > 25 then
        return TriggerClientEvent('PixelGovApps:client:cb', src, reqId, Gov.Res(false, 'server_error'))
    end

    local fn = Callbacks[name]
    if not fn or not Bridge.IsLoaded(src) then
        return TriggerClientEvent('PixelGovApps:client:cb', src, reqId, Gov.Res(false, fn and 'no_player' or 'server_error'))
    end

    local ok, res = pcall(fn, src, type(data) == 'table' and data or {})
    if not ok then
        print('^1[PixelGovApps] ' .. tostring(name) .. ' error: ' .. tostring(res) .. '^0')
        res = Gov.Res(false, 'server_error')
    end
    TriggerClientEvent('PixelGovApps:client:cb', src, reqId, res or Gov.Res(false, 'server_error'))
end)

AddEventHandler('playerDropped', function()
    Throttle[source] = nil
end)
