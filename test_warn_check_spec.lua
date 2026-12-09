-- "Warn if unsolvable" runs a search of up to WARN_TIME (1 s on a Kobo) after
-- each jump. It used to run before the status line and the board were
-- repainted, so every jump showed up to a second late. It now runs through
-- the screen's schedule (after the repaint, cancelled on close), and is
-- dropped when the pegs change before it runs.
local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"

describe("warn-if-unsolvable check", function()
    local saved = {}
    local queue, ticks, events

    local function stub()
        return setmetatable({}, {
            __index = function(t, k) local s = stub(); rawset(t, k, s); return s end,
            __call  = function(_, a, b) if b ~= nil then return b end return a end,
        })
    end
    local function stubSearcher(name) return function() return stub() end, name end

    local Screen, PegBoard, Puzzles

    setup(function()
        saved.path = package.path
        package.path = DIR .. "common/?.lua;" .. DIR .. "?.lua;" .. package.path
        saved.loaded = {}
        for k, v in pairs(package.loaded) do saved.loaded[k] = v end
        package.loaded["i18n"] = function(s) return s end
        -- ScreenBase: only what the code under test calls.
        local Base = {}
        Base.__index = Base
        function Base:extend(t) t = t or {}; t.__index = t; return setmetatable(t, self) end
        function Base.init() end
        function Base:schedule(_delay, fn)
            local action = function() fn() end
            queue[#queue + 1] = action
            return action
        end
        package.loaded["screen_base"] = Base
        package.loaded["ui/uimanager"] = setmetatable({
            unschedule = function(_, fn)
                for i = #queue, 1, -1 do if queue[i] == fn then table.remove(queue, i) end end
            end,
            tickAfterNext = function(_, fn) ticks[#ticks + 1] = fn end,
        }, { __index = function() return function() end end })
        local searchers = package.searchers or package.loaders
        searchers[#searchers + 1] = stubSearcher
        Screen   = dofile(DIR .. "screen.lua")
        PegBoard = package.loaded[DIR .. "board"]
        Puzzles  = package.loaded[DIR .. "puzzles"]
    end)

    teardown(function()
        local searchers = package.searchers or package.loaders
        for i = #searchers, 1, -1 do
            if searchers[i] == stubSearcher then table.remove(searchers, i) end
        end
        for k in pairs(package.loaded) do
            if saved.loaded[k] == nil then package.loaded[k] = nil end
        end
        for k, v in pairs(saved.loaded) do package.loaded[k] = v end
        package.path = saved.path
    end)

    before_each(function()
        queue, ticks, events = {}, {}, {}
    end)

    local function newScreen(board, state)
        local settings = {}
        local scr = setmetatable({
            board  = board,
            plugin = {
                getSetting  = function(_, k, d) if settings[k] == nil then return d end return settings[k] end,
                saveSetting = function(_, k, v) settings[k] = v end,
                saveState   = function() end,
                loadState   = function() return state end,
            },
        }, { __index = Screen })
        scr.updateStatus = function() events[#events + 1] = "status" end
        return scr
    end

    -- A board of the classic puzzle with its check recorded in `events`.
    local function newBoard()
        local b = PegBoard:new()
        assert.is_true(b:setPuzzle(Puzzles.get("en_classic")))
        local check = b.warnCheck
        b.warnCheck = function(self)
            events[#events + 1] = "check"
            return check(self)
        end
        return b
    end

    local function firstJump(b)
        for m = 1, b.geo.nmoves do
            if b:isLegal(m) then return m end
        end
    end

    it("repaints the jump first, then runs the check from the schedule", function()
        local b = newBoard()
        local scr = newScreen(b)
        assert.is_true(b:jump(firstJump(b)))
        scr:_afterMove()
        assert.are.same({ "status" }, events)
        assert.are.equal(1, #queue)
        queue[1]()
        assert.are.same({ "status", "check" }, events)
        assert.are.equal("yes", b.warn_state)
    end)

    it("shows the warning when the check says no", function()
        local b = newBoard()
        local scr = newScreen(b)
        assert.is_true(b:jump(firstJump(b)))
        scr:_afterMove()
        b.known[package.loaded[DIR .. "geometry"].encode(b.pegs)] = "no"
        queue[1]()
        assert.are.same({ "status", "check", "status" }, events)
        assert.are.equal("no", b.warn_state)
    end)

    it("drops a check whose position has changed, keeps one pending at a time", function()
        local b = newBoard()
        local scr = newScreen(b)
        assert.is_true(b:jump(firstJump(b)))
        scr:_afterMove()
        assert.is_true(b:jump(firstJump(b)))
        scr:_afterMove()
        assert.are.equal(1, #queue)
        local action = queue[1]
        assert.is_true(b:undo())   -- not through the screen: the pegs differ
        action()
        assert.is_nil(b.warn_state)
        for _, e in ipairs(events) do assert.are_not.equal("check", e) end
    end)

    it("runs no check with the option off", function()
        local b = newBoard()
        local scr = newScreen(b)
        scr.plugin:saveSetting("warn_unsolvable", false)
        assert.is_true(b:jump(firstJump(b)))
        scr:_afterMove()
        assert.are.equal(0, #queue)
    end)

    it("checks a restored game through the screen's schedule", function()
        local b = newBoard()
        assert.is_true(b:jump(firstJump(b)))
        local scr = newScreen(nil, b:serialize())
        Screen.init(scr)
        assert.are.equal(0, #ticks)
        assert.are.equal(1, #queue)
        queue[1]()
        assert.are.equal("yes", scr.board.warn_state)
    end)
end)
