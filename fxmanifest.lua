fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'jellmol-slings'
description 'Visible weapon carry with sling quickdraw'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config/config.lua',
}

client_scripts {
    'client/props.lua',
    'client/sling.lua',
    'client/sync.lua',
}

server_scripts {
    'server/main.lua',
}

dependencies {
    'ox_lib',
    'ox_inventory',
}
