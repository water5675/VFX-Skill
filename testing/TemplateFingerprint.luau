--[[ TemplateFingerprint: is this built effect the same as that one?

	A read-only fingerprint of a built effect (a template under ReplicatedStorage.VFXSkill.Effects, or any Instance tree):
	every descendant becomes one row of its VFX-relevant properties and attributes, the rows are sorted and hashed.
	Two trees with the same hash hold the same effect, property for property.  Use it
	  * after a kit update: build the effect on the new kit and compare with the hash you noted on the old one
	    (same hash = the update did not change what gets built; it says nothing about how the kit PLAYS it);
	  * between two builds of an effect: `diff` names every instance and property that changed, which is the list the
	    revision log needs ("what did this round really change?");
	  * between two places: same hash = the place holds the build you think it holds.

	Edit or Play, server or client.  Nothing is created or changed.

		local F = require(game.ReplicatedStorage.VFXSkill.Testing.TemplateFingerprint)
		print(F.report())                               one line per template: name, Rev, rows, hash
		print(F.report(nil, { group = "MY-EFFECT" }))   plus one hash per top-level child of that template
		print(F.report({ buildAll = true }))            first build(true) of every module in VFXSkill.Demos (this one
		                                                rebuilds templates; everything else here only reads)
		local a = F.of(templateA)                       { hash, count, rows }
		print(F.diff(templateA, templateB))             what differs, by instance path and property
		print(F.diff(rowsFromLastWeek, templateB))      rows (a.rows) can be kept as text and compared later
		print(F.selfCheck())                            "ok" (the tool's own test)

	A place whose runtime is older than this module: run the file with loadstring, or paste its text into
	`execute_luau` as `local F = (function() <the file> end)()`.

	Limits (read them before you trust "same"):
	  * Numbers are rounded to 4 decimals and a negative zero prints as zero.  Without that, float noise in a rotated
	    attachment gave "-0.0000" in one place and "0.0000" in another, and two identical builds hashed differently.
	  * Only the properties listed in PROPS, the BasePart basics, a part's CFrame relative to the root pivot, and all
	    attributes.  A class or property that is not listed is not compared (the class name still is).
	  * Instances that share one path (four Beams named "Vein" under one part) are told apart by their row text only:
	    `diff` pairs them in sorted order and may pair the wrong two when one of them changed.
	  * It compares what was BUILT.  Timing code, emit counts computed at play time and the kit's own playback are not
	    in a template: film a matched before / after pass for those (`testing/before_after_board.py`).
]]
local F = {}

local SEP = "\t"

local function num(x)
	if x ~= x then return "nan" end
	if x == math.huge then return "inf" end
	if x == -math.huge then return "-inf" end
	local r = math.floor(x * 10000 + 0.5) / 10000
	if r == 0 then r = 0 end -- drops the sign of a negative zero
	return string.format("%.4f", r)
end

local function ser(v)
	local t = typeof(v)
	if t == "number" then return num(v)
	elseif t == "string" then return v
	elseif t == "boolean" then return v and "true" or "false"
	elseif t == "nil" then return "nil"
	elseif t == "Vector3" then return num(v.X) .. "," .. num(v.Y) .. "," .. num(v.Z)
	elseif t == "Vector2" then return num(v.X) .. "," .. num(v.Y)
	elseif t == "Color3" then return num(v.R) .. "," .. num(v.G) .. "," .. num(v.B)
	elseif t == "NumberRange" then return num(v.Min) .. ".." .. num(v.Max)
	elseif t == "CFrame" then
		local c = { v:GetComponents() }
		for i, x in ipairs(c) do c[i] = num(x) end
		return table.concat(c, ",")
	elseif t == "NumberSequence" then
		local o = {}
		for _, k in ipairs(v.Keypoints) do
			table.insert(o, num(k.Time) .. ":" .. num(k.Value) .. ":" .. num(k.Envelope))
		end
		return table.concat(o, ";")
	elseif t == "ColorSequence" then
		local o = {}
		for _, k in ipairs(v.Keypoints) do table.insert(o, num(k.Time) .. ":" .. ser(k.Value)) end
		return table.concat(o, ";")
	elseif t == "EnumItem" then return tostring(v)
	elseif t == "Instance" then return v.ClassName .. ":" .. v.Name
	elseif t == "UDim2" then
		return num(v.X.Scale) .. "," .. num(v.X.Offset) .. "," .. num(v.Y.Scale) .. "," .. num(v.Y.Offset)
	end
	return t .. ":" .. tostring(v)
end

-- What is compared, per class.  Add a class or a property here when an effect uses one that is missing.
F.PROPS = {
	ParticleEmitter = { "Texture", "Color", "Size", "Transparency", "LightEmission", "LightInfluence", "Brightness",
		"ZOffset", "Lifetime", "Rate", "Speed", "SpreadAngle", "Rotation", "RotSpeed", "Acceleration", "Drag",
		"VelocityInheritance", "EmissionDirection", "Orientation", "Squash", "Shape", "ShapeInOut", "ShapeStyle",
		"ShapePartial", "FlipbookLayout", "FlipbookMode", "FlipbookFramerate", "FlipbookStartRandom", "LockedToPart",
		"TimeScale", "Enabled", "WindAffectsDrag" },
	Beam = { "Texture", "Color", "Transparency", "LightEmission", "LightInfluence", "Brightness", "Width0", "Width1",
		"CurveSize0", "CurveSize1", "Segments", "TextureLength", "TextureMode", "TextureSpeed", "FaceCamera", "ZOffset",
		"Enabled", "Attachment0", "Attachment1" },
	Trail = { "Texture", "Color", "Transparency", "LightEmission", "LightInfluence", "Brightness", "Lifetime",
		"MinLength", "MaxLength", "WidthScale", "TextureLength", "TextureMode", "FaceCamera", "Enabled", "Attachment0",
		"Attachment1" },
	Attachment = { "CFrame" },
	PointLight = { "Color", "Brightness", "Range", "Enabled", "Shadows" },
	SpotLight = { "Color", "Brightness", "Range", "Angle", "Enabled", "Face" },
	SurfaceLight = { "Color", "Brightness", "Range", "Angle", "Enabled", "Face" },
	Decal = { "Texture", "Color3", "Transparency", "Face", "ZIndex" },
	Texture = { "Texture", "Color3", "Transparency", "Face", "ZIndex", "StudsPerTileU", "StudsPerTileV",
		"OffsetStudsU", "OffsetStudsV" },
	SurfaceAppearance = { "ColorMap", "AlphaMode", "Color" },
	Highlight = { "FillColor", "FillTransparency", "OutlineColor", "OutlineTransparency", "DepthMode", "Enabled" },
	SpecialMesh = { "MeshId", "TextureId", "Scale", "Offset", "MeshType", "VertexColor" },
	Weld = { "C0", "C1" },
	Motor6D = { "C0", "C1" },
	WeldConstraint = { "Enabled" },
}
F.PART = { "Size", "Transparency", "Color", "Material", "Anchored", "CanCollide", "CastShadow", "Reflectance" }

function F.hash(s)
	local h1, h2 = 5381, 52711
	for i = 1, #s do
		local b = string.byte(s, i)
		h1 = bit32.bxor(bit32.band(h1 * 33, 0xFFFFFFFF), b)
		h2 = bit32.band(h2 * 31 + b, 0xFFFFFFFF)
	end
	return string.format("%08x%08x", h1, h2)
end

local function pathOf(inst, root)
	local parts = {}
	local cur = inst
	while cur and cur ~= root do
		table.insert(parts, 1, cur.Name)
		cur = cur.Parent
	end
	return table.concat(parts, "/")
end

local function read(inst, prop)
	local ok, v = pcall(function() return inst[prop] end)
	return ok and ser(v) or "?"
end

local function describe(inst, root)
	local out = { "Class=" .. inst.ClassName }
	local list = F.PROPS[inst.ClassName]
	if list then
		for _, p in ipairs(list) do table.insert(out, p .. "=" .. read(inst, p)) end
	end
	if inst:IsA("BasePart") then
		for _, p in ipairs(F.PART) do table.insert(out, p .. "=" .. read(inst, p)) end
		local pivot = CFrame.identity
		if root:IsA("PVInstance") then pivot = root:GetPivot() end
		table.insert(out, "RelativeCFrame=" .. ser(pivot:ToObjectSpace(inst.CFrame)))
		if inst:IsA("MeshPart") then
			table.insert(out, "MeshId=" .. read(inst, "MeshId"))
			table.insert(out, "TextureID=" .. read(inst, "TextureID"))
		end
	end
	local attrs = inst:GetAttributes()
	local keys = {}
	for k in pairs(attrs) do table.insert(keys, k) end
	table.sort(keys)
	for _, k in ipairs(keys) do table.insert(out, "@" .. k .. "=" .. ser(attrs[k])) end
	return table.concat(out, SEP)
end

-- Sorted rows of a tree: "<path below root> # Class=...<tab>Prop=value<tab>...".  The root itself is not a row.
function F.rows(root)
	local rows = {}
	for _, d in ipairs(root:GetDescendants()) do
		table.insert(rows, pathOf(d, root) .. " # " .. describe(d, root))
	end
	table.sort(rows)
	return rows
end

-- { hash = string, count = number, rows = { string } }
function F.of(root)
	local rows = F.rows(root)
	return { hash = F.hash(table.concat(rows, "\n")), count = #rows, rows = rows }
end

local function splitRow(row)
	local path, rest = string.match(row, "^(.-) # (.*)$")
	return path or row, rest or ""
end

-- One entry per top-level child of root: { { name, count, hash }, ... } sorted by name.
function F.groups(root)
	local g, order = {}, {}
	for _, row in ipairs(F.rows(root)) do
		local path = splitRow(row)
		local seg = string.match(path, "^([^/]+)") or path
		if not g[seg] then
			g[seg] = {}
			table.insert(order, seg)
		end
		table.insert(g[seg], row)
	end
	table.sort(order)
	local out = {}
	for _, seg in ipairs(order) do
		table.insert(out, { name = seg, count = #g[seg], hash = F.hash(table.concat(g[seg], "\n")) })
	end
	return out
end

local function effectsFolder()
	local skill = game:GetService("ReplicatedStorage"):FindFirstChild("VFXSkill")
	return skill and skill:FindFirstChild("Effects")
end

-- Text: one line per child of `folder` (default ReplicatedStorage.VFXSkill.Effects).
-- opts.group = "<child name>": also one line per top-level child of that template.
-- opts.buildAll = true (1.1.0 pass 2b): first call build(true) of every ModuleScript in opts.modules (default
--   ReplicatedStorage.VFXSkill.Demos) that has a string KEY and a build function (the effect modules; DemoStage's
--   build makes the stage and is left alone), so a clean install lists every demo's templates in one call.  This is the one option that changes the place: it rebuilds those templates.  The modules are required
--   where they stand (a clone outside its folder cannot find its neighbours), so a source edited after its first
--   require in this session is not read again.  opts.skip = { "DemoX" } leaves modules out; a module that fails to
--   load or build gets a "BUILD FAILED" line and the report goes on.
--   F.report({ buildAll = true }) works too: a table without a ClassName in the first place is taken as opts.
function F.report(folder, opts)
	if type(folder) == "table" and opts == nil then folder, opts = nil, folder end
	opts = opts or {}
	local lines = {}
	if opts.buildAll then
		local skill = game:GetService("ReplicatedStorage"):FindFirstChild("VFXSkill")
		local mods = opts.modules or (skill and skill:FindFirstChild("Demos"))
		local skip = {}
		for _, n in ipairs(opts.skip or {}) do skip[n] = true end
		if not mods then
			table.insert(lines, "BUILD FAILED: no ReplicatedStorage.VFXSkill.Demos (pass opts.modules)")
		else
			local list = mods:GetChildren()
			table.sort(list, function(a, b) return a.Name < b.Name end)
			for _, m in ipairs(list) do
				if m:IsA("ModuleScript") and not skip[m.Name] then
					local ok, err = pcall(function()
						local mod = (require :: any)(m)
						-- an effect module carries a KEY; DemoStage has a build() too, and that one builds the stage
						if type(mod) == "table" and type(mod.KEY) == "string" and type(mod.build) == "function" then mod.build(true) end
					end)
					if not ok then table.insert(lines, string.format("BUILD FAILED %s: %s", m.Name, tostring(err))) end
				end
			end
		end
	end
	folder = folder or effectsFolder()
	if not folder then return "TemplateFingerprint: no ReplicatedStorage.VFXSkill.Effects (build an effect first)" end
	local kids = folder:GetChildren()
	table.sort(kids, function(a, b) return a.Name < b.Name end)
	for _, t in ipairs(kids) do
		local fp = F.of(t)
		local rev = t:GetAttribute("Rev")
		if rev == nil then rev = t:GetAttribute("Build") end
		if rev == nil then rev = t:GetAttribute("BUILD") end
		table.insert(lines, string.format("%-30s rev %-5s rows %-5d %s", t.Name, tostring(rev == nil and "-" or rev), fp.count, fp.hash))
		if opts.group == t.Name then
			for _, g in ipairs(F.groups(t)) do
				table.insert(lines, string.format("   %-32s rows %-4d %s", g.name, g.count, g.hash))
			end
		end
	end
	return table.concat(lines, "\n")
end

local function fields(rest)
	local map, order = {}, {}
	for piece in string.gmatch(rest, "[^" .. SEP .. "]+") do
		local k, v = string.match(piece, "^([^=]+)=(.*)$")
		if k then
			map[k] = v
			table.insert(order, k)
		end
	end
	return map, order
end

local function keyed(rows)
	-- path -> row; instances that share a path get "#2", "#3" in sorted order
	local out, seen, order = {}, {}, {}
	for _, row in ipairs(rows) do
		local path, rest = splitRow(row)
		seen[path] = (seen[path] or 0) + 1
		local key = seen[path] == 1 and path or (path .. " #" .. seen[path])
		out[key] = rest
		table.insert(order, key)
	end
	return out, order
end

-- What differs between two trees (or two row lists from F.rows / F.of(...).rows).  Returns text and the number of
-- differing instances.  opts.max = most lines to print (default 60).
function F.diff(a, b, opts)
	opts = opts or {}
	local rowsA = typeof(a) == "Instance" and F.rows(a) or a
	local rowsB = typeof(b) == "Instance" and F.rows(b) or b
	local ka, orderA = keyed(rowsA)
	local kb, orderB = keyed(rowsB)
	local lines, n = {}, 0
	for _, key in ipairs(orderA) do
		if kb[key] == nil then
			n += 1
			table.insert(lines, "only in A: " .. key)
		elseif kb[key] ~= ka[key] then
			n += 1
			local fa, order = fields(ka[key])
			local fb, orderB2 = fields(kb[key])
			local changed = {}
			for _, k in ipairs(order) do
				if fb[k] ~= fa[k] then table.insert(changed, k .. ": " .. tostring(fa[k]) .. " -> " .. tostring(fb[k])) end
			end
			for _, k in ipairs(orderB2) do
				if fa[k] == nil then table.insert(changed, k .. ": (none) -> " .. tostring(fb[k])) end
			end
			table.insert(lines, "changed:   " .. key .. "\n      " .. table.concat(changed, "\n      "))
		end
	end
	for _, key in ipairs(orderB) do
		if ka[key] == nil then
			n += 1
			table.insert(lines, "only in B: " .. key)
		end
	end
	local max = opts.max or 60
	local head = string.format("TemplateFingerprint.diff: %d rows in A, %d in B, differing instances: %d", #rowsA, #rowsB, n)
	if #lines > max then
		local cut = {}
		for i = 1, max do cut[i] = lines[i] end
		table.insert(cut, string.format("... %d more (opts.max)", #lines - max))
		lines = cut
	end
	return head .. (#lines > 0 and ("\n" .. table.concat(lines, "\n")) or ""), n
end

-- The tool's own test: builds a tiny tree outside the DataModel, nothing is left behind.
function F.selfCheck()
	local bad = {}
	local function check(name, ok)
		if not ok then table.insert(bad, name) end
	end
	local function make()
		local m = Instance.new("Model")
		local p = Instance.new("Part")
		p.Name = "Carrier"
		p.Size = Vector3.new(1, 2, 3)
		p.Parent = m
		local at = Instance.new("Attachment")
		at.Name = "A"
		at.Parent = p
		local e = Instance.new("ParticleEmitter")
		e.Name = "Glow"
		e.Rate = 12
		e:SetAttribute("Delay", 0.1)
		e.Parent = at
		return m, p, at, e
	end
	local m1 = make()
	local m2, p2, at2, e2 = make()
	check("two equal trees hash the same", F.of(m1).hash == F.of(m2).hash)
	at2.CFrame = CFrame.new(0, -1e-9, 0) -- float noise: must not change the hash
	check("float noise below 4 decimals does not change the hash", F.of(m1).hash == F.of(m2).hash)
	e2.Rate = 13
	check("a changed property changes the hash", F.of(m1).hash ~= F.of(m2).hash)
	local text, n = F.diff(m1, m2)
	check("diff counts one instance", n == 1)
	check("diff names the path and the property", string.find(text, "Carrier/A/Glow", 1, true) ~= nil and string.find(text, "Rate: 12.0000 -> 13.0000", 1, true) ~= nil)
	e2.Rate = 12
	e2:SetAttribute("Delay", 0.2)
	local text2 = F.diff(m1, m2)
	check("diff names a changed attribute", string.find(text2, "@Delay: 0.1000 -> 0.2000", 1, true) ~= nil)
	e2:SetAttribute("Delay", 0.1)
	local extra = Instance.new("Beam")
	extra.Name = "Extra"
	extra.Parent = p2
	local text3, n3 = F.diff(m1, m2)
	check("diff lists an instance that only B has", n3 == 1 and string.find(text3, "only in B: Carrier/Extra", 1, true) ~= nil)
	check("groups has one entry for the one top-level child", #F.groups(m2) == 1 and F.groups(m2)[1].count == 4)
	m1:Destroy()
	m2:Destroy()
	if #bad == 0 then return "ok" end
	return "TemplateFingerprint.selfCheck FAILED: " .. table.concat(bad, "; ")
end

return F
