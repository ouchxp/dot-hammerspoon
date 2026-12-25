local caffeine = hs.menubar.new(true, "caffeine")
function setCaffeineDisplay(state)
    caffeine:setIcon(state and "caffeine-on.pdf" or "caffeine-off.pdf")
end

local function setCaffeine(on)
    hs.caffeinate.set("displayIdle", on)
    -- keeps the Mac running with the lid closed, on AC power only
    hs.caffeinate.set("system", on)
    -- a config reload clears both settings above, so remember the choice
    hs.settings.set("caffeine.on", on)
    setCaffeineDisplay(on)
end

function caffeineClicked()
    setCaffeine(not hs.caffeinate.get("displayIdle"))
end

if caffeine then
    caffeine:setClickCallback(caffeineClicked)
    setCaffeine(hs.settings.get("caffeine.on") == true)
end

local function isLidClosed()
    local out = hs.execute("/usr/sbin/ioreg -r -k AppleClamshellState -d 1")
    return out:find('"AppleClamshellState" = Yes', 1, true) ~= nil
end

local lidClosed = isLidClosed()

-- lidWatcher and lidTimer are global so they are not garbage collected
lidWatcher = hs.screen.watcher.new(function()
    local closed = isLidClosed()
    local justClosed = closed and not lidClosed
    lidClosed = closed
    if justClosed and hs.caffeinate.get("displayIdle") then
        -- wait for macOS to finish rearranging displays, which can wake them
        lidTimer = hs.timer.doAfter(2, function()
            if isLidClosed() then
                hs.execute("/usr/bin/pmset displaysleepnow")
            end
        end)
    end
end):start()
