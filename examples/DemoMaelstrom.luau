--[[
	DemoMaelstrom (wv2c, 2026-12-09): a water whirlpool lying on the ground, a ring of turning water round a dark
	hole. It opens out of the hole, turns while it is held, then drains into the hole and spits a small spray.
	Recipe: craft/recipes/whirlpool.md. Record: examples/DemoMaelstrom.md.

	It needs Roblox's particle Detail / Warp / AlphaErosion Studio beta to look like water (craft/particle-beta.md).
	Without it (M.BETA = false, and in live games until the beta ships) the same layers read as a glowing energy
	portal: the inner ring blows to white and the pool is smooth.

	Every texture that is seen comes from the reference library or the community packs (soft rings, swirling rings,
	broken arcs, water specs, curled wisps). The beta does the water:
	- Warp (the engine's default noise, scrolling) turns every ring and arc into a wobbling, tearing water filament.
	- Detail fills the soft rings with a moving caustic net. Detail reads a map's RGB only: the packs' water
	  textures keep their pattern in alpha over white RGB, so used as Detail they show nothing (measured). The Detail
	  map is assets/beta_maps/detail_caustic.png (the package's own upload, id in TX.caustic).
	- AlphaErosion eats the arcs into strands as they age.
	Every flat sprite spins about the centre (RotSpeed, one direction for all) and the swirl rings SHRINK over their
	life, so the water reads as drawn round and down into the hole. Specs and curled wisps ride a turning disc
	(LockedToPart) so they orbit too.

	API: M.start(pos, opts?) -> handle { Stop(), root } ; opts.scale (1 = about 18 studs across), opts.spin (1, or -1
	     to turn the other way). Call handle.Stop() to drain it; it cleans itself up 2.7 s later.
	     M.demo(opts?) starts one on the floor under opts.at or M.DEMO_AT ; M.reset() clears all ; M.floorAt(x, z)
	It does not use VFXKit: it builds its own emitters, so it runs from any ModuleScript on the client.
]]

local M = {}
M.VERSION = "wv2c"
M.BETA = true

local TX = {
	glow = 6673021984, -- reference library: soft disc (the hole, as a dark disc)
	softRing = 12402897209, -- pack: soft ring with radial fringe (inner band)
	softRing2 = 88437270828540, -- pack: soft ring with radial fringe (pool, haze)
	swirl = 139071870446239, -- pack: thin swirling ring
	swirl2 = 136379031693924, -- pack: thin soft swirling ring
	arcs = 14850595833, -- pack: broken thin ring arcs
	arcs2 = 15254061120, -- pack: thin broken ring arcs
	specs = 95663805385992, -- pack: water specs 4x4 (AQUA-AURA)
	wisp = 101535472799928, -- pack: white curled wisps 4x4
	caustic = 71406598634776, -- own NF_DetailCaustic: Detail map only (RGB)
	spindle = 106048361727685, -- reference library: thin pointed streak (AQUA-PART)
}
M.TX = TX
M.DEMO_AT = Vector3.new(0, 0, 230) -- a clear spot in the test place: pass opts.at for yours

local RunService = game:GetService("RunService")

local function ns(v: any, k: number?): NumberSequence
	local m = k or 1
	if type(v) == "number" then
		return NumberSequence.new(v * m)
	end
	local out = {}
	for _, p in ipairs(v) do
		table.insert(out, NumberSequenceKeypoint.new(p[1], p[2] * m, (p[3] or 0) * m))
	end
	return NumberSequence.new(out)
end

local function cs(v: any): ColorSequence
	if type(v) == "string" then
		return ColorSequence.new(Color3.fromHex(v))
	end
	local k = {}
	for _, p in ipairs(v) do
		table.insert(k, ColorSequenceKeypoint.new(p[1], Color3.fromHex(p[2])))
	end
	return ColorSequence.new(k)
end

local function nr(v: any, d: any): NumberRange
	local x = if v == nil then d else v
	if type(x) == "number" then
		return NumberRange.new(x)
	end
	return NumberRange.new(x[1], x[2])
end

local function tex(id: number): string
	return "rbxassetid://" .. tostring(id)
end

local function beta(e: ParticleEmitter, b: { [string]: any }?)
	if not (b and M.BETA) then
		return
	end
	pcall(function()
		if b.Erode then
			e.AlphaErosion = ns(b.Erode)
		end
		if b.Detail then
			e.DetailEnabled = true
			e.DetailContent = Content.fromUri(tex(b.Detail))
			e.DetailSize = ns(b.DSize or 1)
			if b.DRotSpeed then
				e.DetailRotSpeed = NumberRange.new(b.DRotSpeed[1], b.DRotSpeed[2])
			end
		end
		if b.Warp then
			e.WarpEnabled = true -- the engine's default noise warp
			e.WarpSize = ns(b.WSize or 1)
			if b.WScroll then
				e.WarpScrollSpeedX = ns(b.WScroll[1])
				e.WarpScrollSpeedY = ns(b.WScroll[2])
			end
			e.BaseWarpStrength = ns(b.Base or 0)
			e.DetailWarpStrength = ns(b.DWarp or 0)
		end
	end)
end

-- palette: deep navy haze, azure body, teal-cyan light, white-hot crests
local function arc(name: string, t: number, id: number, rate: number, s0: number, s1: number, br: number, rs, z: number, base: number)
	return {
		t = t,
		s = {
			Name = name, Texture = id, Rate = rate, Life = { 0.8, 1.2 }, Size = { { 0, s0 }, { 1, s1 } },
			Color = { { 0, "#d8fcff" }, { 0.5, "#35e2ec" }, { 1, "#1a7fe0" } }, LE = 1, Brightness = br,
			Transparency = { { 0, 1 }, { 0.15, 0.05 }, { 1, 0.7 } }, RotSpeed = rs, ZOffset = z,
		},
		b = { Warp = true, WSize = 1, WScroll = { 0.6, 0.4 }, Base = base, Erode = { { 0, 0 }, { 0.5, 0.15 }, { 1, 0.75 } } },
	}
end

local LAYERS = {
	{ t = 0, s = { Name = "Haze", Texture = TX.softRing2, Rate = 1.2, Life = 3, Size = 10, Color = "#0a2466", LE = 0,
		Transparency = { { 0, 1 }, { 0.3, 0.3 }, { 0.7, 0.3 }, { 1, 1 } }, RotSpeed = 20 } },
	{ t = 0.05, s = { Name = "PoolOut", Texture = TX.softRing2, Rate = 1.5, Life = 2.4, Size = 9, Color = "#1a8fd0", LE = 1,
		Brightness = 1.2, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.35 }, { 1, 1 } }, RotSpeed = { 35, 45 }, ZOffset = 0.03 },
		-- wv2c: caustic cells 0.5 / 0.4 / 0.3 read as an electric web; larger cells read as water tendrils
		b = { Detail = TX.caustic, DSize = 0.9, DRotSpeed = { 25, 25 }, Warp = true, WSize = 0.7, WScroll = { 0.2, 0.15 }, Base = 0.3, DWarp = 0.6 } },
	{ t = 0.05, s = { Name = "Pool", Texture = TX.softRing2, Rate = 2, Life = 2, Size = 7, Color = "#2fd8f0", LE = 1, Brightness = 3,
		Transparency = { { 0, 1 }, { 0.3, 0.1 }, { 0.7, 0.1 }, { 1, 1 } }, RotSpeed = { 55, 70 }, ZOffset = 0.05 },
		b = { Detail = TX.caustic, DSize = 0.7, DRotSpeed = { 40, 40 }, Warp = true, WSize = 0.7, WScroll = { 0.3, 0.2 }, Base = 0.4, DWarp = 0.6 } },
	{ t = 0.12, s = { Name = "RingGlow", Texture = TX.softRing, Rate = 3, Life = { 0.9, 1.2 }, Size = { { 0, 4.2 }, { 1, 3.4 } },
		Color = { { 0, "#a8f4ff" }, { 1, "#1a8fe0" } }, LE = 1, Brightness = 1.2, Transparency = { { 0, 1 }, { 0.2, 0.2 }, { 0.8, 0.3 }, { 1, 1 } },
		RotSpeed = { 150, 200 }, ZOffset = 0.12 }, b = { Warp = true, WSize = 0.8, WScroll = { 0.5, 0.5 }, Base = 0.4 } },
	{ t = 0.12, s = { Name = "RingCaustic", Texture = TX.softRing, Rate = 4, Life = { 0.9, 1.2 }, Size = { { 0, 4.2 }, { 1, 3.3 } },
		Color = { { 0, "#f2feff" }, { 0.5, "#74ecff" }, { 1, "#2aa8f0" } }, LE = 1, Brightness = 4.5,
		Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 0.8, 0.15 }, { 1, 1 } }, RotSpeed = { 150, 200 }, ZOffset = 0.15 },
		b = { Detail = TX.caustic, DSize = 0.45, DRotSpeed = { 60, 60 }, Warp = true, WSize = 0.8, WScroll = { 0.5, 0.5 }, Base = 0.4, DWarp = 0.5 } },
	arc("Swirl", 0.2, TX.swirl, 4, 5, 3.2, 2, { 220, 300 }, 0.2, 0.5),
	arc("Swirl2", 0.2, TX.swirl2, 4, 5, 3.2, 2, { 220, 300 }, 0.2, 0.5),
	arc("Arc", 0.28, TX.arcs, 3, 6.5, 4.2, 1.8, { 150, 250 }, 0.1, 0.5),
	arc("Arc2", 0.28, TX.arcs2, 3, 6.5, 4.2, 1.8, { 150, 250 }, 0.1, 0.5),
	arc("ArcOut", 0.36, TX.arcs2, 3, 8.5, 6, 1, { 90, 140 }, 0.08, 0.3),
	arc("ArcOut2", 0.36, TX.arcs, 2, 9, 6.5, 0.8, { 90, 140 }, 0.08, 0.3),
	{ t = 0, s = { Name = "Hole", Texture = TX.glow, Rate = 1.5, Life = 2, Size = 4.2, Color = "#01040c", LE = 0,
		Transparency = { { 0, 1 }, { 0.2, 0 }, { 0.8, 0 }, { 1, 1 } }, ZOffset = 0.4 } },
	{ t = 0.4, disc = 0.55, s = { Name = "Specs", Texture = TX.specs, Flip = "4x4", FlipFps = 16, Rate = 6, Life = 0.9,
		Size = { { 0, 1 }, { 1, 1.6 } }, Color = "#9ff4ff", LE = 1, Brightness = 2.5, RotSpeed = { -60, 60 } }, b = { Warp = true, Base = 0.4 } },
	{ t = 0.4, disc = 0.5, s = { Name = "Wisp", Texture = TX.wisp, Flip = "4x4", FlipFps = 14, Rate = 8, Life = 1.1,
		Size = { { 0, 1.2 }, { 1, 2 } }, Color = { { 0, "#e8fdff" }, { 1, "#2fb4f0" } }, LE = 1, Brightness = 2, RotSpeed = { -40, 40 } },
		b = { Warp = true, Base = 0.5, WScroll = { 0.5, 0.5 } } },
}
M.LAYERS = LAYERS

local live: Folder? = nil
local function liveFolder(): Folder
	if live and live.Parent then
		return live
	end
	local f = Instance.new("Folder")
	f.Name = "MaelstromLive"
	f.Parent = workspace
	live = f
	return f
end

local function makePart(name: string, size: Vector3, cf: CFrame, parent: Instance): BasePart
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
	p.Transparency = 1
	p.Size = size
	p.CFrame = cf
	p.Parent = parent
	return p
end

local function emitter(parent: Instance, s: { [string]: any }, k: number, spin: number): ParticleEmitter
	local e = Instance.new("ParticleEmitter")
	e.Name = s.Name
	e.Texture = tex(s.Texture)
	e.Rate = s.Rate or 0
	e.Enabled = false
	e.Lifetime = nr(s.Life, 1)
	e.Speed = NumberRange.new(0.001)
	e.EmissionDirection = Enum.NormalId.Top
	e.Orientation = Enum.ParticleOrientation.VelocityPerpendicular -- flat on the floor
	e.Size = ns(s.Size, k)
	e.Transparency = ns(s.Transparency or 0)
	e.Color = cs(s.Color)
	e.LightEmission = s.LE or 1
	e.LightInfluence = 0
	e.Brightness = s.Brightness or 1
	e.ZOffset = s.ZOffset or 0
	e.LockedToPart = true
	e.Rotation = NumberRange.new(0, 360)
	local rs = nr(s.RotSpeed, 0)
	e.RotSpeed = NumberRange.new(math.min(rs.Min * spin, rs.Max * spin), math.max(rs.Min * spin, rs.Max * spin))
	if s.Flip then
		e.FlipbookLayout = if s.Flip == "4x4" then Enum.ParticleFlipbookLayout.Grid4x4 else Enum.ParticleFlipbookLayout.Grid8x8
		e.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
		e.FlipbookFramerate = nr(s.FlipFps, 1)
	end
	e.Parent = parent
	return e
end

function M.start(pos: Vector3, opts: { [string]: any }?)
	local o = opts or {}
	local k = o.scale or 1
	local spin = o.spin or 1
	local base = CFrame.new(pos + Vector3.new(0, 0.25, 0)) -- flat sprites need to sit clear of the floor

	local root = Instance.new("Folder")
	root.Name = "Maelstrom"
	root.Parent = liveFolder()
	local core = makePart("Core", Vector3.new(0.2, 0.2, 0.2), base, root)
	local disc = makePart("Disc", Vector3.new(12 * k, 0.2, 12 * k), base, root)

	local list = {}
	for _, L in ipairs(LAYERS) do
		local e = emitter(if L.disc then disc else core, L.s, k, spin)
		if L.disc then
			e.Shape = Enum.ParticleEmitterShape.Disc
			e.ShapePartial = L.disc
			e.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
		end
		beta(e, L.b)
		table.insert(list, { e = e, t = L.t, size = L.s.Size })
	end

	-- the end: everything drains into the hole (every live particle shrinks with its emitter's size sequence,
	-- accelerating), then the hole spits a small spray of droplets that fall back
	local gulp = Instance.new("ParticleEmitter")
	gulp.Name = "Gulp"
	gulp.Texture = tex(TX.spindle)
	gulp.Enabled = false
	gulp.Rate = 0
	gulp.Lifetime = NumberRange.new(0.5, 0.85)
	gulp.Speed = NumberRange.new(14 * math.sqrt(k), 24 * math.sqrt(k))
	gulp.SpreadAngle = Vector2.new(28, 28)
	gulp.EmissionDirection = Enum.NormalId.Top
	gulp.Acceleration = Vector3.new(0, -45, 0)
	gulp.Drag = 0.4
	gulp.Orientation = Enum.ParticleOrientation.VelocityParallel
	gulp.Squash = NumberSequence.new(-1.5) -- negative Squash stretches a VelocityParallel sprite along its motion
	gulp.Size = ns({ { 0, 0.16 }, { 1, 0.05 } }, k)
	gulp.Color = cs({ { 0, "#ffffff" }, { 1, "#7fe8ff" } })
	gulp.LightEmission = 1
	gulp.LightInfluence = 0
	gulp.Brightness = 3
	gulp.ZOffset = 0.5
	gulp.Parent = core
	local gulpSpecs = emitter(core, {
		Name = "GulpSpecs", Texture = TX.specs, Flip = "4x4", FlipFps = 20, Life = 0.7, Size = { { 0, 0.8 }, { 1, 2.2 } },
		Color = "#bff6ff", LE = 1, Brightness = 3, RotSpeed = { -90, 90 }, ZOffset = 0.5,
	}, k, spin)
	local light = Instance.new("PointLight")
	light.Color = Color3.fromHex("#2fb4f0")
	light.Range = 16 * k
	light.Brightness = 0
	light.Shadows = false
	local la = Instance.new("Attachment")
	la.Position = Vector3.new(0, 2 * k, 0)
	la.Parent = core
	light.Parent = la

	-- the opening: layers start in order from the hole outward, and every emitter's size ramps up from a quarter
	-- over 0.7 s, so the pool spreads out of the hole instead of popping in
	local t0 = os.clock()
	for _, x in ipairs(list) do
		task.delay(x.t, function()
			if x.e.Parent then
				x.e.Enabled = true
			end
		end)
	end
	local opening = true
	local stopping, stopT = false, 0
	local drained = false
	local a = 0
	local conn = RunService.RenderStepped:Connect(function(dt)
		local t = os.clock() - t0
		a += dt * math.rad(120) * spin
		disc.CFrame = base * CFrame.Angles(0, a, 0)
		if opening then
			local g = math.clamp(t / 0.7, 0, 1)
			local f = 0.25 + 0.75 * (1 - (1 - g) ^ 3)
			for _, x in ipairs(list) do
				x.e.Size = ns(x.size, k * f)
			end
			if g >= 1 then
				opening = false
			end
		end
		local lv = math.clamp(t / 0.5, 0, 1)
		if stopping and not drained then
			local g = math.clamp((os.clock() - stopT) / 0.8, 0, 1)
			local f = math.max(0.04, 1 - g * g * g)
			for _, x in ipairs(list) do
				x.e.Size = ns(x.size, k * f)
			end
			lv *= 1 - g
		elseif drained then
			lv = 0
		end
		light.Brightness = 2 * lv
	end)

	local h = { root = root }
	function h.Stop()
		if stopping then
			return
		end
		stopping, stopT = true, os.clock()
		opening = false
		for _, x in ipairs(list) do
			x.e.Enabled = false
		end
		task.delay(0.8, function()
			drained = true
			for _, x in ipairs(list) do
				x.e:Clear()
			end
			gulp:Emit(26)
			gulpSpecs:Emit(4)
		end)
		task.delay(2.7, function()
			conn:Disconnect()
			root:Destroy()
		end)
	end
	return h
end

local function floorAt(x: number, z: number): Vector3
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { liveFolder() }
	local hit = workspace:Raycast(Vector3.new(x, 200, z), Vector3.new(0, -400, 0), params)
	return hit and hit.Position or Vector3.new(x, 0, z)
end
M.floorAt = floorAt

local handles = {}
function M.demo(opts: { [string]: any }?)
	local o = opts or {}
	local at = o.at or M.DEMO_AT
	local h = M.start(floorAt(at.X, at.Z), o)
	table.insert(handles, h)
	return h
end

function M.reset()
	for _, h in ipairs(handles) do
		pcall(h.Stop)
	end
	handles = {}
	if live then
		live:Destroy()
		live = nil
	end
end

return M
