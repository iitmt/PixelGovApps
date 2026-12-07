fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'PixelGovApps'
author 'Pixel RP'
description 'Government LB Phone apps: Health, Police, DOJ (QB / QBX / ESX)'
version '1.0.0'

shared_scripts {
    'config/main.lua',
    'config/health.lua',
    'config/police.lua',
    'config/doj.lua',
}

client_scripts {
    'config/client_integrations.lua',
    'bridge/client.lua',
    'locales/client.lua',
    'client/core.lua',
    'client/health.lua',
    'client/police.lua',
    'client/doj.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'bridge/server.lua',
    'server/core.lua',
    'config/integrations.lua',
    'server/health.lua',
    'server/police.lua',
    'server/doj_cases.lua',
    'server/doj.lua',
}

files {
    'html/health/*',
    'html/police/*',
    'html/doj/*',
    'html/vendor/**/*',
}

dependencies {
    'oxmysql',
    'lb-phone',
}

escrow_ignore {
    'config/*.lua',
    'bridge/*.lua',
    'locales/*.lua',
}
