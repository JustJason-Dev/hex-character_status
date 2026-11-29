fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'JustJason Designs'
description 'Set and read nearby player character statuses using ox_target'
version '1.1.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js'
}

shared_script 'config.lua'
client_script 'client.lua'
server_script 'server.lua'

dependency 'ox_target'
