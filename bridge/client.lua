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
