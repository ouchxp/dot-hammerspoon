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

-- the point just above the edge, or nil when the pointer is not at a blocked edge
local function aboveEdge(point)
    local f = screenAt(point.x, point.y)
    if not f or f == primary then return nil end

    local bottom = f.y + f.h
    -- leave the edge open where another screen sits directly below
    if point.y <= bottom - GAP or screenAt(point.x, bottom + 1) then return nil end

    return { x = point.x, y = bottom - GAP }
end

local function stopAtBottomEdge(event)
    local fixed = aboveEdge(event:location())
    if not fixed then return false end

    -- events can arrive late, so move the pointer only if it is still at the edge
    local target = aboveEdge(hs.mouse.absolutePosition())
    if not target then
        event:location(fixed)
        return false
    end

    -- setting hs.mouse.absolutePosition would freeze the mouse for 250 ms (Hammerspoon issue 3332),
    -- so replace this event with one that moves the pointer
    event:copy():location(target):post()
    return true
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
