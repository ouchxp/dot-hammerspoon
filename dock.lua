-----------------------------------------------
-- Keep the Dock on the primary screen
-- macOS moves the Dock when the pointer is pushed against the bottom edge of another screen,
-- and has no setting to turn that off, so stop the pointer just above that edge
-----------------------------------------------
local GAP = 2

local frames = {}
local primary

local function updateFrames()
    primary = hs.screen.primaryScreen():fullFrame()
    frames = hs.fnutils.imap(hs.screen.allScreens(), function(screen) return screen:fullFrame() end)
end

local function screenAt(x, y)
    for _, f in ipairs(frames) do
        if x >= f.x and x < f.x + f.w and y >= f.y and y < f.y + f.h then return f end
    end
end

local function stopAtBottomEdge(event)
    local point = event:location()
    local f = screenAt(point.x, point.y)
    if not f or f == primary then return false end

    local bottom = f.y + f.h
    -- leave the edge open where another screen sits directly below
    if point.y <= bottom - GAP or screenAt(point.x, bottom + 1) then return false end

    point.y = bottom - GAP
    event:location(point)
    hs.mouse.absolutePosition(point)
    return false
end

updateFrames()

-- dockScreenWatcher and dockTap are global so they are not garbage collected
dockScreenWatcher = hs.screen.watcher.new(updateFrames):start()

local types = hs.eventtap.event.types
dockTap = hs.eventtap.new({
    types.mouseMoved,
    types.leftMouseDragged,
    types.rightMouseDragged,
    types.otherMouseDragged,
}, stopAtBottomEdge):start()
