-- Reads AllTheThings' WoW Forever quest files and prints one line per quest.
--   lua att_quests.lua <file with one path per line> <file with "item ID, tab, name" lines>
-- Their files are Lua source for AllTheThings' own parser, so they're run here
-- with stand-ins for its functions, in an environment that can't touch anything
-- (no files, no os, no require). See quests.py.

local unpack = table.unpack or unpack
local Proxy
local META = {}
local function IsProxy(v) return type(v) == "table" and getmetatable(v) == META end
function Proxy(name) return setmetatable({ __name = name }, META) end
META.__index = function(self, key)
	local child = Proxy(rawget(self, "__name") .. "." .. tostring(key))
	rawset(self, key, child)
	return child
end
local NODE = { __concat = function() return "" end }
local function Node(name, ...) return setmetatable({ __fn = name, ... }, NODE) end
NODE.__call = function(self, ...) return Node(rawget(self, "__fn"), ...) end
META.__call = function(self, ...) return Node(rawget(self, "__name"), ...) end
META.__concat = function() return "" end
META.__tostring = function(self) return rawget(self, "__name") end
for _, op in ipairs({ "__add", "__sub", "__mul", "__div", "__mod", "__unm" }) do META[op] = function() return 0 end end
META.__lt = function() return false end
META.__le = function() return false end
META.__len = function() return 0 end

local roots
local function Environment()
	local env = {
		pairs = pairs, ipairs = ipairs, next = next, type = type, tostring = tostring, tonumber = tonumber,
		select = select, unpack = unpack, setmetatable = setmetatable, rawget = rawget, rawset = rawset,
		math = math, print = function() end,
		string = { format = string.format, sub = string.sub, gsub = string.gsub, find = string.find, lower = string.lower, upper = string.upper, match = string.match, split = function() return {} end },
		table = { insert = table.insert, concat = function() return "" end, sort = function() end, remove = table.remove, unpack = unpack },
	}
	env._G = env
	-- Every ATT function gives back a node holding its arguments; the ones at the
	-- top of a file are what gets walked afterwards.
	return setmetatable(env, { __index = function(self, key)
		local p = Proxy(key)
		rawset(self, key, p)
		return p
	end })
end

-- Some of what's needed only exists as comments: names, an objective's count,
-- and "(QI!)" on an item that only drops for the quest. They're turned into
-- fields first.
local questOnly
local function Prepare(src)
	local function Quote(text) return string.format("%q", (text:gsub("%s+$", ""))) end
	src = src:gsub("(%f[%w_]q%(%d+, {)[ \t]*%-%-[ \t]*([^\r\n]*)", function(head, name)
		return head .. " __title = " .. Quote(name) .. ","
	end)
	src = src:gsub("(%f[%w_]objective%(%d+, {)[ \t]*%-%-[ \t]*0/(%d+)[ \t]*([^\r\n]*)", function(head, count, text)
		return head .. " __count = " .. count .. ", __text = " .. Quote(text) .. ","
	end)
	src = src:gsub("(%f[%w_]qg = %d+,)[ \t]*%-%-[ \t]*([^\r\n]*)", function(head, name)
		return head .. " __giver = " .. Quote(name) .. ","
	end)
	src = src:gsub("(%f[%w_]qgs = {)([ \t\r\n]*%d+,[ \t]*%-%-[ \t]*)([^\r\n]*)", function(head, mid, name)
		return "__giver = " .. Quote(name) .. ", " .. head .. mid .. name
	end)
	src = src:gsub('(%f[%w_]provider = { *"o", *%d+ *},)[ \t]*%-%-[ \t]*([^\r\n]*)', function(head, name)
		return head .. " __object = " .. Quote(name) .. ","
	end)
	questOnly = {}
	for id in src:gmatch("%f[%w_]i%((%d+)[^\r\n]*%-%-[^\r\n]*%(QI!%)") do questOnly[tonumber(id)] = true end
	return src
end

local HORDE = { HORDE_ONLY = true, HORDE_PALADINS = true, HORDE_SHAMANS = true, SKYBORNE_HORDE = true, ORC = true, UNDEAD = true, TAUREN = true, TROLL = true }
local ALLIANCE = { ALLIANCE_ONLY = true, ALLIANCE_PALADINS = true, ALLIANCE_SHAMANS = true, SKYBORNE_ALLIANCE = true, HUMAN = true, DWARF = true, NIGHTELF = true, GNOME = true }
local function Names(v)
	if IsProxy(v) then return { rawget(v, "__name") } end
	local out = {}
	if type(v) == "table" then
		for _, x in ipairs(v) do out[#out + 1] = IsProxy(x) and rawget(x, "__name") or tostring(x) end
	end
	return out
end
local function Faction(races)
	local a, h, other
	for _, n in ipairs(Names(races)) do
		if HORDE[n] then h = true elseif ALLIANCE[n] then a = true else other = true end
	end
	if other or (a and h) then return "" end
	return a and "A" or h and "H" or ""
end

-- { "i", 123, 4 } or a list of those (or a bare item ID).
local function Items(v, add)
	if type(v) ~= "table" or IsProxy(v) then return end
	if v[1] == "i" then
		if type(v[2]) == "number" then add(v[2], type(v[3]) == "number" and v[3] or nil) end
		return
	end
	for _, x in ipairs(v) do if type(x) == "table" then Items(x, add) end end
end
local function Ids(v, add)
	if type(v) == "number" then add(v)
	elseif type(v) == "table" and not IsProxy(v) then for _, x in ipairs(v) do if type(x) == "number" then add(x) end end end
end

-- An objective's count goes for an item only if it's that item being counted:
-- "0/10 Frostmaul Shards" is, "0/15 Spirits freed" (with a tool) isn't.
local names = {}
for line in io.lines(arg[2]) do
	local id, name = line:match("^(%d+)\t(.*)$")
	names[tonumber(id)] = name
end
local function Plain(s) return (s:lower():gsub("[^%w]", ""):gsub("s$", "")) end
local function CountFor(item, objective)
	local name, text = names[item], objective.__text
	if not (name and text and objective.__count) then return nil end
	name, text = Plain(name), Plain(text)
	return name ~= "" and (text:find(name, 1, true) or (text ~= "" and name:find(text, 1, true))) and objective.__count or nil
end

local quests = {}
local INHERIT = { "races", "classes" }
local function Need(id, item, n)
	local q = quests[id]
	if not q then q = { id = id, starts = {}, needs = {}, part = {}, listed = {} }; quests[id] = q end
	if item then q.needs[item] = math.max(q.needs[item] or 0, n or 0) end
	return q
end
-- Everything listed under a quest: its objectives (which can say they belong to
-- another quest) and the items that only drop for it.
local function Under(id, t)
	if type(t) ~= "table" or IsProxy(t) or t.__fn == "q" then return end
	if t.__fn == "objective" then
		for _, o in ipairs(t) do
			if type(o) == "table" and not IsProxy(o) then
				local to = type(o.questID) == "number" and o.questID or id
				Items(o.provider, function(i) Need(to, i, CountFor(i, o)) end)
				Items(o.providers, function(i) Need(to, i, CountFor(i, o)) end)
				Items(o.cost, function(i, n) Need(to, i, n or CountFor(i, o)) end)
			end
		end
		return
	end
	if t.__fn == "i" and type(t[1]) == "number" then
		if questOnly[t[1]] then Need(id, t[1]) else Need(id).listed[t[1]] = true end
	end
	for k, x in pairs(t) do if type(x) == "table" and (type(k) == "number" or k == "groups" or k == "g") then Under(id, x) end end
end
local function Quest(id, body, up)
	local q = Need(id)
	q.title = q.title or body.__title
	local function Get(k) local v = rawget(body, k); if v == nil then v = up[k] end return v end
	if not q.faction or q.faction == "" then q.faction = Faction(Get("races")) end
	local classes = Get("classes")
	if classes and not q.classes then q.classes = table.concat(Names(classes), "+") end
	if body.repeatable or body.isDaily or body.isWeekly or body.isMonthly then q.again = true end
	if body.isYearly then q.yearly = true end
	if body.timeline then
		local n = table.concat(Names(body.timeline), "+")
		if n:find("REMOVED") or n:find("DELETED") then q.removed = true end
	end
	q.giver = q.giver or body.__giver or body.__object
	if not q.map then
		local at = type(body.coord) == "table" and body.coord or type(body.coords) == "table" and body.coords[1]
		if type(at) == "table" and IsProxy(at[3]) then q.map = rawget(at[3], "__name") end
	end
	local lvl = type(body.lvl) == "table" and body.lvl[1] or body.lvl
	if type(lvl) == "number" then q.level = q.level or lvl end
	Ids(body.qs, function(i) q.starts[i] = true end)
	Ids(body.qis, function(i) q.starts[i] = true end)
	Items(body.cost, function(i, n) Need(id, i, n) end)
	Ids(body.qi, function(i) q.part[i] = true end)
	Items(body.provider, function(i) q.part[i] = true end)
	Items(body.providers, function(i) q.part[i] = true end)
	Under(id, body)
end

local seen = {}
local function Walk(t, up)
	if type(t) ~= "table" or IsProxy(t) or seen[t] then return end
	seen[t] = true
	if t.__fn == "q" and type(t[1]) == "number" then
		Quest(t[1], type(t[2]) == "table" and t[2] or {}, up)
	end
	-- One entry for both sides, with a quest for each: what's listed next to
	-- them (objectives, level) goes for both.
	for key, races in pairs({ allianceQuestData = "ALLIANCE_ONLY", hordeQuestData = "HORDE_ONLY" }) do
		local side = rawget(t, key)
		if type(side) == "table" and side.__fn == "q" and type(side[1]) == "number" then
			Quest(side[1], type(side[2]) == "table" and side[2] or {}, setmetatable({ races = Proxy(races) }, { __index = up }))
			Quest(side[1], { groups = t.groups, lvl = t.lvl, repeatable = t.repeatable, cost = t.cost, classes = t.classes, coord = t.coord, provider = t.provider, providers = t.providers, qs = t.qs, qi = t.qi, races = Proxy(races) }, up)
		end
	end
	local here = up
	for _, k in ipairs(INHERIT) do
		local v = rawget(t, k)
		if v ~= nil then
			if here == up then here = setmetatable({}, { __index = up }) end
			here[k] = v
		end
	end
	for _, v in pairs(t) do if type(v) == "table" then Walk(v, here) end end
end

local failed = 0
for path in io.lines(arg[1]) do
	local f = assert(io.open(path, "rb"))
	local src = f:read("a"); f:close()
	local env = Environment()
	roots = {}
	-- A file's own helper functions, and calls at its top level, both end here.
	local wrap = {}
	for _, name in ipairs({ "root", "maproot", "instanceroot", "q", "bubbleDown", "bubbleDownSelf" }) do
		wrap[name] = function(...)
			local node = Node(name, ...)
			roots[#roots + 1] = node
			-- bubbleDown(values, groups): the values apply to everything inside.
			if name:find("^bubble") and type((...)) == "table" then
				for _, k in ipairs(INHERIT) do node[k] = rawget((...), k) end
			end
			return node
		end
	end
	for k, v in pairs(wrap) do rawset(env, k, v) end
	local chunk, err = load(Prepare(src), "=" .. path, "t", env)
	local ok, why = false, err
	if chunk then
		local steps = 0
		debug.sethook(function() steps = steps + 1; if steps > 5000 then error("took too long") end end, "", 1e6)
		ok, why = pcall(chunk)
		debug.sethook()
	end
	if not ok then failed = failed + 1; io.stderr:write("skipped ", path, ": ", tostring(why), "\n") end
	-- Outermost first, so what a zone says about its quests is known in time.
	for i = #roots, 1, -1 do Walk(roots[i], {}) end
end

local function List(t)
	local out = {}
	for i, n in pairs(t) do out[#out + 1] = type(n) == "number" and (i .. "x" .. n) or tostring(i) end
	table.sort(out)
	return table.concat(out, ",")
end
local ids = {}
for id in pairs(quests) do ids[#ids + 1] = id end
table.sort(ids)
for _, id in ipairs(ids) do
	local q = quests[id]
	if not q.removed then
		print(table.concat({ id, q.title or "", q.faction or "", q.classes or "", q.again and "again" or q.yearly and "yearly" or "", q.level or "", (q.map or ""):gsub("^MAP%.", ""), q.giver or "", List(q.starts), List(q.needs), List(q.part), List(q.listed) }, "\t"))
	end
end
io.stderr:write(#ids, " quests, ", failed, " files skipped\n")
