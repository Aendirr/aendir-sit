fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'aendir-sit'
author 'Aendir Development'
version '1.0.0'
description 'Sit on benches and chairs with ox_target, one seat per person'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'locales/*.lua',
    'shared/locale.lua',
}

client_scripts {
    'client/seat.lua',
    'client/main.lua',
    'client/spots.lua',
    'client/rows.lua',
    'client/debug.lua',
}
server_scripts {
    'server/main.lua',
    'server/rows.lua',
}

dependencies {
    'ox_lib',
    'ox_target',
}
