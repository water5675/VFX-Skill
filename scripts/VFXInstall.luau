--!nonstrict
--[[
	VFXInstall: sets a place up for the roblox-high-end-vfx-creator skill.  Edit mode only (command bar or execute_luau).
	Needs no HttpService: everything comes from Model assets through InsertService:LoadAsset.

	Install or update from the package file (no asset, no account): drag assets/VFXSkillRuntime.rbxm into Studio (it
	lands as Workspace.VFXSkillRuntime), then paste in the command bar:

		local f = workspace:FindFirstChild("VFXSkillRuntime", true) or game.ReplicatedStorage:FindFirstChild("VFXSkillRuntime", true)
		print(require(f.VFXInstall:Clone()).all(false, f))

	Install from your own runtime Model asset (one you uploaded yourself):

		print(require(<VFXInstall module>:Clone()).all(false, <asset id>))

	all() hands the content step over to the new installer when the update replaced VFXInstall itself, so one run is
	enough.  Only a place whose installer is older than 2026-12-05 (no hand-over yet) needs the line twice, once: its
	first run still executes the old installer's list of open shapes, the second run sets DoubleSided right.

	What all() does:
		runtime()  replaces every module whose source changed (ReplicatedStorage.VFXSkill, Demos, Testing, Templates;
		           LocalScripts in the Client folder go to StarterPlayer.StarterPlayerScripts).  Modules you added yourself
		           under other names or folders are left alone.
		content()  loads the mesh kit and the katana, and turns them into ready templates in VFXSkill.Meshes / VFXSkill.Props:
		           pivot on the mesh origin with the authored front along the pivot's LookVector, anchored, no collisions,
		           no shadows, DoubleSided on the open shapes, attribute UnitSize (the size at Scale 1)

	Why the pivot fix: Studio imports the FBX with every part's Position at its bounding-box centre and the whole file
	turned 180 degrees about Y.  PivotOffset = CFrame.new(-Position) * CFrame.Angles(0, pi, 0) puts the pivot back on the
	mesh origin and the authored +Y-forward of Blender on the pivot's LookVector.
]]
local InsertService = game:GetService("InsertService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local I = {}
I.RUNTIME_ASSET = 78147062732539
I.FOLDER = "VFXSkill"
-- meshes with open edges or single-sided sheets: these need DoubleSided.  wave_blade is a closed volume, but it is
-- listed too: through the transparent parts of a strip texture a single-sided blade shows the floor, a double-sided
-- one shows the inside of its far flank and reads fuller (stills in evidence/tests/MESH6, 2026-12-05).
I.OPEN = { cone_swirl = true, crescent_flat = true, crescent_wide = true, disc = true, disc_planar = true, dome = true,
	ring_band = true, ring_flat = true, spiral_ribbon = true, tube = true,
	quad = true, arch_ribbon = true, crescent_shell = true, wave_blade = true }

local function home(): Folder
	local f = ReplicatedStorage:FindFirstChild(I.FOLDER)
	if not f then
		f = Instance.new("Folder")
		f.Name = I.FOLDER
		f.Parent = ReplicatedStorage
	end
	return f
end

local function sub(parent: Instance, name: string): Folder
	local f = parent:FindFirstChild(name)
	if not f then
		f = Instance.new("Folder")
		f.Name = name
		f.Parent = parent
	end
	return f
end

-- force = true replaces every module, changed or not.  Use it when an Edit-mode build looks stale: Edit mode caches
-- required modules, so an unchanged module keeps the old copy of a dependency that did change.
-- `from` is an asset id, or the VFXSkillRuntime folder itself (the package's assets/VFXSkillRuntime.rbxm dragged
-- into Studio): the file route needs no asset and no account.
function I.runtime(from: any, force: boolean?): string
	local model: Instance
	local src: Instance?
	if typeof(from) == "Instance" then
		src = from
		model = from
	else
		model = InsertService:LoadAsset(from or I.RUNTIME_ASSET)
		src = model:FindFirstChild("VFXSkillRuntime", true)
	end
	if not src then
		model:Destroy()
		error("VFXInstall: the asset holds no VFXSkillRuntime folder")
	end
	local changed = {}
	local function move(from: Instance, to: Instance)
		for _, c in from:GetChildren() do
			if c:IsA("Folder") then
				if c.Name == "Client" then
					move(c, game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts"))
				else
					move(c, sub(to, c.Name))
				end
			else
				local old = to:FindFirstChild(c.Name)
				if force or not (old and old:IsA("LuaSourceContainer") and old.Source == c.Source) then
					if old then old:Destroy() end
					c.Parent = to
					table.insert(changed, c.Name)
				end
			end
		end
	end
	move(src, home())
	model:Destroy()
	local tidied = I.tidy()
	return (#changed == 0 and "runtime: no change" or ("runtime updated: " .. table.concat(changed, ", "))) .. (tidied > 0 and string.format(" (removed %d duplicate client script(s) from %s.Client)", tidied, I.FOLDER) or "")
end

-- The first install parents the whole asset folder, Client folder included, under ReplicatedStorage; runtime() then
-- puts the client scripts where they run (StarterPlayerScripts).  The first copy stayed behind in VFXSkill.Client: it
-- never runs there, but it reads as a second DemoRunner (clean-place check, 2026-12-05).  tidy() removes a script of
-- VFXSkill.Client only when StarterPlayerScripts holds one of the same name and the same source, and the folder when
-- it is empty.  Returns how many it removed.
function I.tidy(): number
	local f = ReplicatedStorage:FindFirstChild(I.FOLDER)
	local client = f and f:FindFirstChild("Client")
	local sps = game:GetService("StarterPlayer"):FindFirstChild("StarterPlayerScripts")
	if not (client and sps) then return 0 end
	local n = 0
	for _, c in client:GetChildren() do
		local twin = sps:FindFirstChild(c.Name)
		if c:IsA("LuaSourceContainer") and twin and twin:IsA("LuaSourceContainer") and twin.Source == c.Source then
			c:Destroy()
			n += 1
		end
	end
	if #client:GetChildren() == 0 then client:Destroy() end
	return n
end

local function prepare(part: MeshPart, name: string)
	part.Name = name
	part.PivotOffset = CFrame.new(-part.Position) * CFrame.Angles(0, math.pi, 0)
	part:PivotTo(CFrame.identity)
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Massless = true
	pcall(function() part.RenderFidelity = Enum.RenderFidelity.Precise end)
	part:SetAttribute("UnitSize", part.Size)
end

-- force = true rebuilds templates that already exist
function I.content(force: boolean?): string
	local A = require(home():WaitForChild("VFXAssets"))
	local out = {}
	local meshes = sub(home(), "Meshes")
	local want = 0
	for _ in pairs(A.mesh) do want += 1 end
	if force or #meshes:GetChildren() < want - 1 then -- A.mesh also lists the katana
		local model = InsertService:LoadAsset(A.models.mesh_kit)
		local n = 0
		for _, d in model:GetDescendants() do
			if d:IsA("MeshPart") then
				local name = string.gsub(d.Name, "^vfx_", "")
				local old = meshes:FindFirstChild(name)
				if old then old:Destroy() end
				prepare(d, name)
				d.Material = Enum.Material.SmoothPlastic
				d.Color = Color3.new(1, 1, 1)
				d.DoubleSided = I.OPEN[name] == true
				d.Parent = meshes
				n += 1
			end
		end
		model:Destroy()
		table.insert(out, string.format("meshes: %d templates", n))
	else
		-- An update runs the installer that is already in the place, with ITS list of open shapes, so templates added by
		-- a newer kit can arrive single-sided (seen 2026-12-05: 18 -> 22 templates).  Bring DoubleSided in line with
		-- I.OPEN here; the second all() after an update repairs them.
		local fixed = 0
		for _, p in meshes:GetChildren() do
			if p:IsA("MeshPart") and p.DoubleSided ~= (I.OPEN[p.Name] == true) then
				p.DoubleSided = I.OPEN[p.Name] == true
				fixed += 1
			end
		end
		table.insert(out, fixed == 0 and "meshes: present" or string.format("meshes: present (DoubleSided corrected on %d)", fixed))
	end
	local props = sub(home(), "Props")
	if force or not props:FindFirstChild("Katana") then
		local model = InsertService:LoadAsset(A.models.katana)
		local blade = model:FindFirstChildWhichIsA("MeshPart", true)
		if blade then
			local old = props:FindFirstChild("Katana")
			if old then old:Destroy() end
			prepare(blade, "Katana") -- pivot = grip (middle of the handle), blade along the pivot's +Y
			blade.Material = Enum.Material.Metal
			blade.CastShadow = true
			blade.Parent = props
			table.insert(out, "katana: installed")
		else
			table.insert(out, "katana: the asset holds no MeshPart")
		end
		model:Destroy()
	else
		table.insert(out, "katana: present")
	end
	-- the Ninefold aura's fur tail (examples/DemoNinefold.luau clones it nine times from Demos.NinefoldHero.Tail)
	local demos = home():FindFirstChild("Demos")
	if demos and demos:FindFirstChild("DemoNinefold") and A.models.ninefold_tail then
		local hero = sub(demos, "NinefoldHero")
		if force or not hero:FindFirstChild("Tail") then
			local ok, model = pcall(InsertService.LoadAsset, InsertService, A.models.ninefold_tail)
			local tail = ok and (model:FindFirstChild("NF_Tail_s", true) or model:FindFirstChildWhichIsA("Model", true))
			if tail then
				local old = hero:FindFirstChild("Tail")
				if old then old:Destroy() end
				tail.Name = "Tail"
				tail.Parent = hero
				table.insert(out, "ninefold tail: installed")
			else
				table.insert(out, "ninefold tail: " .. (ok and "the asset holds no Model" or ("load failed: " .. tostring(model))))
			end
			if ok then model:Destroy() end
		else
			table.insert(out, "ninefold tail: present")
		end
	end
	return table.concat(out, "; ")
end

-- `from`: nil (the runtime asset), an asset id, or the dragged-in VFXSkillRuntime folder (see runtime())
function I.all(force: boolean?, from: any?): string
	local r = I.runtime(from)
	-- When the update replaced this installer, the content step must run from the NEW copy: its list of open shapes
	-- and its mesh handling are the ones that match the new kit.  (Before this hand-over an update that added mesh
	-- templates had to be run twice.)
	if string.find(r, "VFXInstall", 1, true) then
		local fresh = home():FindFirstChild("VFXInstall")
		if fresh and fresh:IsA("ModuleScript") then
			local ok, newer = pcall(require, fresh:Clone())
			if ok and type(newer) == "table" and type(newer.content) == "function" then
				return r .. "\n" .. newer.content(force) .. " (new installer)"
			end
		end
	end
	return r .. "\n" .. I.content(force)
end

-- quick check of an installed place: every module loads, every template exists
function I.verify(): string
	local out = {}
	local f = home()
	for _, name in { "VFXKit", "VFXAssets", "VFXAnim", "VFXPreview" } do
		local m = f:FindFirstChild(name)
		local ok, err = pcall(function() return require(m) end)
		table.insert(out, string.format("%s: %s", name, m and (ok and "ok" or tostring(err)) or "missing"))
	end
	local A = require(f.VFXAssets)
	local missing = {}
	for name in pairs(A.mesh) do
		if name ~= "katana" and not (f:FindFirstChild("Meshes") and f.Meshes:FindFirstChild(name)) then table.insert(missing, name) end
	end
	table.insert(out, #missing == 0 and "meshes: all present" or ("meshes missing: " .. table.concat(missing, ", ")))
	table.insert(out, (f:FindFirstChild("Props") and f.Props:FindFirstChild("Katana")) and "katana: present" or "katana: missing")
	local demos = f:FindFirstChild("Demos")
	if demos and demos:FindFirstChild("DemoNinefold") then
		local hero = demos:FindFirstChild("NinefoldHero")
		table.insert(out, (hero and hero:FindFirstChild("Tail")) and "ninefold tail: present" or "ninefold tail: missing")
	end
	return table.concat(out, "\n")
end

return I
