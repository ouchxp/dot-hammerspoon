local abc = "com.apple.keylayout.ABC"

-- app to expected ime config
local app2Ime = {
    iTerm2 = abc,
    Ghostty = abc,
    Orca = abc,
    Code = abc,
    Finder = abc,
    Preview = abc,
    Mail = abc,
    Postman = abc,
    Alfred = abc,
    Calendar = abc,
    Herdr = abc,
    Rex = abc,
    TablePlus = abc,
    ['IntelliJ IDEA'] = abc,
    ['Google Chrome'] = abc,
}

function updateFocusAppInputMethod(appName)
    if app2Ime[appName] ~= nil then
        hs.keycodes.currentSourceID(app2Ime[appName])
    end
end

-- helper hotkey to figure out the app path and name of current focused window
hs.hotkey.bind({'ctrl', 'cmd'}, ".", function()
    hs.alert.show("App name:      "
    .."\""
    ..hs.window.focusedWindow():application():bundleID()
    .."\""
    ..hs.window.focusedWindow():application():name()
    .."\n"
    .."IM source id:  "
    ..hs.keycodes.currentSourceID())
end)

-- Handle cursor focus and application's screen manage.
function applicationWatcher(appName, eventType, appObject)
    if (eventType == hs.application.watcher.activated) then
        updateFocusAppInputMethod(appName)
    end
end

appWatcher = hs.application.watcher.new(applicationWatcher)
appWatcher:start()