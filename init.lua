require "utils"
-----------------------------------------------
-- Reload config on write
-- Started first, so it still works when a module below has an error
-----------------------------------------------
configWatcher = hs.pathwatcher.new(os.getenv("HOME") .. "/.hammerspoon/", reloadConfig):start()

-- require "window" -- use rectangle instead
require "caffeine"
require "dock"
require "ime"
require("hs.ipc")
hs.ipc.cliInstall("/opt/homebrew")
-- require "screenpipe"
require "shortcut"
-- require "volume"

show("Hammerspoon config reloaded")
