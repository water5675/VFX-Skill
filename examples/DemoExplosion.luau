--!nonstrict
--[[
	DemoExplosion ("Solar Bloom"): a large multi-stage magical explosion.
	Part of the roblox-high-end-vfx-creator skill (examples/).  Key DEMO-EXPLOSION.  Documentation: DemoExplosion.md.

	REV 7 (BUILD 41+): THE LOOK IS REBUILT ON THE REFERENCE PLACE'S TEXTURES AND NUMBERS.
	Still proof of BUILD 40 at Love's own cameras (captures/demos/DEMO-EXPLOSION/d2w_proof_b40_vs_love_*.jpg): a quarter
	of Love's screen share, hard outlined objects (sun emblem, loop cage, a cylinder of cartoon flame) where the
	references are see-through light with white-hot cores.  So this build keeps the DESIGN (use card, honest edge,
	three warning beats, the seal feeds the sun, fizzle, radius as a parameter) and replaces every viewed layer:
	  * textures: the reference place's own (skill/assets/reference_textures.json), mixed from LOVE-SKILL, MAINEXP,
	    CARNAGE, FIREBALL, ICESHOT, ARZIE, ORB, CHARA-SLASH, AQUA-AURA and LQ; each layer carries a "Src" attribute
	    (Demo.sources() counts them).  Only the thin warning line stays own (sb_edge_line / sb_edge_ink): it is the
	    gameplay line and must sit on R to the pixel.
	  * colour: bodies are saturated tints at NEGATIVE LightEmission (-0.5 .. -2, Brightness 5-8); only thin cores,
	    glints, sparks and the 2-3 frame flash are additive.  Textures with an opaque black background (the needle
	    1053548563) only at LE 1.
	  * mass: the floor edge is honest (every bright body ON THE GROUND ends on R at the hit frame: shock front, ground
	    swirl, hot floor), everything ABOVE the floor is free: a pillar of strands and fire about 3 R tall, a rising
	    fireball crown, a corona that opens out, embers that rise and fall back inside R.
	  * bands: needles and flashes < 0.2 s, fire body 0.5-0.9 s, embers / smoke / seal burn 1-2.6 s.

	BUILD 45-46 (round 7, part 2): THE HIT HAS A BODY, AND THE MASS GOES UP.
	  * the hit body and the climbing bloom are FULL-CELL cloud textures (CARNAGE fire-cloud ring and mottled burst,
	    LOVE smoke cloud) at negative LightEmission on upright cards; the fire flipbooks used before draw a shape a
	    quarter of their cell wide and are empty after 7 of 16 frames, so they made a cluster of pieces, not a body
	  * the whiteout is 3 frames (0.05 s); the white-hot core is a third of the body; dark pieces and dark ember matter
	    sit inside and behind the light, dark smoke climbs behind the bloom from hit + 0.04 s
	  * airborne dense mass stays inside about 1.1 R and climbs to about 2.9 R; the far flame tongues are gone
	  * the three edge rings draw in front of the fire (ZOffset 3.6 R), so the edge reads from straight above too
	  * the charge on light floors: sun body and seal lines at negative LE in orange / amber, core half the body

	Stages (seconds from the trigger; HIT = 1.0):
		Gather       0.00-0.92  ground seal (ornate circle + node circle + dark swirl under it) with the warning line on R;
		             an airborne sun (hard disc inside a spike corona, flame tongues on its surface) 8 studs up that
		             grows on three beats (0.14 / 0.40 / 0.62); THE SEAL FEEDS THE SUN: strands (Beams), flame licks
		             and sparks leave the seal and pour into the sun's underside, more of them each beat
		Snap         0.92-1.00  sun and seal collapse; a black pinch and a darkened screen
		Detonation   1.00       every hit layer on one cue; order comes from lifetimes only
		Bloom        1.00-1.9   hit body (gold fire cloud round a white-hot core), fire clouds climbing to 2.9 R with a
		             crown, pillar strands, corona rings opening out off-centre, flame petals, four secondary pops
		Dissipation  to ~3.6    embers fall back inside R, dark smoke climbs, the seal and the edge cool from gold to rust

	Measured facts used below (Edit-mode wall + radial profile, 2026-12-05, fractions of Size = half the quad):
	  133650067075481 crisp ring: line 0.83, extent 0.69-0.92;  92606481798283 ornate circle: ring 0.69-0.78, points 0.95;
	  113974948433764 node circle: circle 0.82, nodes 0.94;  12402863039 swirl disc: body 0.78, soft to 0.98;
	  112951013445634 broken ring: 0.64-0.92;  139071870446239 thin swirl ring: 0.52-0.90;
	  16892247104 spike ring: hole 0.37, spikes to 0.81;  86376385416081 hard disc: disc 0.59, halo to 0.80.

	Interface (same as every demo; no dependence on DemoStage: Phase B can call it in any place):
		Demo.build()          templates under ReplicatedStorage.VFXSkill.Effects["DEMO-EXPLOSION"] (+ "-FIZZLE"); idempotent
		Demo.play(opts)       opts.cf = ground point (CFrame), opts.radius = damage radius in studs (default 10.5; the
		                      whole effect scales with it), opts.speed, opts.quality 1..3, opts.feel (camera feel, default
		                      true at speed 1), opts.only = "seal" | "edge" | "sun" | "feed" | "hit" | "ground" | "bloom" |
		                      "tail" (comma list allowed), opts.from = seconds to skip; returns { duration, Cancel(self, hard) }
		h:Cancel()            during the charge (< 0.90 s): the cast fizzles; later: live particles finish.  h:Cancel(true):
		                      everything removed at once
		Demo.reset()          cancels every play, clears the screen flash and the camera FOV
		Demo.preload()        fetches every texture the templates use (yields)
		Demo.sources()        { [reference key] = number of layers } for the mix rule
		Demo.capture          spec fields for VFXCapture.film
		Demo.liveCurve(q)     expected live particles over time at quality q
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local VFXSkill = ReplicatedStorage:WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Demo = {}
Demo.KEY = "DEMO-EXPLOSION"
Demo.TITLE = "Solar Bloom (explosion)"
Demo.ORDER = 2
Demo.BUILD = 48 -- bump when the layer set changes: build() then replaces the saved template

local HIT = 1.0 -- detonation cue
local SNAP = 0.92 -- collapse / dark beat
local CORE_Y = 9 -- hit centre above the ground point
local SUN_Y = 11 -- the airborne sun (BUILD 42: 8 -> 11, the corona spikes reach 9.7 studs and must clear the floor)
local PULSES = { 0.14, 0.40, 0.62 } -- three charge beats of rising strength
local R = 10.5 -- the damage radius the template is built for (opts.radius rescales a copy around the ground point)
Demo.RADIUS = R

-- own textures: the warning line only (recipes: skill/scripts/texgen/vfxtex/recipes/demo_explosion.py)
local T = {
	edgeLine = "rbxassetid://124812867938282", -- sb_edge_line: crisp line at r 0.965-0.99 + 24 inward ticks
	edgeInk = "rbxassetid://72198402690702", -- sb_edge_ink: dark outline band r 0.95-0.995
}
Demo.TEXTURES = T

-- place textures: { asset id, first reference effect that uses it }
local X = {
	glow = { "5076152048", "LOVE-SKILL" }, -- soft round glow (Flash)
	needle = { "1053548563", "LOVE-SKILL" }, -- thin needle on black: LE 1 only
	spikyBurst = { "88146287569612", "LOVE-SKILL" }, -- crisp spiky starburst
	blackBurst = { "14837899287", "LOVE-SKILL" }, -- soft radial starburst ring (ShockwaveB)
	shards = { "15269497616", "LOVE-SKILL" }, -- 4x4 shard / splash shapes
	rocks = { "12333067034", "LOVE-SKILL" }, -- 2x2 painted rocks
	brokenRing = { "112951013445634", "LOVE-SKILL" }, -- thick broken swirl ring
	star4 = { "10598374841", "LOVE-SKILL" }, -- crisp four-point star
	kite = { "14059561458", "LOVE-SKILL" }, -- kite spark
	hardDisc = { "86376385416081", "LOVE-SKILL" }, -- hard disc with halo
	arcs = { "9732664178", "LOVE-SKILL" }, -- 4x4 thin curly wisps
	cloud = { "96591270925023", "LOVE-SKILL" }, -- textured smoke cloud
	sheets = { "16151520120", "LOVE-SKILL" }, -- soft radial burst with spikes (LOVE's `Impact`: sheets in random planes)
	blades = { "13751934467", "LOVE-SKILL" }, -- jagged tapered blade streak
	veil = { "100250248354578", "LOVE-SKILL" }, -- 4x4 smoke puffs, a third of the cell wide (LOVE's tinted veil)
	speck = { "13712002093", "LOVE-SKILL" }, -- one tiny dot in a big sprite (LOVE's `spec` grain)
	flares8 = { "107202748597502", "MAINEXP" }, -- asymmetric spiky starburst
	fireA = { "87962185594365", "MAINEXP" }, -- 4x4 fireball frames, blob to ring
	fireB = { "16860226897", "MAINEXP" }, -- 4x4 fire shapes
	fireC = { "16860307403", "MAINEXP" }, -- 4x4 ragged rings
	flecks = { "14379746490", "MAINEXP" }, -- 4x4 flecks (Flares1)
	star12 = { "17062452122", "MAINEXP" }, -- thin four-point sparkle
	star30 = { "17062454482", "MAINEXP" }, -- soft X glint
	smoke = { "16503748507", "MAINEXP" }, -- 8x8 smoke puffs
	swirlDisc = { "12402863039", "MAINEXP" }, -- thick swirling blur disc
	crescent = { "17388445951", "MAINEXP" }, -- thin crescent ring arc
	fireRing = { "9841261433", "CARNAGE" }, -- ragged fire-cloud ring
	mottled = { "129686026550546", "CARNAGE" }, -- bright mottled cloud burst
	fireBlobs = { "16860219678", "FIREBALL" }, -- 4x4 glowing fire blobs
	wisps = { "12823611043", "FIREBALL" }, -- braided wispy strands (strip)
	crispRing = { "133650067075481", "ICESHOT" }, -- crisp ring, fringe inward
	thinSwirl = { "139071870446239", "ICESHOT" }, -- thin swirling ring
	firePuffs = { "138231890129613", "ICESHOT" }, -- 4x4 white fire puffs
	starSparks = { "10198439352", "ICESHOT" }, -- 4x4 small star sparks
	spikeStars = { "16504055084", "ICESHOT" }, -- 2x2 spiky star frames
	spikeRing = { "16892247104", "ARZIE" }, -- ring of spikes pointing outward (the sun corona)
	sealOrnate = { "92606481798283", "ORB" }, -- ornate circle with diamond points
	sealNodes = { "113974948433764", "ORB" }, -- thin circle with eight diamond markers
	flames = { "13997926164", "CHARA-SLASH" }, -- 4x4 jagged flame sprites
	licks = { "16867567145", "LQ" }, -- 4x4 jagged splash / flame frames
	strands = { "1246346065", "AQUA-AURA" }, -- bright braided vertical strands (beam strip)
}
Demo.PLACE_TEXTURES = X

-- palette: white-gold cores, gold / amber / orange bodies, rust and umber partners, black ink
local C = {
	white = "#fff6dc", goldWhite = "#ffe7a3", gold = "#ffc23d", amber = "#ff9a1f", orange = "#ff6a14",
	rust = "#b8481e", deepRust = "#7a2408", umber = "#3a150a", soot = "#1c100c", maroon = "#4a0b16", black = "#000000",
}

----------------------------------------------------------------------------------------------------
-- helpers
----------------------------------------------------------------------------------------------------

local function effectsFolder(): Folder
	local f = VFXSkill:FindFirstChild("Effects")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Effects"
		f.Parent = VFXSkill
	end
	return f
end

-- the demo stage is optional: with it the default burst point is its "Burst" mark, without it opts.cf decides
local lastBurst: CFrame? = nil
local function burstCF(): CFrame
	local st = workspace:FindFirstChild("VFXDemoStage")
	local m = st and st:FindFirstChild("Marks") and st.Marks:FindFirstChild("Burst")
	if m then lastBurst = CFrame.new(m.Position) end
	if lastBurst then return lastBurst end
	local o = st and st:GetAttribute("Origin")
	return (typeof(o) == "CFrame" and o or CFrame.identity) * CFrame.new(0, 0, -14)
end

-- flat ground sprite: VelocityPerpendicular + a tiny upward speed lays the particle flat on the floor
local FLAT = { Orientation = "VelocityPerpendicular", Speed = 0.01, Direction = "Top", Locked = true }
-- upright card (BUILD 45): the sprite turns round the world's up axis only.  From every player camera it looks like a
-- camera-facing sprite; from straight above it is edge-on.  Every big airborne body layer uses it, so the mass can
-- stand 3 R tall and the floor (the honest edge) is still what a top-down reader sees.
local UP = "FacingCameraWorldUp"
local function merge(a, b)
	local t = table.clone(a)
	for k, v in pairs(b) do t[k] = v end
	return t
end

local GROUP = "seal" -- set before each block: opts.only keeps one or more groups
local function tag(inst: Instance, src: string?)
	inst:SetAttribute("Group", GROUP)
	if src then inst:SetAttribute("Src", src) end
	return inst
end
-- emitter on a place texture: key = a key of X
local function E(parent: Instance, key: string, s)
	local x = X[key] or error("DemoExplosion: no place texture " .. tostring(key))
	s.Texture = "rbxassetid://" .. x[1]
	return tag(Kit.emitter(parent, s), x[2])
end
-- how a layer's particle count follows opts.radius: 1 = with the radius (edge layers), 0.5 = area layers, unset = constant
local function countScale(e: Instance, exp: number)
	e:SetAttribute("CountScale", exp)
	return e
end
local function twinkle(s)
	return { { 0, 0 }, { 0.1, s }, { 0.2, s * 0.25 }, { 0.35, s * 0.9 }, { 0.5, s * 0.2 }, { 0.68, s * 0.75 }, { 0.85, s * 0.15 }, { 1, 0 } }
end
-- an attachment whose +Y (emitter Direction "Top") points from `from` to `to`
local function aim(parent: Instance, name: string, from: Vector3, to: Vector3): Attachment
	local y = (to - from).Unit
	local x = y:Cross(math.abs(y.Y) > 0.95 and Vector3.xAxis or Vector3.yAxis).Unit
	return Kit.attachment(parent, name, CFrame.fromMatrix(from, x, y))
end
-- the sun's size steps over the charge (one particle, Life = SNAP): k = studs per unit; overshoot on each beat
local function sunSteps(k: number, snapTo: number?)
	local b1, b2, b3 = PULSES[1] / SNAP, PULSES[2] / SNAP, PULSES[3] / SNAP
	return { { 0, 0 }, { 0.03, 1.5 * k }, { b1, 1.5 * k }, { b1 + 0.02, 3.0 * k }, { b1 + 0.06, 2.5 * k }, { b2, 2.5 * k },
		{ b2 + 0.02, 4.3 * k }, { b2 + 0.06, 3.6 * k }, { b3, 3.6 * k }, { b3 + 0.02, 5.6 * k }, { b3 + 0.06, 4.8 * k },
		{ 0.93, 4.8 * k }, { 1, snapTo or 0.3 } }
end

----------------------------------------------------------------------------------------------------
-- build
----------------------------------------------------------------------------------------------------

local template, fizzleTemplate

local function buildGather(fx: Model)
	local root = fx.PrimaryPart

	-- G1 THE SEAL (flat on the floor, inside R).  ORB circles for the drawing, a MAINEXP swirl disc in umber under it
	-- as the dark partner on light floors, LOVE's broken ring whipping round on each beat.
	GROUP = "seal"
	local seal = Kit.attachment(root, "Seal", CFrame.new(0, 0.25, 0))
	local so = R / 0.97 -- ornate circle: its points reach 0.95 of Size -> 0.98 R
	local draw = function(s) return { { 0, s * 0.55 }, { 0.22, s }, { 0.9, s }, { 1, 0.4 } } end
	E(seal, "swirlDisc", merge(FLAT, { Name = "SealShade", Role = "dark support (seal, light floors)", Count = 1, Life = 0.98,
		Size = draw(R / 0.99), Rotation = { 0, 360 }, RotSpeed = 90, Transparency = { { 0, 1 }, { 0.2, 0.2 }, { 0.9, 0.2 }, { 1, 0.6 } },
		Color = C.umber, LE = 0, Brightness = 1, Delay = 0, ZOffset = 0, Tier = 1 }))
	E(seal, "sealOrnate", merge(FLAT, { Name = "SealOuterInk", Role = "dark support (seal lines)", Count = 1, Life = 0.98,
		Size = draw(so * 1.012), Rotation = 0, RotSpeed = 50, Transparency = { { 0, 1 }, { 0.12, 0 }, { 1, 0 } },
		Color = C.maroon, LE = 0, Brightness = 1, Delay = 0, ZOffset = 0.1, Tier = 1 }))
	E(seal, "sealOrnate", merge(FLAT, { Name = "SealOuter", Role = "primary (ground seal)", Count = 1, Life = 0.98,
		Size = draw(so), Rotation = 0, RotSpeed = 50, Transparency = { { 0, 1 }, { 0.12, 0 }, { 1, 0 } },
		Color = { { 0, C.orange }, { 0.6, C.amber }, { 1, C.gold } }, LE = -0.5, Brightness = 5, Delay = 0, ZOffset = 0.2, Tier = 1 }))
	E(seal, "sealNodes", merge(FLAT, { Name = "SealInner", Role = "secondary (seal)", Count = 1, Life = 0.9,
		Size = draw(0.6 * R / 0.82), Rotation = 0, RotSpeed = -130, Transparency = { { 0, 1 }, { 0.12, 0 }, { 1, 0 } },
		Color = C.gold, LE = 1, Brightness = 3, Delay = 0.08, ZOffset = 0.3, Tier = 1 }))
	-- rings drawn inward from R: the seal pulls energy in (ICESHOT thin swirl ring, LE 1 Br 25 there at size 9-13)
	E(seal, "thinSwirl", merge(FLAT, { Name = "SealDraw", Role = "secondary (seal draws in)", Life = 0.5,
		Size = { { 0, R / 0.9 }, { 1, 0.3 * R } }, Rotation = { 0, 360 }, RotSpeed = 300,
		Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 0.8, 0.5 }, { 1, 1 } }, Color = { { 0, C.amber }, { 1, C.goldWhite } }, LE = 1,
		Brightness = 4, Rate = 6, Delay = 0.05, Duration = 0.8, ZOffset = 0.25, Tier = 2 }))
	for i, t0 in ipairs(PULSES) do
		local s = (0.55 + 0.15 * i) * R / 0.92 -- outer extent 0.7 / 0.85 / 1.0 R
		E(seal, "brokenRing", merge(FLAT, { Name = "SealWhip" .. i, Role = "accent (beat " .. i .. ", seal)", Count = 1, Life = 0.3,
			Size = { { 0, s * 0.5 }, { 0.3, s }, { 1, s } }, Rotation = { 0, 360 }, RotSpeed = 400 + 250 * i,
			Transparency = { { 0, 0.2 }, { 0.5, 0.35 }, { 1, 1 } }, Color = { { 0, C.goldWhite }, { 1, C.amber } }, LE = 1,
			Brightness = 2 + i, Delay = t0, ZOffset = 0.35, Tier = 1 }))
	end

	-- G2 THE WARNING EDGE (unchanged idea, rev 5): a crisp line on R from the first frame to the hit, flaring on each
	-- beat and in the dip.  The line is the one own texture left; each flare adds the ICESHOT crisp ring (fringe inward).
	GROUP = "edge"
	local edge = tag(Kit.mesh(fx, "disc_planar", { Name = "EdgeWarn", Role = "primary (warning edge)", CFrame = CFrame.new(0, 0.16, 0),
		Scale = R, Delay = 0.02, Duration = HIT - 0.02, FadeIn = 0.2, Tier = 1 }), "own")
	Kit.decal(edge, { Name = "Ink", Texture = T.edgeInk, Color = C.maroon, Alpha = 0.4, ZIndex = 1 })
	Kit.decal(edge, { Name = "Line", Texture = T.edgeLine, Color = C.gold, Emissive = 6, EmissiveTint = C.amber, ZIndex = 2 })
	local edgeAt = Kit.attachment(root, "Edge", CFrame.new(0, 0.3, 0))
	local beatT = { PULSES[1], PULSES[2], PULSES[3], SNAP }
	for i, t0 in ipairs(beatT) do
		local last = i == 4
		local b = tag(Kit.mesh(fx, "disc_planar", { Name = "EdgeBeat" .. i, Role = "accent (warning rhythm)", CFrame = CFrame.new(0, 0.18, 0),
			Scale = R, Delay = t0, Duration = last and (HIT - SNAP) or 0.24, FadeIn = 0.02, FadeOut = last and 0.01 or 0.18, Tier = 1 }), "own")
		Kit.decal(b, { Name = "Line", Texture = T.edgeLine, Color = last and C.white or C.goldWhite, Emissive = 8 + 3 * i,
			EmissiveTint = C.gold, ZIndex = 3 })
		countScale(E(edgeAt, "crispRing", merge(FLAT, { Name = "EdgeFlare" .. i, Role = "accent (warning rhythm)", Count = 1,
			Life = last and (HIT - SNAP) or 0.24, Size = R / 0.92, Rotation = { 0, 360 },
			Transparency = last and { { 0, 0 }, { 1, 0 } } or { { 0, 0.1 }, { 0.3, 0.3 }, { 1, 1 } }, Color = last and C.white or C.gold,
			LE = 1, Brightness = 2 + i, Delay = t0, ZOffset = 0.3, Tier = 1 })), 0)
	end

	-- G3 THE AIRBORNE SUN: a white-hot hard disc (LOVE) inside a spike corona (ARZIE).  The corona body is amber at
	-- LE -1 over a rust twin (reads on light floors); a thin additive twin turns the other way so the spikes shimmer.
	GROUP = "sun"
	local sun = Kit.attachment(root, "Sun", CFrame.new(0, SUN_Y, 0))
	local kd, kc = 1 / 0.59, 1 / 0.40 -- disc radius -> Size; corona hole (0.37) sits just inside the disc edge
	E(sun, "glow", { Name = "SunGlow", Role = "secondary (light in the air)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(4.2, 2), Transparency = { { 0, 1 }, { 0.08, 0.78 }, { 0.9, 0.7 }, { 1, 0.9 } }, Color = C.amber, LE = 1,
		Brightness = 2, Delay = 0, ZOffset = 0.5, Tier = 1 })
	E(sun, "spikeRing", { Name = "CoronaInk", Role = "dark support (corona)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(kc * 1.07), Rotation = { 0, 360 }, RotSpeed = 40, Transparency = { { 0, 1 }, { 0.06, 0.1 }, { 0.9, 0.1 }, { 1, 0.7 } },
		Color = C.deepRust, LE = 0, Brightness = 1, Delay = 0, ZOffset = 1.0, Tier = 1 })
	E(sun, "spikeRing", { Name = "Corona", Role = "primary (sun corona)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(kc), Rotation = { 0, 360 }, RotSpeed = 40, Transparency = { { 0, 1 }, { 0.06, 0 }, { 0.9, 0 }, { 1, 0.5 } },
		Color = { { 0, C.orange }, { 0.5, C.amber }, { 1, C.gold } }, LE = -1, Brightness = 7, Delay = 0, ZOffset = 1.2, Tier = 1 })
	E(sun, "spikeRing", { Name = "CoronaGlint", Role = "accent (corona shimmer)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(kc * 0.94), Rotation = { 0, 360 }, RotSpeed = -70, Transparency = { { 0, 1 }, { 0.06, 0.45 }, { 0.9, 0.35 }, { 1, 1 } },
		Color = C.goldWhite, LE = 1, Brightness = 3, Delay = 0, ZOffset = 1.4, Tier = 2 })
	E(sun, "hardDisc", { Name = "SunBody", Role = "primary (sun body)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(kd * 1.12), Transparency = { { 0, 1 }, { 0.05, 0 }, { 1, 0 } }, Color = { { 0, C.orange }, { 1, C.amber } },
		LE = -1, Brightness = 6, Delay = 0, ZOffset = 1.6, Tier = 1 })
	E(sun, "hardDisc", { Name = "SunCore", Role = "primary (white-hot core)", Locked = true, Count = 1, Life = SNAP,
		Size = sunSteps(kd * 0.5), Transparency = { { 0, 1 }, { 0.05, 0 }, { 1, 0 } }, Color = { { 0, C.goldWhite }, { 1, C.white } },
		LE = 1, Brightness = 5, Delay = 0, ZOffset = 1.8, Tier = 1 })
	-- flame tongues leaving the sun's surface (CHARA-SLASH flames: LE -1.75, Br 5, VelocityParallel); more each beat
	local win = { { 0.03, PULSES[2], 2.2, 24 }, { PULSES[2], PULSES[3], 3.2, 38 }, { PULSES[3], 0.88, 4.3, 56 } }
	for i, w in ipairs(win) do
		local shell = Kit.carrier(fx, "SunShell" .. i, CFrame.new(0, SUN_Y, 0), Vector3.one * (w[3] * 2))
		E(shell, "flames", { Name = "SunFlames" .. i, Role = "secondary (sun surface)", Flipbook = "4x4", Shape = "Sphere",
			ShapeStyle = "Surface", ShapeInOut = "Outward", Orientation = "VelocityParallel", Speed = { 5, 11 }, Life = { 0.22, 0.38 },
			Size = { { 0, 0.8 }, { 0.4, 1.4 + 0.5 * i, 0.5 }, { 1, 0.5 } }, Color = { { 0, C.gold }, { 0.4, C.orange }, { 1, C.rust } },
			LE = -1.5, Brightness = 6, Rate = w[4], Delay = w[1], Duration = w[2] - w[1], ZOffset = 1.3, Tier = i == 1 and 2 or 1 })
		E(shell, "arcs", { Name = "SunArcs" .. i, Role = "accent (needles on the sun)", Flipbook = "4x4", FlipMode = "Random", Shape = "Sphere",
			ShapeStyle = "Surface", Locked = true, Life = { 0.07, 0.12 }, Size = { { 0, 2 + i }, { 1, 3 + i } }, Rotation = { 0, 360 },
			Color = C.goldWhite, LE = 0.4, Brightness = 12, Rate = 10 + 8 * i, Delay = w[1], Duration = w[2] - w[1], ZOffset = 2, Tier = 2 })
	end
	-- the three beats: a four-point star and a spiky burst (bigger each time); beats 2 and 3 throw flecks out
	for i, t0 in ipairs(PULSES) do
		local k = i / 3
		E(sun, "star4", { Name = "BeatStar" .. i, Role = "accent (beat " .. i .. ")", Locked = true, Count = 1, Life = 0.13 + 0.02 * i,
			Size = { { 0, 4 }, { 0.2, 10 + 16 * k }, { 1, 0 } }, Rotation = { -8, 8 }, Color = C.goldWhite, LE = 1, Brightness = 7,
			Delay = t0, ZOffset = 2.4, Tier = 1 })
		E(sun, "spikyBurst", { Name = "BeatBurst" .. i, Role = "accent (beat " .. i .. ")", Locked = true, Count = 1, Life = 0.2,
			Size = { { 0, 2 }, { 0.3, 6 + 5 * k }, { 1, 7 + 6 * k } }, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.4, 0.2 }, { 1, 1 } },
			Color = { { 0, C.goldWhite }, { 1, C.amber } }, LE = 0.5, Brightness = 8, Delay = t0, ZOffset = 2.2, Tier = 1 })
		if i > 1 then
			E(sun, "flecks", { Name = "BeatFlecks" .. i, Role = "accent (beat " .. i .. ")", Flipbook = "4x4", FlipMode = "Random",
				Count = 8 * i, Life = { 0.14, 0.22 }, Speed = { 45, 85 }, Drag = 7, Spread = 180, Orientation = "VelocityParallel",
				Size = { { 0, 2.2 }, { 1, 0.6 } }, Squash = 1.5, Color = { { 0, C.goldWhite }, { 1, C.amber } }, LE = 1, Brightness = 12,
				Delay = t0, ZOffset = 2, Tier = 1 })
		end
	end
	tag(Kit.light(sun, { Name = "ChargeLight", Color = C.gold, Range = 16, Peak = 2.4, Delay = 0.05, In = 0.6, Hold = 0.2, Out = 0.1, Tier = 2 }))
	-- BUILD 42: each beat also throws a shaft of strands from the sun into the sky, taller each time (12 / 21 / 31
	-- studs): the count reads at any distance and from the side, and the third shaft announces the pillar
	local shaftFoot = Kit.attachment(root, "ShaftFoot", CFrame.new(0, SUN_Y, 0))
	for i, t0 in ipairs(PULSES) do
		local shaftTop = Kit.attachment(root, "ShaftTop" .. i, CFrame.new(0, SUN_Y + 3 + 9.5 * i, 0))
		tag(Kit.beam(root, shaftFoot, shaftTop, { Name = "BeatShaft" .. i, Role = "accent (beat " .. i .. ", shaft into the sky)",
			Texture = "rbxassetid://" .. X.strands[1], TextureMode = "Wrap", TextureLength = 10, TextureSpeed = 5, Segments = 2,
			Width0 = 2.2 + 0.9 * i, Width1 = 0.5, FaceCamera = true, Transparency = { { 0, 0.2 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, C.white }, { 1, C.gold } }, LE = 1, Brightness = 3, ZOffset = 1.5, Delay = t0, Duration = 0.2, WidthIn = 0.03,
			WidthOut = 0.15, Tier = 1 }), X.strands[2])
	end

	-- G4 THE SEAL FEEDS THE SUN.  Feet stand on the seal at uneven angles and radii (0.45-0.85 R).  From each foot a
	-- strand (Beam, AQUA-AURA strip, flowing toward the sun) rises with a swirl and bends into the sun's underside: the
	-- silhouette is a goblet of light, not a cage.  Flame licks (LQ) and sparkles (MAINEXP) ride the same lines.
	-- Three sets: 4 feet from the start, 3 more on beat 2, 4 more on beat 3.
	GROUP = "feed"
	local sunPos = Vector3.new(0, SUN_Y - 1.2, 0)
	local sink = Kit.attachment(root, "FeedSink", CFrame.fromMatrix(sunPos, Vector3.yAxis, Vector3.xAxis)) -- X = up: the curve hangs below the sun
	local SETS = { { 0.03, 4, 0.2 }, { PULSES[2], 3, 1.1 }, { PULSES[3], 4, 2.3 } } -- start, feet, angle phase
	local n = 0
	for si, st in ipairs(SETS) do
		for j = 1, st[2] do
			n += 1
			local a = (j - 1 + 0.35 * math.sin(n * 2.4)) / st[2] * math.pi * 2 + st[3]
			local rr = R * (0.45 + 0.4 * ((n * 37) % 11) / 10)
			local out = Vector3.new(math.cos(a), 0, math.sin(a))
			local pos = out * rr + Vector3.new(0, 0.3, 0)
			local lean = (Vector3.yAxis + 0.5 * Vector3.yAxis:Cross(out) + 0.3 * out).Unit
			local y = (out - out:Dot(lean) * lean).Unit
			local foot = Kit.attachment(root, "Foot" .. n, CFrame.fromMatrix(pos, lean, y))
			local t0, t1 = st[1], SNAP + 0.03
			local wide = 1.5 + 0.5 * si + 0.4 * (n % 3)
			if n % 2 == 1 then
				tag(Kit.beam(root, foot, sink, { Name = "FeedShade" .. si, Role = "dark support (feed, light floors)",
					Texture = "rbxassetid://" .. X.wisps[1], TextureMode = "Wrap", TextureLength = 7, TextureSpeed = 1.6, Segments = 14,
					Width0 = wide * 1.5, Width1 = 1.1, Curve0 = 4 + 1.2 * si, Curve1 = 3, FaceCamera = true,
					Transparency = { { 0, 0.5 }, { 0.2, 0.15 }, { 0.85, 0.1 }, { 1, 0.4 } }, Color = { { 0, C.deepRust }, { 1, C.rust } }, LE = 0,
					Brightness = 1, ZOffset = 0.2, Delay = t0, Duration = t1 - t0, WidthIn = 0.1, WidthOut = 0.07, Tier = 1 }), X.wisps[2])
			end
			tag(Kit.beam(root, foot, sink, { Name = "FeedStrand" .. si, Role = "primary (the seal feeds the sun)",
				Texture = "rbxassetid://" .. X.strands[1], TextureMode = "Wrap", TextureLength = 6, TextureSpeed = 2.6, Segments = 14,
				Width0 = wide, Width1 = 0.8, Curve0 = 4 + 1.2 * si, Curve1 = 3, FaceCamera = true,
				Transparency = { { 0, 0.7 }, { 0.2, 0.2 }, { 0.85, 0.1 }, { 1, 0.5 } }, Color = { { 0, C.orange }, { 0.6, C.amber }, { 1, C.gold } },
				LE = 0.35, Brightness = 3, ZOffset = 0.6, Delay = t0, Duration = t1 - t0, WidthIn = 0.08, WidthOut = 0.07, Tier = 1 }), X.strands[2])
			local to = Vector3.new(0, SUN_Y, 0)
			local at = aim(root, "FootAim" .. n, pos, to)
			local dist = (to - pos).Magnitude
			E(at, "licks", { Name = "FeedLicks" .. si, Role = "secondary (flame torn off the seal)", Flipbook = "4x4", Orientation = "VelocityParallel",
				Speed = { dist / 0.42, dist / 0.34 }, Spread = 4, Life = { 0.3, 0.36 }, Size = { { 0, 0.7 }, { 0.4, 2.2, 0.5 }, { 1, 0.9 } },
				Color = { { 0, C.gold }, { 0.5, C.orange }, { 1, C.orange } }, LE = -1, Brightness = 8, Rate = 7, Delay = t0, Duration = 0.86 - t0,
				ZOffset = 0.8, Tier = 1 })
			E(at, "star12", { Name = "FeedSparks" .. si, Role = "accent (feed sparks)", Speed = { dist / 0.34, dist / 0.26 }, Spread = 7,
				Life = { 0.24, 0.3 }, Size = { { 0, 0.4 }, { 0.3, 1.1, 0.3 }, { 1, 0.3 } }, Rotation = { 0, 90 }, Color = C.goldWhite, LE = 1,
				Brightness = 12, Rate = 9, Delay = t0, Duration = 0.86 - t0, ZOffset = 1, Tier = 2 })
		end
	end
	-- rocks and dark dust leave the floor inside the seal (LOVE Rocks, MAINEXP smoke): the dark partners of the feed
	local floor = Kit.carrier(fx, "SealFloor", CFrame.new(0, 0.4, 0), Vector3.new(R * 1.4, 0.3, R * 1.4))
	countScale(E(floor, "rocks", { Name = "LiftRocks", Role = "dark support (feed)", Flipbook = "2x2", FlipMode = "Random", Shape = "Box",
		ShapeStyle = "Volume", Direction = "Top", Life = { 0.5, 0.8 }, Speed = { 5, 12 }, Spread = 12, Accel = Vector3.new(0, 6, 0),
		RotSpeed = { -200, 200 }, Rotation = { 0, 360 }, Size = { { 0, 0.7, 0.25 }, { 1, 0.5, 0.2 } }, Color = "#5a3a2a", LE = 0, Brightness = 1,
		Rate = 14, Delay = 0.1, Duration = 0.75, ZOffset = 0.5, Tier = 1 }), 0.5)
	countScale(E(floor, "rocks", { Name = "LiftRocks3", Role = "dark support (beat 3)", Flipbook = "2x2", FlipMode = "Random", Shape = "Box",
		ShapeStyle = "Volume", Direction = "Top", Count = 18, Life = { 0.45, 0.7 }, Speed = { 16, 30 }, Spread = 12, Accel = Vector3.new(0, -30, 0),
		RotSpeed = { -300, 300 }, Rotation = { 0, 360 }, Size = { { 0, 0.9, 0.3 }, { 1, 0.6, 0.2 } }, Color = "#4a2c20", LE = 0, Brightness = 1,
		Delay = PULSES[3], ZOffset = 0.5, Tier = 1 }), 0.5)
	countScale(E(floor, "smoke", { Name = "SealDust", Role = "dark support (feed, light floors)", Flipbook = "8x8", Shape = "Box", ShapeStyle = "Volume",
		Direction = "Top", Life = { 0.6, 0.9 }, Speed = { 3, 7 }, Spread = 10, Accel = Vector3.new(0, 5, 0), Rotation = { 0, 360 },
		Size = { { 0, 1.8 }, { 1, 4.2, 0.8 } }, Transparency = { { 0, 1 }, { 0.2, 0.4 }, { 1, 1 } }, Color = { { 0, C.deepRust }, { 1, C.umber } },
		LE = 0, Brightness = 1, Rate = 14, Delay = 0.05, Duration = 0.8, ZOffset = -0.5, Tier = 1 }), 0.5)

	-- G5 THE DIP (0.92): a black pinch closes on the sun, flecks rush in, one thin white star is left
	GROUP = "sun"
	E(sun, "blackBurst", { Name = "Pinch", Role = "dark support (dip)", Locked = true, Count = 1, Life = HIT - SNAP,
		Size = { { 0, 16 }, { 1, 3 } }, Rotation = { 0, 360 }, Transparency = { { 0, 0.4 }, { 1, 0 } }, Color = C.black, LE = 0, Brightness = 0,
		Delay = SNAP, ZOffset = 1.9, Tier = 1 })
	E(sun, "star12", { Name = "DipStar", Role = "accent (dip)", Locked = true, Count = 1, Life = HIT - SNAP, Size = { { 0, 8 }, { 1, 1.5 } },
		Rotation = 0, Color = C.white, LE = 1, Brightness = 12, Delay = SNAP, ZOffset = 2.5, Tier = 1 })
	local dshell = Kit.carrier(fx, "DipShell", CFrame.new(0, SUN_Y, 0), Vector3.one * 22)
	E(dshell, "flecks", { Name = "DipFlecks", Role = "accent (dip)", Flipbook = "4x4", FlipMode = "Random", Shape = "Sphere", ShapeStyle = "Surface",
		ShapeInOut = "Inward", Orientation = "VelocityParallel", Count = 18, Life = { 0.07, 0.09 }, Speed = { 110, 130 },
		Size = { { 0, 0.8 }, { 1, 2.4 } }, Squash = 1.5, Color = C.goldWhite, LE = 1, Brightness = 12, Delay = SNAP - 0.03, ZOffset = 2, Tier = 1 })
end

local function buildHit(fx: Model)
	local root = fx.PrimaryPart
	local c = Kit.attachment(root, "HitCore", CFrame.new(0, CORE_Y, 0))
	local g = Kit.attachment(root, "HitGround", CFrame.new(0, 0.3, 0))
	local function H(parent, key, s)
		s.Delay = s.Delay or HIT
		return E(parent, key, s)
	end

	-- BAND 1 (< 0.2 s): the flash and the needles.  LOVE: Flash 29.4 x5 life 0.2; needles 76.5 x30 life 0.15;
	-- MAINEXP: Flares8 15 -> 0 in 0.1 s at Br 30.  Ours: the whiteout hangs in the air around the sun (above the floor
	-- is free); its dense part (0.4 x Size) stays inside R.
	GROUP = "hit"
	-- BUILD 45: the whiteout is THREE FRAMES (0.05 s at 60 fps) and then it is gone at full size, so the body under it
	-- (born big and coloured, below) is what the eye lands on.  Before: 0.16 s of glow plus a white-hot puff ball 24
	-- studs wide plus near-white fire: no colour in the frame until hit + 0.13 s (d2xa, BUILD 44 at 0.25x).
	-- BUILD 47 (Phase B, pair shot d2yb at 0.25x beside LOVE): BUILD 46's three frames were one round white ball with the
	-- same hairline needles standing still for 0.13 s; LOVE's flash is a torn shape that changes on every frame (sheets in
	-- random planes, blades, pieces).  Now: a smaller soft core, SIXTEEN TORN SHEETS in random planes (LOVE's `Impact`
	-- recipe: 15 sheets, VelocityPerpendicular, 0 -> 29.4 -> 0 in 0.1 s at its 18-stud radius; ours 14 -> 25 -> 13 in three
	-- or four frames), five gold lobes of the same sheet IN FRONT of the white (the tint inside), seven dark shards
	-- crossing it, blades thrown out of it, and half as many needles that live five frames instead of nine.  Measured
	-- on d2yp4 (0.25x): white 5.5 % of the half-frame box against 3.9 % for BUILD 46 and 2.0 % for charge beat 3.
	H(c, "glow", { Name = "Flash", Role = "primary (whiteout core, 3 frames)", Count = 1, Life = 0.05, Size = { { 0, 18 }, { 1, 12 } },
		Color = { { 0, C.white }, { 1, C.goldWhite } }, LE = 1, Brightness = 5, ZOffset = 5, Tier = 1 })
	H(c, "sheets", { Name = "FlashSheets", Role = "primary (whiteout: torn sheets in random planes, 3 frames)", Count = 16, Life = { 0.045, 0.06 },
		Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Size = { { 0, 14 }, { 0.4, 25, 6 }, { 1, 13 } }, Rotation = { 0, 360 },
		Color = { { 0, C.white }, { 1, C.goldWhite } }, LE = 0.6, Brightness = 5, ZOffset = 4.5, Tier = 1 })
	H(c, "sheets", { Name = "FlashLobes", Role = "secondary (gold lobes inside the whiteout)", Count = 5, Life = { 0.06, 0.09 },
		Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Size = { { 0, 4 }, { 0.5, 12, 3 }, { 1, 8 } }, Rotation = { 0, 360 },
		Color = { { 0, C.gold }, { 1, C.amber } }, LE = -0.5, Brightness = 6, ZOffset = 5.6, Tier = 1 })
	H(c, "flares8", { Name = "FlashStar", Role = "accent (flash)", Count = 1, Life = 0.08, Size = { { 0, 16 }, { 1, 0 } }, Rotation = { 0, 360 },
		Color = C.goldWhite, LE = 1, Brightness = 6, ZOffset = 5, Tier = 1 })
	-- dark shards ACROSS the whiteout (in front of it: ZOffset 6.5); born small and fast so frame 1 has no black hole
	H(c, "shards", { Name = "FlashInk", Role = "dark support (dark shards across the whiteout)", Flipbook = "4x4", FlipMode = "Random", Count = 7,
		Life = { 0.07, 0.11 }, Speed = { 130, 250 }, Spread = 180, Drag = 9, Orientation = "VelocityParallel", Size = { { 0, 1.2 }, { 0.35, 4.4, 1 }, { 1, 2.4 } },
		Color = "#1a0a05", LE = 0, Brightness = 1, ZOffset = 6.5, Tier = 1 })
	-- LOVE `impat` blades: speed 273-477, drag 12.1, life 0.08-0.17, size 0 -> 8.8 -> 0; ours x 0.58, in the upper hemisphere
	-- BUILD 48: drag 12 -> 7, life 0.08-0.14 -> 0.06-0.1, all round (at 0.25x beside LOVE, d2yf, BUILD 47's blades stopped
	-- after two frames and stood as a bunch of white feathers on one side for three more)
	H(c, "blades", { Name = "Blades", Role = "accent (blades thrown out of the flash)", Count = 14, Life = { 0.06, 0.1 }, Speed = { 150, 260 },
		Drag = 7, Spread = 180, Orientation = "VelocityParallel", Size = { { 0, 0 }, { 0.38, 5.2, 1 }, { 1, 0 } }, Color = { { 0, C.white }, { 1, C.gold } },
		LE = 1, Brightness = 5, ZOffset = 3, Tier = 1 })
	-- BUILD 48: a gold torn halo round the white, behind it.  On the dark backdrop of the first line-up
	-- (d2y_lineup_v1_b47_dark_crop.jpg) the hit cell was a white ball again: the white sheets' rims, the negative-LE
	-- lobes and the ink do not read on black.  Additive gold does.
	H(c, "sheets", { Name = "FlashHalo", Role = "secondary (gold torn halo round the whiteout)", Count = 8, Life = { 0.05, 0.08 },
		Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Size = { { 0, 16 }, { 0.5, 31, 6 }, { 1, 17 } }, Rotation = { 0, 360 },
		Color = { { 0, C.gold }, { 1, C.orange } }, LE = 1, Brightness = 3.5, ZOffset = 4, Tier = 1 })
	-- BUILD 48: soft warm light over the body.  Pair flags after revision 1: DIM beside LOVE at the matched radius (gain
	-- + 4.7 against + 8.1) and HARD EDGES at the default radius (local contrast 3.0 against 1.78): every body layer is a
	-- crisp negative-LE shape, LOVE lays three soft glows in FRONT of its cloud (`r`: LE 1, Br 6, 2.3 -> 25.6 studs,
	-- life 0.6-1.67 s).  Ours: three, x 0.58, amber, weaker, in front (BUILD 45's glow BEHIND the bloom could not be seen).
	H(c, "glow", { Name = "HeatVeil", Role = "secondary (soft warm light over the body)", Count = 3, Life = { 0.6, 1.0 }, Speed = { 2, 6 }, Spread = 30,
		Size = { { 0, 4 }, { 0.1, 8 }, { 0.3, 11 }, { 1, 14 } }, Transparency = { { 0, 1 }, { 0.07, 0.6 }, { 0.2, 0.45 }, { 0.5, 0.6 }, { 0.8, 0.9 }, { 1, 1 } },
		Color = { { 0, C.gold }, { 0.4, C.amber }, { 1, C.rust } }, LE = 1, Brightness = 2, Delay = HIT + 0.03, ZOffset = 3, Tier = 1 })
	H(c, "needle", { Name = "Needles", Role = "accent (needles)", Count = 14, Life = { 0.06, 0.09 }, Size = { { 0, 7 }, { 1, 17 } },
		Squash = 4.2, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.5, 0.3 }, { 1, 1 } }, Color = C.goldWhite, LE = 1, Brightness = 5,
		ZOffset = 4, Tier = 1 })
	-- BUILD 45: the spiky burst is the coloured rim of the hit body (was LE 0.5 near-white, 27 studs, in front of everything)
	H(c, "spikyBurst", { Name = "Burst", Role = "secondary (spiky rim of the hit body)", Count = 2, Life = 0.2, Size = { { 0, 9 }, { 0.35, 17 }, { 1, 20 } },
		Rotation = { 0, 360 }, RotSpeed = 40, Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.5, C.amber }, { 1, C.orange } },
		LE = -0.75, Brightness = 6, ZOffset = 0.2, Tier = 1 })
	-- ink stamp, 3 frames: the same burst in black behind the flash (light floors and bright skies)
	H(c, "spikyBurst", { Name = "InkStamp", Role = "dark support (ink, 3 frames)", Count = 1, Life = 0.06, Size = 27, Rotation = { 0, 360 },
		Color = C.black, LE = 0, Brightness = 0, ZOffset = -1, Tier = 1 })
	H(c, "flecks", { Name = "Flecks", Role = "accent (needles)", Flipbook = "4x4", FlipMode = "Random", Count = 30, Life = { 0.15, 0.25 },
		Speed = { 90, 180 }, Drag = 8, Spread = 180, Orientation = "VelocityParallel", Size = { { 0, 2.6 }, { 1, 1 } }, Squash = 1.5,
		Color = { { 0, C.white }, { 1, C.gold } }, LE = 1, Brightness = 12, ZOffset = 2, Tier = 1 })

	-- THE PILLAR (above the floor is free): strands of light about 3 R tall (Beams), fire climbing a column
	local foot = Kit.attachment(root, "PillarFoot", CFrame.new(0, 0.5, 0))
	local top = Kit.attachment(root, "PillarTop", CFrame.new(0, 3.2 * R, 0))
	tag(Kit.beam(root, foot, top, { Name = "PillarCore", Role = "primary (pillar, white-hot)", Texture = "rbxassetid://" .. X.strands[1],
		TextureMode = "Wrap", TextureLength = 16, TextureSpeed = 9, Segments = 4, Width0 = 5, Width1 = 1.5, FaceCamera = true,
		Transparency = { { 0, 0.3 }, { 0.15, 0 }, { 0.7, 0.15 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.goldWhite } }, LE = 1, Brightness = 4,
		-- BUILD 47: 0.22 s -> 0.13 s and a faster texture (at 0.25x it stood as one still white hairline for 0.2 s)
		ZOffset = 2, Delay = HIT, Duration = 0.13, WidthIn = 0.03, WidthOut = 0.09, Tier = 1 }), X.strands[2])
	tag(Kit.beam(root, foot, top, { Name = "PillarBody", Role = "primary (pillar body)", Texture = "rbxassetid://" .. X.wisps[1],
		TextureMode = "Wrap", TextureLength = 20, TextureSpeed = 3.5, Segments = 4, Width0 = 13, Width1 = 5, FaceCamera = true,
		Transparency = { { 0, 0.2 }, { 0.15, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.5, C.orange }, { 1, C.rust } }, LE = -1,
		Brightness = 6, ZOffset = 1, Delay = HIT, Duration = 0.6, WidthIn = 0.04, WidthOut = 0.45, Tier = 1 }), X.wisps[2])
	-- THE HIT BODY (BUILD 45).  The lead's reading of d2w_lineup_b44.jpg: "a flat white ball with rays ... no colour and
	-- no inside at the one moment everybody looks".  Cause, seen on a texture wall (d2x, 2026-12-05): the fire flipbooks
	-- used for the mass (87962185594365, 16860226897, 16860307403) draw a shape a QUARTER of their cell wide and are
	-- empty after 7 of 16 frames, so the fireball was a cluster of small pieces under a white veil.  The body is now
	-- built from the place's FULL-CELL cloud textures at negative LightEmission, two or three copies each, born at 70 %
	-- of their size on the cue frame: CARNAGE's mottled burst in rust (speckled shell), LOVE's smoke cloud in orange
	-- (billows), CARNAGE's fire-cloud ring in gold (the inner structure), round a white-hot hard disc about a third of
	-- the body wide.  All of the big sprites are UPRIGHT cards (FacingCameraWorldUp): full from every player camera,
	-- edge-on from straight above, so a tall mass never covers the floor edge for a top-down reader.
	H(c, "mottled", { Name = "BodyEmber", Role = "primary (hit body: rust speckle shell)", Orientation = UP, Count = 2, Life = { 0.5, 0.65 },
		Speed = { 0, 3 }, Spread = 180, Size = { { 0, 9 }, { 0.12, 12 }, { 1, 13 } }, Rotation = { 0, 360 }, RotSpeed = { -30, 30 },
		Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Color = { { 0, C.orange }, { 0.4, C.rust }, { 1, C.deepRust } }, LE = -1.5, Brightness = 5,
		ZOffset = 0, Tier = 1 })
	H(c, "cloud", { Name = "BodyCloud", Role = "primary (hit body: orange fire cloud)", Orientation = UP, Count = 2, Life = { 0.45, 0.6 },
		Speed = { 0, 4 }, Spread = 180, Size = { { 0, 7.5 }, { 0.12, 10.5 }, { 1, 12 } }, Rotation = { 0, 360 }, RotSpeed = { -40, 40 },
		Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.4, C.orange }, { 1, C.rust } }, LE = -1, Brightness = 6,
		ZOffset = 1.0, Tier = 1 })
	H(c, "fireRing", { Name = "BodyGold", Role = "primary (hit body: gold fire, inner structure)", Orientation = UP, Count = 3, Life = { 0.4, 0.55 },
		Speed = { 0, 4 }, Spread = 180, Size = { { 0, 7 }, { 0.12, 10 }, { 1, 11.5 } }, Rotation = { 0, 360 }, RotSpeed = { -50, 50 },
		Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.5, C.amber }, { 1, C.orange } }, LE = -0.75, Brightness = 6,
		ZOffset = 1.8, Tier = 1 })
	-- the white-hot core: a hard disc (LOVE) whose disc is 0.59 of Size -> 4 studs across, plus three small fire puffs
	H(c, "hardDisc", { Name = "HotCore", Role = "primary (white-hot core, a third of the body)", Count = 1, Life = 0.3, Size = { { 0, 3.4 }, { 0.5, 2.6 }, { 1, 0.6 } },
		Color = { { 0, C.white }, { 1, C.goldWhite } }, LE = 1, Brightness = 5, ZOffset = 2.6, Tier = 1 })
	-- BUILD 47: 3 puffs of 3 -> 4.5 became 5 of 3.2 -> 5.2 that live 0.1 s longer (pair flag NO HOT CORES beside LOVE)
	H(c, "firePuffs", { Name = "FireCore", Role = "primary (white-hot centre)", Flipbook = "4x4", Count = 5, Life = { 0.3, 0.45 }, Speed = { 3, 9 },
		Spread = 180, Size = { { 0, 3.2 }, { 1, 5.2, 0.8 } }, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.goldWhite } }, LE = 1, Brightness = 4, ZOffset = 2.3, Tier = 1 })
	-- dark pieces INSIDE the light (LOVE's shard shapes in umber, in front of the body and behind the core) and dark
	-- ember matter round it (CARNAGE's speckle burst in soot, behind the body): the partners the line-up lacked
	H(c, "shards", { Name = "HitInk", Role = "dark support (dark pieces inside the body)", Flipbook = "4x4", FlipMode = "Random", Count = 9,
		Life = { 0.3, 0.45 }, Speed = { 25, 70 }, Spread = 180, Drag = 6, Orientation = "VelocityParallel", Size = { { 0, 4.2, 0.8 }, { 1, 2 } },
		Transparency = { { 0, 0.1 }, { 0.7, 0.2 }, { 1, 1 } }, Color = "#241008", LE = 0, Brightness = 1, ZOffset = 1.6, Tier = 1 })
	H(c, "mottled", { Name = "DarkEmber", Role = "dark support (dark ember matter round the body)", Orientation = UP, Count = 2, Life = { 0.6, 0.85 },
		Speed = { 2, 8 }, Spread = 60, Size = { { 0, 9 }, { 0.3, 13 }, { 1, 14.5 } }, Rotation = { 0, 360 }, RotSpeed = { -25, 25 },
		Transparency = { { 0, 0.3 }, { 0.4, 0.15 }, { 1, 1 } }, Color = { { 0, C.deepRust }, { 1, C.soot } }, LE = 0, Brightness = 1, ZOffset = -1, Tier = 1 })

	-- THE BLOOM CLIMBS (BUILD 45): mass goes UP, not out (the radius is a gameplay read).  The same cloud textures as
	-- upright cards leave a box 0.7-1.8 R above the floor and climb (drag 3): the dense body is about 1.1 R wide and
	-- reaches 2.5-3 R above the floor at hit + 0.3 s.  Flame puffs (ICESHOT) ride on top as the flame tips.
	-- (first stills of BUILD 45: twelve big gold flame puffs in FRONT of the clouds made one flat lemon flame, and the
	-- climb left the d65 frame at hit + 0.3 s.  Now the gold fire-cloud is the front layer, the flame puffs sit behind it in
	-- amber-to-rust and show only at the silhouette, and the box is lower and slower: dense top about 2.8 R at hit + 0.3 s.)
	local rise = Kit.carrier(fx, "Rise", CFrame.new(0, 1.1 * R, 0), Vector3.new(0.5 * R, 0.9 * R, 0.5 * R))
	H(rise, "cloud", { Name = "RiseCloud", Role = "primary (bloom: fire cloud climbs)", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP,
		Count = 5, Life = { 0.55, 0.8 }, Speed = { 16, 36 }, Drag = 3, Spread = 6, Size = { { 0, 5.5 }, { 0.25, 8.5 }, { 1, 10 } }, Rotation = { 0, 360 },
		RotSpeed = { -30, 30 }, Transparency = { { 0, 0 }, { 0.55, 0.1 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.4, C.orange }, { 1, C.rust } },
		LE = -1, Brightness = 6, ZOffset = 1.0, Tier = 1 })
	H(rise, "fireRing", { Name = "RiseGold", Role = "primary (bloom: gold fire climbs)", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP,
		Count = 5, Life = { 0.5, 0.75 }, Speed = { 16, 38 }, Drag = 3, Spread = 6, Size = { { 0, 5 }, { 0.25, 7.5 }, { 1, 9 } }, Rotation = { 0, 360 },
		RotSpeed = { -40, 40 }, Transparency = { { 0, 0 }, { 0.55, 0.1 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.45, C.amber }, { 1, C.orange } },
		LE = -0.75, Brightness = 6, ZOffset = 1.8, Tier = 1 })
	H(rise, "firePuffs", { Name = "RiseFlames", Role = "primary (bloom: flame tips)", Flipbook = "4x4", Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
		Orientation = UP, Count = 7, Life = { 0.45, 0.7 }, Speed = { 20, 44 }, Drag = 3, Spread = 9, Size = { { 0, 4 }, { 0.3, 7.5, 1 }, { 1, 8.5 } },
		Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.35, C.orange }, { 0.7, C.rust }, { 1, C.deepRust } }, LE = -1.25, Brightness = 5,
		ZOffset = 0.1, Tier = 1 })
	-- dark smoke BEHIND the bloom from the first frames (MAINEXP's puffs, rust to soot): it shows at the silhouette's
	-- edge and above the crown and never in front of the fire (ZOffset -2.5; BUILD 43 found that limit)
	H(rise, "smoke", { Name = "BloomSmoke", Role = "dark support (smoke behind the bloom)", Flipbook = "8x8", Shape = "Box", ShapeStyle = "Volume",
		Direction = "Top", Orientation = UP, Count = 9, Life = { 0.9, 1.4 }, Speed = { 20, 46 }, Drag = 3, Spread = 14,
		Size = { { 0, 6 }, { 0.3, 10.5 }, { 1, 13 } }, Rotation = { 0, 360 }, RotSpeed = { -20, 20 },
		Transparency = { { 0, 0.5 }, { 0.15, 0.1 }, { 0.6, 0.25 }, { 1, 1 } }, Color = { { 0, "#7a3414" }, { 0.3, "#3c1a10" }, { 1, C.soot } }, LE = 0,
		Brightness = 1, Delay = HIT + 0.04, ZOffset = -2.5, Tier = 1 })
	-- fire thrown up out of the body (FIREBALL blobs along their velocity)
	H(c, "fireBlobs", { Name = "FireBlobs", Role = "secondary (fire thrown up)", Flipbook = "4x4", Count = 14, Life = { 0.5, 0.85 },
		Speed = { 30, 70 }, Spread = 32, Drag = 4, Orientation = "VelocityParallel", Size = { { 0, 2.5 }, { 0.4, 6.5, 1.5 }, { 1, 3 } },
		Color = { { 0, C.gold }, { 0.4, C.amber }, { 1, C.orange } }, LE = -0.8, Brightness = 6, ZOffset = 1.2, Tier = 1 })
	-- THE CROWN (hit + 0.1): the top of the climb opens into a crown 2.2-2.8 R up, no wider than the body under it
	local cap = Kit.carrier(fx, "Cap", CFrame.new(0, 2.0 * R, 0), Vector3.new(0.7 * R, 3, 0.7 * R))
	H(cap, "fireRing", { Name = "CrownFire", Role = "primary (crown of the bloom)", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP,
		Count = 3, Life = { 0.5, 0.75 }, Speed = { 8, 18 }, Spread = 25, Drag = 2, Rotation = { 0, 360 }, RotSpeed = { -40, 40 },
		Size = { { 0, 3.5 }, { 0.4, 7.5 }, { 1, 9 } }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
		Color = { { 0, C.gold }, { 0.4, C.amber }, { 0.8, C.orange }, { 1, C.rust } }, LE = -0.75, Brightness = 6, Delay = HIT + 0.1, ZOffset = 0.8, Tier = 1 })
	H(cap, "fireRing", { Name = "CapDark", Role = "dark support (crown)", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP, Count = 2,
		Life = { 0.8, 1.1 }, Speed = { 4, 10 }, Spread = 30, Rotation = { 0, 360 }, RotSpeed = { -20, 20 }, Size = { { 0, 5 }, { 1, 11.5, 1 } },
		Transparency = { { 0, 0.5 }, { 0.3, 0.2 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, C.deepRust }, { 1, C.umber } }, LE = 0, Brightness = 1,
		Delay = HIT + 0.14, ZOffset = -1.5, Tier = 1 })
	-- (BUILD 45 had a soft amber glow 40 studs wide behind the bloom, "light in the air".  It could not be seen on any
	-- still, at three strengths, so BUILD 46 drops it: a layer nobody can find on a frame is not a layer.)

	-- THE FLOOR (honest edge).  Everything bright on the ground ends on R: the ICESHOT crisp ring runs out, LANDS on
	-- R at 0.11 s and holds (extent 0.92 x Size = R); MAINEXP's swirl disc and crescents and CARNAGE's mottled burst
	-- fill the disc behind it and stop there.  A black ring flat on the floor is the ink for 3 frames.
	GROUP = "ground"
	local sf = R / 0.92
	-- BUILD 47: THE EDGE LINE LIES ON THE FLOOR AGAIN.  BUILD 45-46 drew the three edge rings 3.6 R toward the camera
	-- (ZOffset) so that they showed through the fire; a ZOffset also moves the depth test, so the ring was painted over
	-- any character standing within 38 studs in front of it.  With a floor-level ZOffset the engine's depth test does the
	-- honest thing by itself: fire can cover a piece of the ring only where it really stands between the camera and that
	-- piece of floor.  Filmed with a rig on the ring (d2yp3_p2_edge.jpg): third person outside and inside and a tilted
	-- top camera read the near half from hit + 0.11 s; from STRAIGHT above (45 studs) the airborne mass still hides
	-- the line from about hit + 0.15 to + 0.6 s (upright cards 20 studs wide project as lines).
	local EDGE_Z = 0.6
	countScale(H(g, "crispRing", merge(FLAT, { Name = "ShockInk", Role = "dark support (edge)", Count = 1, Life = 0.36,
		Size = { { 0, 0.3 * sf }, { 0.3, sf * 0.985 }, { 1, sf * 0.985 } }, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
		Color = C.maroon, LE = 0, Brightness = 1, ZOffset = EDGE_Z - 0.15, Tier = 1 })), 0)
	countScale(H(g, "crispRing", merge(FLAT, { Name = "ShockFront", Role = "primary (the edge: lands on R and holds)", Count = 2, Life = 0.36,
		Size = { { 0, 0.3 * sf }, { 0.3, sf }, { 1, sf } }, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.6, 0 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.4, C.goldWhite }, { 1, C.gold } }, LE = 1, Brightness = 4, ZOffset = EDGE_Z, Tier = 1 })), 0)
	H(g, "blackBurst", merge(FLAT, { Name = "GroundInk", Role = "dark support (ink, 3 frames)", Count = 1, Life = 0.06, Size = R / 0.9,
		Rotation = { 0, 360 }, Color = C.black, LE = 0, Brightness = 0, ZOffset = 0.2, Tier = 1 }))
	H(g, "swirlDisc", merge(FLAT, { Name = "GroundSwirl", Role = "primary (floor of the area)", Count = 2, Life = 0.45,
		Size = { { 0, 3 }, { 0.3, R / 0.99 }, { 1, R / 0.99 } }, Rotation = { 0, 360 }, RotSpeed = 240,
		Transparency = { { 0, 0.1 }, { 0.4, 0.3 }, { 1, 1 } }, Color = { { 0, C.goldWhite }, { 1, C.amber } }, LE = 1, Brightness = 3, ZOffset = 0.4, Tier = 1 }))
	H(g, "crescent", merge(FLAT, { Name = "GroundCrescents", Role = "secondary (floor of the area)", Count = 3, Life = { 0.4, 0.55 },
		Size = { { 0, 3 }, { 0.4, 0.92 * R }, { 1, 0.95 * R } }, Rotation = { 0, 360 }, RotSpeed = { 50, 240 },
		Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.gold } }, LE = 1, Brightness = 4, ZOffset = 0.45, Tier = 1 }))
	-- BUILD 45: the floor burns too (CARNAGE's fire-cloud ring flat on the ground, body 0.9 of Size -> ends inside R): with
	-- the airborne mass on upright cards this is what a top-down reader sees of the blast
	H(g, "fireRing", merge(FLAT, { Name = "FloorFire", Role = "primary (floor of the area, fire)", Count = 2, Life = { 0.55, 0.7 },
		Size = { { 0, 0.5 * R }, { 0.2, 0.98 * R }, { 1, R } }, Rotation = { 0, 360 }, RotSpeed = { -40, 40 },
		Transparency = { { 0, 0 }, { 0.5, 0.15 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.4, C.amber }, { 1, C.rust } }, LE = -0.75, Brightness = 6,
		ZOffset = 0.3, Tier = 1 }))
	H(g, "mottled", merge(FLAT, { Name = "HotFloor", Role = "primary (floor of the area, body)", Count = 1, Life = 0.8,
		Size = { { 0, 0.5 * R }, { 0.15, 0.95 * R }, { 1, 0.95 * R } }, Rotation = { 0, 360 }, RotSpeed = 20,
		Transparency = { { 0, 0 }, { 0.3, 0.15 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.3, C.orange }, { 1, C.deepRust } }, LE = -0.5, Brightness = 5,
		ZOffset = 0.15, Tier = 1 }))

	-- BAND 3 (1-2.6 s) starts here: what the blast leaves.  The seal is branded into the floor and cools from amber to
	-- rust; the edge stays gold for a moment, then cools; a scorch (CARNAGE mottled burst in soot) inside R.
	H(g, "mottled", merge(FLAT, { Name = "Scorch", Role = "residue (ground mark)", Count = 1, Life = 3.0, Size = 0.93 * R, Rotation = { 0, 360 },
		Transparency = { { 0, 1 }, { 0.1, 0.3 }, { 0.7, 0.45 }, { 1, 1 } }, Color = C.soot, LE = 0, Brightness = 1, Delay = HIT + 0.1, ZOffset = 0.05, Tier = 1 }))
	H(g, "sealOrnate", merge(FLAT, { Name = "SealBurn", Role = "residue (the seal, burnt in)", Count = 1, Life = 2.6, Size = R / 0.97, Rotation = 0,
		RotSpeed = 6, Transparency = { { 0, 0 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.25, C.orange }, { 1, C.deepRust } }, LE = 0.6,
		Brightness = 3, Delay = HIT + 0.05, ZOffset = 0.25, Tier = 1 }))
	countScale(H(g, "crispRing", merge(FLAT, { Name = "EdgeEmber", Role = "residue (the edge cools)", Count = 1, Life = 1.2, Size = sf,
		Rotation = { 0, 360 }, Transparency = { { 0, 0.05 }, { 0.5, 0.4 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.4, C.orange }, { 1, C.rust } },
		LE = 1, Brightness = 2.5, Delay = HIT + 0.3, ZOffset = EDGE_Z, Tier = 1 })), 0)

	-- SPRAY.  LOVE `s`: LE -5 Br 5 speed 191 drag 6.6; MAINEXP Specs / Flares: speed 45-180 drag 7-8.  Ours goes UP
	-- (Spread 22-30 around the vertical, Drag 3-6) so that pieces fall back inside R.
	GROUP = "hit"
	-- BUILD 44: the shard spray opens from a 30 degree cone to 70 degrees, faster and larger, and DIES IN THE AIR (life
	-- 0.3-0.5 s, reach 13-28 studs from the sun at 9 studs up: the lowest shard ends about 15 studs above the floor).
	-- BUILD 45: the far pieces read as separate outlined blobs (d2wl_b44_readers_side_board.jpg 1.22 / 1.31): the spray
	-- is now thin (half the size, Squash 1.2), more of it, in a 45 degree cone UP, so it reads as a fine spray over the bloom
	H(c, "shards", { Name = "Shards", Role = "secondary (thin spray up, dies in the air)", Flipbook = "4x4", FlipMode = "Random", Count = 56,
		Life = { 0.3, 0.55 }, Speed = { 70, 160 }, Spread = 45, Drag = 6, Accel = Vector3.new(0, -25, 0), Orientation = "VelocityParallel",
		Size = { { 0, 1.9, 0.5 }, { 1, 0.6 } }, Squash = 1.2, Color = { { 0, C.goldWhite }, { 0.4, C.gold }, { 1, C.orange } }, LE = -1.5, Brightness = 7,
		ZOffset = 1.5, Tier = 1 })
	H(c, "kite", { Name = "Sparks", Role = "accent (single sparks)", Count = 60, Life = { 0.4, 0.9 }, Speed = { 45, 135 }, Spread = 180, Drag = 7,
		Accel = Vector3.new(0, -20, 0), Orientation = "VelocityParallel", Size = { { 0, 0.9 }, { 1, 0.2 } }, Color = { { 0, C.goldWhite }, { 1, C.amber } },
		LE = 1, Brightness = 10, ZOffset = 2, Tier = 2 })
	H(c, "rocks", { Name = "Rocks", Role = "dark support (debris)", Flipbook = "2x2", FlipMode = "Random", Count = 14, Life = { 0.9, 1.4 },
		Speed = { 22, 48 }, Spread = 20, Drag = 2, Accel = Vector3.new(0, -60, 0), RotSpeed = { -300, 300 }, Rotation = { 0, 360 },
		Size = { { 0, 0.7, 0.25 }, { 1, 0.55, 0.2 } }, Color = "#5a3626", LE = 0, Brightness = 1, ZOffset = 1, Tier = 1 })

	tag(Kit.light(c, { Name = "Pop", Color = C.amber, Range = 20, Peak = 4, Delay = HIT, In = 0.02, Hold = 0.08, Out = 0.6, Tier = 1 }))
end

local function buildBloom(fx: Model)
	local root = fx.PrimaryPart
	GROUP = "bloom"
	local c = Kit.attachment(root, "BloomCore", CFrame.new(0, CORE_Y + 1, 0))
	local function B(parent, key, s)
		s.Delay = s.Delay or HIT
		return E(parent, key, s)
	end
	-- THE SUN OPENS OUT: the corona ring of the charge, torn loose, rising, in three unequal copies at three places
	-- (no symmetric pair): amber body at LE -1, a rust twin, a thin additive glint turning the other way.
	-- BUILD 45: upright cards, and the big ring ends on about 1.05 R (spikes reach 0.81 of Size) where it reached 1.3 R.
	B(c, "spikeRing", { Name = "BloomRingInk", Role = "dark support (corona opens)", Orientation = UP, Count = 1, Life = 0.75, Speed = 9, Drag = 1.5,
		Size = { { 0, 6.4 }, { 0.25, 10.4 }, { 1, 12.4 } }, Rotation = { 0, 360 }, RotSpeed = 70, Transparency = { { 0, 0.1 }, { 0.4, 0.25 }, { 1, 1 } },
		Color = C.deepRust, LE = 0, Brightness = 1, ZOffset = -0.5, Tier = 1 })
	-- (first stills of BUILD 45: at 13.5 and gold this ring stood out on the left of the bloom as one flat yellow outlined
	-- shape, 1.4 R from the axis.  Smaller, amber to rust, behind the clouds: only its spikes show at the silhouette.)
	B(c, "spikeRing", { Name = "BloomRing", Role = "primary (corona opens)", Orientation = UP, Count = 1, Life = 0.75, Speed = 9, Drag = 1.5,
		Size = { { 0, 6 }, { 0.25, 10 }, { 1, 12 } }, Rotation = { 0, 360 }, RotSpeed = 70, Transparency = { { 0, 0 }, { 0.4, 0.15 }, { 1, 1 } },
		Color = { { 0, C.amber }, { 0.3, C.orange }, { 1, C.rust } }, LE = -1, Brightness = 6, ZOffset = 0.1, Tier = 1 })
	local off = Kit.attachment(root, "BloomOff", CFrame.new(2.2, CORE_Y + 7, -1.4))
	B(off, "spikeRing", { Name = "BloomRing2", Role = "secondary (corona opens, off-centre)", Orientation = UP, Count = 1, Life = 0.6, Speed = 16, Drag = 1.5,
		Size = { { 0, 3 }, { 0.3, 8 }, { 1, 10 } }, Rotation = { 0, 360 }, RotSpeed = -110, Transparency = { { 0, 0.2 }, { 0.5, 0.4 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.gold } }, LE = 1, Brightness = 3, Delay = HIT + 0.09, ZOffset = 1.2, Tier = 1 })
	local off2 = Kit.attachment(root, "BloomOff2", CFrame.new(-3, CORE_Y + 13, 1.8))
	B(off2, "spikeRing", { Name = "BloomRing3", Role = "secondary (corona opens, high)", Orientation = UP, Count = 1, Life = 0.55, Speed = 18, Drag = 1.5,
		Size = { { 0, 2 }, { 0.3, 6 }, { 1, 8.5 } }, Rotation = { 0, 360 }, RotSpeed = 150, Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } },
		Color = { { 0, C.gold }, { 1, C.orange } }, LE = -1, Brightness = 7, Delay = HIT + 0.2, ZOffset = 1, Tier = 1 })
	B(c, "spikeStars", { Name = "SunShards", Role = "secondary (pieces of the corona)", Flipbook = "2x2", FlipMode = "Random", Count = 6,
		Life = { 0.5, 0.8 }, Speed = { 12, 30 }, Spread = 35, Drag = 2, Size = { { 0, 2 }, { 0.3, 5, 1.5 }, { 1, 0 } }, Rotation = { 0, 360 },
		RotSpeed = { -120, 120 }, Color = { { 0, C.goldWhite }, { 0.4, C.amber }, { 1, C.orange } }, LE = -1, Brightness = 7, ZOffset = 1.5, Tier = 2 })
	-- THE PETALS (BUILD 45).  BUILD 44 threw 59 flame tongues far out (to 1.6 R, single pieces to 2.2 R): at d65 they
	-- read as separate outlined blobs, and from above they covered the floor edge.  Now: fewer, larger, OVERLAPPING the
	-- body: flame petals (LQ's splash frames, half a cell wide where the CHARA flames are a quarter) leave the core
	-- upward in a 38 degree cone and stop on the bloom's upper edge (reach 5-9 studs), so the silhouette is a ragged
	-- crown; a second ring of CHARA flames, short-lived (the sheet is empty after 6 of 16 frames), licks the waist.
	local leanA = Kit.attachment(root, "TongueA", CFrame.new(0, CORE_Y + 4, 0) * CFrame.Angles(math.rad(10), 0, math.rad(-8)))
	local leanB = Kit.attachment(root, "TongueB", CFrame.new(0, CORE_Y, 0) * CFrame.Angles(math.rad(-8), 0, math.rad(12)))
	-- BUILD 47: the "flat yellow outlined shape on one side at hit + 0.15" of the lead's review was THIS layer, not the
	-- corona ring (isolated on a freeze from a low camera, d2y_low_petals_115): 14 gold petals of one age from one point
	-- stack into a single lemon mass with an outline, in front of the body.  Now two smaller waves (7 at the hit from the
	-- upper lean, 6 at + 0.1 s from the lower one), amber from birth, BEHIND the gold fire (ZOffset 0.5): only tips show.
	B(leanA, "licks", { Name = "Petals", Role = "primary (flame petals of the bloom)", Flipbook = "4x4", Count = 7, Life = { 0.4, 0.6 },
		Speed = { 34, 60 }, Spread = 42, Drag = 5, Orientation = "VelocityParallel", Size = { { 0, 3 }, { 0.3, 7, 1.5 }, { 1, 4.5 } },
		Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.25, C.orange }, { 0.7, C.rust }, { 1, C.deepRust } }, LE = -1.25,
		Brightness = 6, ZOffset = 0.5, Tier = 1 })
	B(leanB, "licks", { Name = "Petals2", Role = "primary (flame petals, second wave)", Flipbook = "4x4", Count = 6, Life = { 0.35, 0.55 },
		Speed = { 40, 66 }, Spread = 34, Drag = 5, Orientation = "VelocityParallel", Size = { { 0, 2.5 }, { 0.3, 6, 1.5 }, { 1, 4 } },
		Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = { { 0, C.gold }, { 0.15, C.amber }, { 0.5, C.orange }, { 1, C.rust } }, LE = -1.25,
		Brightness = 6, Delay = HIT + 0.1, ZOffset = 0.5, Tier = 1 })
	B(leanB, "flames", { Name = "TonguesMid", Role = "secondary (flame tongues at the waist)", Flipbook = "4x4", Count = 16, Life = { 0.3, 0.45 },
		Speed = { 30, 60 }, Spread = 62, Drag = 5, Orientation = "VelocityParallel", Size = { { 0, 2.4 }, { 0.3, 5.5, 1.2 }, { 1, 3 } },
		Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = { { 0, C.goldWhite }, { 0.25, C.gold }, { 0.6, C.orange }, { 1, C.rust } }, LE = -1.5,
		Brightness = 6, ZOffset = 1.2, Tier = 2 })
	-- four secondary pops at uneven places and times inside the area: a spiky flash, a small fireball, sparks
	local POPS = { { 3.5, 11, -2, 0.14, 1.0 }, { -4.5, 15, 1.5, 0.27, 0.8 }, { 1.5, 20, 3, 0.41, 0.65 }, { -2, 5, -4, 0.2, 0.7 } }
	for i, p in ipairs(POPS) do
		local a = Kit.attachment(root, "Pop" .. i, CFrame.new(p[1], p[2], p[3]))
		local s, t0 = p[5], HIT + p[4]
		B(a, "flares8", { Name = "PopFlash", Role = "accent (secondary pop)", Count = 1, Life = 0.1, Size = { { 0, 9 * s }, { 1, 0 } }, Rotation = { 0, 360 },
			Color = C.goldWhite, LE = 1, Brightness = 12, Delay = t0, ZOffset = 3, Tier = 1 })
		B(a, "fireA", { Name = "PopFire", Role = "secondary (secondary pop)", Flipbook = "4x4", Count = 3, Life = { 0.38, 0.5 }, Speed = { 2, 6 }, Spread = 180,
			Size = { { 0, 1.5 * s }, { 1, 6.5 * s, s } }, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
			Color = { { 0, C.goldWhite }, { 0.3, C.amber }, { 1, C.rust } }, LE = -0.6, Brightness = 8, Delay = t0, ZOffset = 1.5, Tier = 1 })
		B(a, "kite", { Name = "PopSparks", Role = "accent (secondary pop)", Count = 9, Life = { 0.25, 0.5 }, Speed = { 20, 50 }, Spread = 180, Drag = 6,
			Accel = Vector3.new(0, -20, 0), Orientation = "VelocityParallel", Size = { { 0, 0.8 }, { 1, 0.2 } }, Color = C.goldWhite, LE = 1, Brightness = 10,
			Delay = t0, ZOffset = 2, Tier = 2 })
	end
end

local function buildTail(fx: Model)
	local root = fx.PrimaryPart
	GROUP = "tail"
	local c = Kit.attachment(root, "TailCore", CFrame.new(0, CORE_Y, 0))
	local g = Kit.attachment(root, "TailGround", CFrame.new(0, 0.3, 0))
	-- EMBERS: the own behaviour of the residue.  They are thrown UP with the blast (Spread 22, Drag 3: at most ~7 studs
	-- sideways), hang, and fall back inside R under gravity (LOVE's petals: 150 pieces, accel -33, life 1.1-2.6).
	countScale(E(c, "starSparks", { Name = "Embers", Role = "residue (embers rise and fall back inside R)", Flipbook = "4x4", FlipMode = "Random",
		Count = 110, Life = { 1.1, 2.4 }, Speed = { 22, 60 }, Spread = 30, Drag = 3.5, Accel = Vector3.new(0, -33, 0), Rotation = { 0, 360 },
		RotSpeed = { -200, 200 }, Size = { { 0, 1.4 }, { 0.2, 2.8, 0.9 }, { 1, 0.7 } }, Transparency = { { 0, 0 }, { 0.8, 0 }, { 1, 1 } },
		Color = { { 0, C.goldWhite }, { 0.2, C.gold }, { 0.6, C.orange }, { 1, C.rust } }, LE = -1.5, Brightness = 7, Delay = HIT, ZOffset = 1, Tier = 1 }), 0.5)
	countScale(E(c, "star12", { Name = "EmberGlints", Role = "accent (fine)", Count = 30, Life = { 1.2, 2.6 }, Speed = { 18, 50 }, Spread = 24, Drag = 3,
		Accel = Vector3.new(0, -26, 0), Rotation = { 0, 90 }, Size = twinkle(1.5), Color = C.goldWhite, LE = 1, Brightness = 12, Delay = HIT,
		ZOffset = 1.5, Tier = 2 }), 0.5)
	-- SMOKE: MAINEXP's 8x8 puffs (life 1.2-2.4, size 3 -> 17.4, speed 20-110, drag 8), ours in rust -> soot, climbing
	-- BUILD 45: upright cards, narrower (spread 28 -> 18) and 11 instead of 13 studs at the end: it climbs over the bloom
	E(c, "smoke", { Name = "Smoke", Role = "residue (dark smoke climbs)", Flipbook = "8x8", Orientation = UP, Count = 11, Life = { 1.4, 2.6 }, Speed = { 30, 80 },
		Spread = 18, Drag = 5, Accel = Vector3.new(0, 3, 0), Rotation = { 0, 360 }, RotSpeed = { -20, 20 }, Size = { { 0, 3 }, { 0.3, 7.5, 1 }, { 1, 11, 1.5 } },
		Transparency = { { 0, 0.75 }, { 0.25, 0.3 }, { 0.5, 0.4 }, { 1, 1 } }, Color = { { 0, "#8a3c16" }, { 0.3, "#4a2014" }, { 1, C.soot } }, LE = 0, Brightness = 1,
		Delay = HIT + 0.18, ZOffset = -1, Tier = 1 })
	E(c, "cloud", { Name = "SmokeLit", Role = "residue (smoke lit from inside)", Orientation = UP, Count = 6, Life = { 1.2, 2.0 }, Speed = { 20, 46 }, Spread = 20, Drag = 4,
		Accel = Vector3.new(0, 3, 0), Rotation = { 0, 360 }, RotSpeed = { -15, 15 }, Size = { { 0, 3.5 }, { 1, 8.5, 1 } },
		Transparency = { { 0, 0.1 }, { 0.5, 0.4 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.3, C.rust }, { 1, C.umber } }, LE = -0.5, Brightness = 4,
		Delay = HIT + 0.08, ZOffset = -0.5, Tier = 1 })
	-- fine gold glints rising through the column, a thin ash ring settling on the edge, warm light on the floor
	local floor = Kit.carrier(fx, "TailFloor", CFrame.new(0, 1, 0), Vector3.new(R * 1.3, 0.5, R * 1.3))
	countScale(E(floor, "star30", { Name = "Motes", Role = "accent (fine)", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Life = { 1.0, 1.6 },
		Speed = { 3, 9 }, Spread = 12, Size = twinkle(1.1), Color = { { 0, C.goldWhite }, { 1, C.amber } }, LE = 1, Brightness = 10, Rate = 22,
		Delay = HIT + 0.3, Duration = 1.2, ZOffset = 1, Tier = 2 }), 0.5)
	countScale(E(g, "thinSwirl", merge(FLAT, { Name = "AshRing", Role = "residue (ash settles on the edge)", Count = 2, Life = 2.2,
		Size = { { 0, 0.6 * R / 0.9 }, { 0.5, 0.95 * R / 0.9 }, { 1, R / 0.9 } }, Rotation = { 0, 360 }, RotSpeed = 25,
		Transparency = { { 0, 1 }, { 0.15, 0.3 }, { 0.7, 0.5 }, { 1, 1 } }, Color = { { 0, C.rust }, { 1, C.umber } }, LE = 0, Brightness = 1.5,
		Delay = HIT + 0.35, ZOffset = 0.3, Tier = 1 })), 0)
	-- HAZE (BUILD 47).  Read off LOVE's own layers at its hit (R about 18 studs): a tinted veil (4x4 smoke, 15 pieces,
	-- size 9.3 -> 13.9, life 1.5-3 s, LE 0.5, transparency 1 -> 0.6 -> 1, speed 5-32, drag 2.4), a cloud thrown out
	-- along the floor (8 pieces, speed 70, drag 3.2, spread 0 x 180, size 0 -> 8.5 -> 10, LE 0.1) and long-lived grain
	-- (`spec`: 44 dots, speed 77-131, drag 3.9, life 1.3-3.8 s, LE -1, Brightness 25).  Ours takes those numbers x 0.58
	-- (10.5 / 18), in our palette, and keeps the radius promise: the veil hangs INSIDE R (box 0.65 R, drift mostly up),
	-- the dust rolls out along the floor and STOPS ON R (reach 4.7-7.2 studs + its own half-width), the grain climbs.
	local hazeLow = Kit.carrier(fx, "HazeLow", CFrame.new(0, 2.2, 0), Vector3.new(1.3 * R, 2.5, 1.3 * R))
	countScale(E(hazeLow, "veil", { Name = "HazeVeil", Role = "residue (warm veil hangs over the area)", Flipbook = "4x4", Shape = "Box", ShapeStyle = "Volume",
		Direction = "Top", Count = 14, Life = { 1.5, 2.8 }, Speed = { 3, 12 }, Drag = 2.4, Spread = 40, Size = { { 0, 5.4 }, { 0.3, 7.2 }, { 1, 8 } },
		Rotation = { 0, 360 }, Transparency = { { 0, 1 }, { 0.12, 0.45 }, { 0.5, 0.6 }, { 1, 1 } }, Color = { { 0, C.amber }, { 0.4, C.rust }, { 1, C.umber } },
		LE = 0.5, Brightness = 1.5, Delay = HIT + 0.05, ZOffset = -1, Tier = 1 }), 0.5)
	local roll = Kit.attachment(root, "HazeRoll", CFrame.new(0, 1.6, 0))
	countScale(E(roll, "cloud", { Name = "HazeRoll", Role = "residue (dust rolls out along the floor and stops on R)", Count = 11,
		Life = { 0.7, 1.6 }, Speed = { 15, 23 }, Drag = 3.2, Spread = { 0, 180 }, Direction = "Front", Size = { { 0, 0 }, { 0.21, 4.6 }, { 0.6, 5.2 }, { 1, 5.6 } },
		Rotation = { 0, 360 }, RotSpeed = { -30, 30 }, Transparency = { { 0, 1 }, { 0.14, 0.4 }, { 0.4, 0.6 }, { 0.69, 0.8 }, { 1, 1 } },
		Color = { { 0, "#e0763a" }, { 0.35, "#7a3a1e" }, { 1, C.soot } }, LE = 0.1, Brightness = 1.4, Delay = HIT + 0.02, ZOffset = 0.3, Tier = 1 }), 0.5)
	countScale(E(c, "speck", { Name = "Grain", Role = "accent (fine grain: sun dust climbs and hangs)", Count = 60, Life = { 1.2, 2.8 }, Speed = { 22, 60 },
		Drag = 3.9, Spread = 42, Accel = Vector3.new(0, 6, 0), Size = { { 0, 8 }, { 0.5, 2 }, { 1, 0 } }, Color = { { 0, C.goldWhite }, { 0.5, C.gold }, { 1, C.orange } },
		LE = -1, Brightness = 25, Delay = HIT, ZOffset = 2, Tier = 2 }), 0.5)
	local low = Kit.attachment(root, "TailLow", CFrame.new(0, 2, 0))
	E(low, "glow", { Name = "HeatGlow", Role = "residue (warm light)", Locked = true, Count = 1, Life = 1.3, Size = { { 0, 10 }, { 1, 7 } },
		Transparency = { { 0, 0.55 }, { 0.4, 0.7 }, { 1, 1 } }, Color = { { 0, C.amber }, { 1, C.rust } }, LE = 1, Brightness = 2, Delay = HIT + 0.2,
		ZOffset = 0, Tier = 2 })
end

-- FIZZLE (soft Cancel during the charge): the seal dims to rust, the edge flickers once and goes dark, the sun
-- gutters and drips, a puff of smoke rises where it was.
local function buildFizzle(): Model
	local fx = Kit.root(Demo.KEY .. "-FIZZLE", CFrame.identity)
	local root = fx.PrimaryPart
	GROUP = "fizzle"
	local seal = Kit.attachment(root, "Seal", CFrame.new(0, 0.25, 0))
	E(seal, "sealOrnate", merge(FLAT, { Name = "FizzleSeal", Role = "primary (seal dims)", Count = 1, Life = 0.9, Size = { { 0, R / 0.97 }, { 1, 0.96 * R / 0.97 } },
		Rotation = 0, RotSpeed = 14, Transparency = { { 0, 0 }, { 0.3, 0.4 }, { 1, 1 } }, Color = { { 0, C.orange }, { 1, C.deepRust } }, LE = 0.5, Brightness = 2,
		ZOffset = 0.2, Tier = 1 }))
	E(seal, "sealNodes", merge(FLAT, { Name = "FizzleInner", Role = "secondary (snuffed)", Count = 1, Life = 0.25, Size = { { 0, 0.6 * R / 0.82 }, { 1, 0.2 * R } },
		Rotation = 0, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.amber, LE = 1, Brightness = 3, ZOffset = 0.3, Tier = 1 }))
	local e1 = tag(Kit.mesh(fx, "disc_planar", { Name = "FizzleEdge", Role = "secondary (edge goes dark)", CFrame = CFrame.new(0, 0.16, 0),
		Scale = R, Delay = 0, Duration = 0.12, FadeOut = 0.1, Tier = 1 }), "own")
	Kit.decal(e1, { Name = "Ink", Texture = T.edgeInk, Color = C.maroon, Alpha = 0.2, ZIndex = 1 })
	Kit.decal(e1, { Name = "Line", Texture = T.edgeLine, Color = C.gold, Emissive = 4, EmissiveTint = C.amber, ZIndex = 2 })
	local e2 = tag(Kit.mesh(fx, "disc_planar", { Name = "FizzleEdge2", Role = "secondary (edge goes dark)", CFrame = CFrame.new(0, 0.16, 0),
		Scale = R, Delay = 0.18, Duration = 0.45, FadeIn = 0.03, FadeOut = 0.4, Tier = 1 }), "own")
	Kit.decal(e2, { Name = "Ink", Texture = T.edgeInk, Color = C.maroon, Alpha = 0.3, ZIndex = 1 })
	Kit.decal(e2, { Name = "Line", Texture = T.edgeLine, Color = C.rust, Emissive = 1.5, EmissiveTint = C.rust, ZIndex = 2 })
	local sun = Kit.attachment(root, "Sun", CFrame.new(0, SUN_Y, 0))
	E(sun, "spikeRing", { Name = "GutterInk", Role = "dark support", Locked = true, Count = 1, Life = 0.6, Size = { { 0, 9 }, { 0.3, 7.5 }, { 1, 2.6 } },
		Rotation = { 0, 360 }, RotSpeed = 25, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } }, Color = C.deepRust, LE = 0, Brightness = 1, ZOffset = 1, Tier = 1 })
	E(sun, "spikeRing", { Name = "GutterCorona", Role = "primary (sun gutters)", Locked = true, Count = 1, Life = 0.55, Size = { { 0, 8.5 }, { 0.3, 7 }, { 1, 2.2 } },
		Rotation = { 0, 360 }, RotSpeed = 25, Transparency = { { 0, 0 }, { 0.12, 0.55 }, { 0.22, 0.1 }, { 0.38, 0.6 }, { 0.5, 0.25 }, { 0.75, 0.7 }, { 1, 1 } },
		Color = { { 0, C.amber }, { 0.5, C.orange }, { 1, C.rust } }, LE = -1, Brightness = 5, ZOffset = 1.2, Tier = 1 })
	for i, t0 in ipairs({ 0, 0.2 }) do
		E(sun, "hardDisc", { Name = "Sputter" .. i, Role = "accent (core sputters)", Locked = true, Count = 1, Life = 0.1,
			Size = { { 0, 6 - 1.5 * i }, { 0.3, 7 - 1.5 * i }, { 1, 0.5 } }, Color = C.goldWhite, LE = 1, Brightness = 5 - i, Delay = t0, ZOffset = 2, Tier = 1 })
	end
	E(sun, "licks", { Name = "Drips", Role = "secondary (falls to the ground)", Flipbook = "4x4", Count = 12, Life = { 0.5, 0.8 }, Speed = { 3, 8 }, Spread = 60,
		Direction = "Bottom", Accel = Vector3.new(0, -30, 0), Orientation = "VelocityParallel", Size = { { 0, 1.6, 0.4 }, { 1, 0.6 } },
		Color = { { 0, C.gold }, { 1, C.rust } }, LE = -1, Brightness = 6, Delay = 0.02, ZOffset = 1, Tier = 1 })
	E(sun, "kite", { Name = "Spits", Role = "accent", Count = 12, Life = { 0.3, 0.5 }, Speed = { 8, 16 }, Spread = 180, Drag = 2, Accel = Vector3.new(0, -25, 0),
		Orientation = "VelocityParallel", Size = { { 0, 0.8 }, { 1, 0.2 } }, Color = { { 0, C.gold }, { 1, C.orange } }, LE = 1, Brightness = 8, Delay = 0.2,
		ZOffset = 2, Tier = 2 })
	E(sun, "smoke", { Name = "Puff", Role = "residue", Flipbook = "8x8", Count = 4, Life = { 0.8, 1.1 }, Speed = { 2, 4 }, Spread = 60, Accel = Vector3.new(0, 5, 0),
		Size = { { 0, 2.2 }, { 1, 5, 1 } }, Rotation = { 0, 360 }, Transparency = { { 0, 1 }, { 0.15, 0.4 }, { 1, 1 } }, Color = { { 0, C.rust }, { 1, C.umber } },
		LE = 0, Brightness = 1, Delay = 0.12, ZOffset = -0.5, Tier = 1 })
	tag(Kit.light(sun, { Name = "Dim", Color = C.amber, Range = 13, Peak = 1.2, Delay = 0, In = 0.01, Hold = 0.05, Out = 0.4, Tier = 2 }))
	return fx
end

function Demo.build()
	local folder = effectsFolder()
	local existing = folder:FindFirstChild(Demo.KEY)
	local fz = folder:FindFirstChild(Demo.KEY .. "-FIZZLE")
	if existing and existing:GetAttribute("Build") == Demo.BUILD and fz and fz:GetAttribute("Build") == Demo.BUILD then
		template, fizzleTemplate = existing, fz
		return template
	end
	if existing then existing:Destroy() end
	if fz then fz:Destroy() end
	local fx = Kit.root(Demo.KEY, CFrame.identity)
	buildGather(fx)
	buildHit(fx)
	buildBloom(fx)
	buildTail(fx)
	fx:SetAttribute("Build", Demo.BUILD)
	fx.Parent = folder
	template = fx
	fz = buildFizzle()
	fz:SetAttribute("Build", Demo.BUILD)
	fz.Parent = folder
	fizzleTemplate = fz
	return fx
end

-- layers per reference effect (the mix rule: no more than about a third from any single one)
function Demo.sources(tpl: Instance?)
	local n, total = {}, 0
	for _, d in ipairs((tpl or Demo.build()):GetDescendants()) do
		local s = d:GetAttribute("Src")
		if s then
			n[s] = (n[s] or 0) + 1
			total += 1
		end
	end
	n.total = total
	return n
end

----------------------------------------------------------------------------------------------------
-- play
----------------------------------------------------------------------------------------------------

local active = {}
local subsetTemplates = {}

-- only: a group name or a comma list ("sun,feed"); from: seconds to skip (review only: cues before `from` are dropped,
-- later ones moved earlier, so a slow pass can start just before the snap)
local function subsetTemplate(only: string?, from: number?)
	local id = tostring(only) .. "@" .. tostring(from or 0)
	if subsetTemplates[id] then return subsetTemplates[id] end
	local keep
	if only then
		keep = {}
		for name in string.gmatch(only, "[^,%s]+") do keep[name] = true end
	end
	local t = Demo.build():Clone()
	for _, d in ipairs(t:GetDescendants()) do
		if d:IsA("ParticleEmitter") or d:IsA("Light") or d:IsA("Beam") or (d:IsA("BasePart") and d:GetAttribute("MeshFx")) then
			if keep and not keep[d:GetAttribute("Group") or ""] then d:SetAttribute("Tier", 9) end
			if from then
				local delay = d:GetAttribute("EmitDelay") or 0
				if delay < from then d:SetAttribute("Tier", 9) else d:SetAttribute("EmitDelay", delay - from) end
			end
		end
	end
	subsetTemplates[id] = t
	return t
end

local function feel(speed: number, from: number)
	local tl = Kit.timeline()
	if SNAP > from then
		tl:at((SNAP - from) / speed, function()
			Kit.flash({ Brightness = -0.18, Contrast = 0.25, Saturation = -0.4, Tint = "#ffd6c0", In = 0.03, Out = 0.06 })
		end)
	end
	tl:at((HIT - from) / speed, function()
		Kit.flash({ Brightness = 0.45, Contrast = -0.05, Saturation = -0.15, Tint = "#fff0d4", In = 0.015, Out = 0.12 })
		task.delay(0.14, function()
			Kit.flash({ Brightness = 0.1, Contrast = 0.15, Saturation = 0.15, Tint = "#ffe2b0", In = 0.02, Out = 0.3 })
		end)
		Kit.shake(0.9, 0.6, 24, 0.012)
		Kit.fovPunch(6, 0.04, 0.45)
	end)
	return tl:play()
end

-- every texture the two templates use (place textures, the own edge line); Kit.preload goes through Decals, which
-- also covers a SurfaceAppearance map if a later build adds one
local preloaded = false
function Demo.preload()
	if preloaded then return end
	preloaded = true
	Demo.build()
	Kit.preload({ template, fizzleTemplate })
end

-- Damage radius: the seal and the warning line are the telegraph of the damage area, so R IS the gameplay radius.
-- opts.radius scales the whole effect uniformly around the ground point (carrier positions and sizes, particle sizes
-- and speeds, attachment offsets, beams); counts follow per layer (CountScale: edge layers constant or x k, area
-- layers x sqrt(k)).
local scaledTemplates = {}
local function scaledTemplate(src: Instance, radius: number?)
	local k = (radius or Demo.RADIUS) / Demo.RADIUS
	if math.abs(k - 1) < 0.01 then return src end
	scaledTemplates[src] = scaledTemplates[src] or {}
	local key = math.floor(k * 100 + 0.5)
	if scaledTemplates[src][key] then return scaledTemplates[src][key] end
	local t = src:Clone()
	local rootPart = t.PrimaryPart
	local rcf = rootPart.CFrame
	for _, d in ipairs(t:GetDescendants()) do
		if d:IsA("BasePart") and d ~= rootPart then
			local rel = rcf:ToObjectSpace(d:GetPivot())
			if not d:GetAttribute("MeshFx") then d.Size = d.Size * k end -- carriers: emitter shapes follow the part size
			d:PivotTo(rcf * (CFrame.new(rel.Position * k) * rel.Rotation))
		end
	end
	Kit.rescale(t, k) -- particles, attachments, beams, mesh Scale, lights
	for _, e in ipairs(t:GetDescendants()) do
		-- Kit.rescale leaves ZOffset alone; the draw order (and the edge line in front of the fire) must follow the size
		if e:IsA("ParticleEmitter") or e:IsA("Beam") then e.ZOffset = e.ZOffset * k end
		local ex = e:IsA("ParticleEmitter") and e:GetAttribute("CountScale")
		if ex and ex ~= 0 then
			local f = k ^ ex
			local n = e:GetAttribute("EmitCount")
			if n then e:SetAttribute("EmitCount", math.max(1, math.floor(n * f + 0.5))) end
			e.Rate = e.Rate * f
		end
	end
	scaledTemplates[src][key] = t
	return t
end

function Demo.play(opts)
	opts = opts or {}
	if not preloaded then task.spawn(Demo.preload) end
	local speed = opts.speed or 1
	local tpl = (opts.only or opts.from) and subsetTemplate(opts.only, opts.from) or Demo.build()
	if opts.radius then tpl = scaledTemplate(tpl, opts.radius) end
	local cf = opts.cf or burstCF()
	local inner = Kit.spawn(tpl, cf, { speed = speed, quality = opts.quality })
	local fh
	if opts.feel ~= false and speed >= 1 then fh = feel(speed, opts.from or 0) end
	local h = { duration = inner.duration, inner = inner }
	local t0 = os.clock()
	-- Cancel(): before the snap the cast FIZZLES (the main effect is removed at once and the fizzle template plays at
	-- the same point).  After the snap the blast is committed: Cancel() lets live particles finish.  Cancel(true)
	-- removes everything at once.
	function h.Cancel(self, hard)
		if fh then fh:Cancel() end
		local elapsed = (os.clock() - t0) * speed + (opts.from or 0)
		if not hard and not self.fizzle and elapsed < SNAP - 0.02 and not opts.only then
			inner:Cancel(true)
			local ftpl = fizzleTemplate or (Demo.build() and fizzleTemplate)
			if opts.radius then ftpl = scaledTemplate(ftpl, opts.radius) end
			self.fizzle = Kit.spawn(ftpl, cf, { speed = speed, quality = opts.quality })
			return
		end
		if self.fizzle then self.fizzle:Cancel(hard) end
		inner:Cancel(hard)
	end
	table.insert(active, h)
	task.delay(h.duration + 0.5, function()
		local i = table.find(active, h)
		if i then table.remove(active, i) end
	end)
	return h
end

function Demo.reset()
	for _, h in ipairs(active) do pcall(h.Cancel, h, true) end
	table.clear(active)
	Kit.resetFeel()
end

--[[ Expected live particles over time at quality q, from the template's cue data (the same rules as Kit.play:
	bursts = round(EmitCount * tierScale), windows = Rate * tierScale while enabled; a particle lives a uniform random
	time in [Lifetime.Min, Lifetime.Max]).  This is the expected value the engine draws from, not a GPU counter (Roblox
	has no particle-count API).  Returns peak, peakTime and the curve { {t, n}, ... } (step dt). ]]
function Demo.liveCurve(q: number?, dt: number?, tpl: Instance?)
	q = math.clamp(q or 3, 1, 3)
	dt = dt or 0.02
	tpl = tpl or Demo.build()
	local scale = Kit.tierScale[q]
	local layers = {}
	for _, e in ipairs(tpl:GetDescendants()) do
		if e:IsA("ParticleEmitter") and (e:GetAttribute("Tier") or 1) <= q and not e:GetAttribute("Loop") then
			table.insert(layers, {
				d = e:GetAttribute("EmitDelay") or 0, w = e:GetAttribute("EmitDuration") or 0,
				n = math.max(1, math.floor((e:GetAttribute("EmitCount") or 1) * scale + 0.5)),
				r = e.Rate * scale, l0 = e.Lifetime.Min, l1 = e.Lifetime.Max, name = e.Name,
			})
		end
	end
	local function alive(age, l0, l1) -- P(lifetime > age)
		if age < 0 then return 0 end
		if age <= l0 then return 1 end
		if age >= l1 then return 0 end
		return (l1 - age) / (l1 - l0)
	end
	local curve, peak, peakT = {}, 0, 0
	local tEnd = 0
	for _, L in ipairs(layers) do tEnd = math.max(tEnd, L.d + L.w + L.l1) end
	local t = 0
	while t <= tEnd + dt do
		local n = 0
		for _, L in ipairs(layers) do
			if L.w > 0 then
				local s1 = math.min(t, L.d + L.w)
				local s = L.d
				local step = 0.01
				while s < s1 do
					n += L.r * step * alive(t - s, L.l0, L.l1)
					s += step
				end
			else
				n += L.n * alive(t - L.d, L.l0, L.l1)
			end
		end
		table.insert(curve, { t, n })
		if n > peak then peak, peakT = n, t end
		t += dt
	end
	return { peak = math.floor(peak + 0.5), peakTime = peakT, curve = curve }
end

Demo.capture = {
	centre = function() return burstCF().Position + Vector3.new(0, 6, 0) end,
	radius = 16,
	duration = 4.5,
	frame = (function()
		local st = workspace:FindFirstChild("VFXDemoStage")
		local o = st and st:GetAttribute("Origin")
		return typeof(o) == "CFrame" and o or CFrame.identity
	end)(),
}

return Demo
