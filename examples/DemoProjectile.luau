--!nonstrict
--[[
	DemoProjectile ("Glacier Lance"): an aimed ice skill shot that ROOTS.  Key DEMO-PROJECTILE.  Round 2 (BUILD 6+).
	Part of the roblox-high-end-vfx-creator skill (examples/).  Documentation: DemoProjectile.md next to this file.

	Use: cooldown about 6 s, range 90 studs, 60 studs / s (slow enough to dodge), on a character it freezes them for
	1.2 s inside a 7-stud radius.  Seen by the caster from behind, by the target head-on, by everyone else side-on.

	Edit mode:   require(game.ReplicatedStorage.VFXSkill.Demos.DemoProjectile).build(true)   -- templates under Effects.DEMO-PROJECTILE
	Client:      local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoProjectile)
	             D.fireAt(fromCFrame, rigOrPoint, opts)   one shot, no stage needed (Phase B entry)
	             D.fire(from, to, opts)                   any two points
	             D.play({ mode = "character" | "hit" | "wall" | "floor" | "miss" | "angle" | "headon", charge = 0 | 1 })   the stage demo
	             D.reset()

	How it is put together (round 2: light first, crystal as the accent)
	  * TELL (frost light gathers at the casting hand, 0.2 s), LAUNCH (star flash and a ring thrown AHEAD of the hand),
	    BODY (Loop layers on the carrier that Kit.projectile moves; a fresh clone per shot), then one ending:
	      character  DIP one frame before contact, BURST at the hit point (2-3 frame angular flash, shards, glints) and
	                 ROOT on the ground under the character: a shock ring that runs out to the 7-stud rim and stays
	                 there as a shimmering rim, crystal stakes erupting from the centre outward (open toward the
	                 caster, tallest behind the target), a ring that draws in from the rim over the 1.2 s (the
	                 countdown), cracks from +0.88 s, the break at +1.2 s.
	      wall/floor SURFACE (ring flash along the normal, crack star, debris) + STUB (broken crystal standing out of it)
	      nothing    FIZZLE at max range (the lance dims, sheds glitter and is gone; no flash)
	  * The flying thing is a white-hot spindle of light with a star at its tip, a pulsing spiked bow ring and a
	    three-part wake (hot core trail, wispy trail, dark partner trail) that sheds glitter, shards and cold mist.
	    Inside the light rides a barbed crystal (crystal_lance mesh, UV-mapped crystal texture) that rolls about twice
	    a second.  It is driven by this module: its tip rides the carrier, its length is min(L, distance travelled).
	  * Phase C (BUILD 15 to 17), so the shot can be FOUND on a pale floor and from the target's own camera: the head has a
	    front (a blue face disc, a crisp dark-blue rim on the 1.5-stud radius and a turning spike corona, all lying
	    across the travel line, and three swept crystal fins), the white tip layers are smaller and dimmer, the wake's
	    dark partner is a hard-edged tapered blade in shade blue (wide at the head, a point at the tail), and a soft
	    spot with a frost track rides the floor under the tip (never ahead of it).  The hit test is a ray: HIT_W is the
	    2-stud torso it has to cross, HEAD_W = 3 the head's dense body.  Contact has a deep-blue star and a shade-blue
	    burst behind the white flash, the residue plume and the shed mist are in the effect's blue, and the chunks of
	    frozen ground leave from the sides and the back of the root, never up the lane at the target's camera.
	  * Every particle layer a viewer looks at uses a texture of the reference pack (ids in TX below, catalogue
	    skill/assets/reference_textures.json).  Own assets: the crystal meshes and their surface textures, the crack
	    star, and the library's soft trail strip (the dark partner trail).
	  * opts.charge = 1: frozen wake in flight (crystal shards left standing along the path) and a larger impact
	    (taller stakes, an inner tomb, a bigger burst); the gameplay radius stays 7.

	LIFECYCLE 2 (2026-12-05, behaviour only, templates and BUILD 17 untouched): shot:Cancel(true) removes the frozen tint
	(the Highlight D5_Freeze on the rooted character) with the rest of the shot; before, it stayed until its own 1.2 s
	were over.  A shot knows when it has ENDED (shot.ended: it flies no more and everything it spawned is back in the
	pool).  The stage demo's wall (Workspace.D5_Wall, mode = "wall") goes when the last shot that was fired at it has
	ended or was hard-cancelled; before, it stood until Demo.reset() and blocked every later shot down the lane.
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local VFXSkill = ReplicatedStorage:WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)

local Demo = {}
Demo.KEY = "DEMO-PROJECTILE"
Demo.TITLE = "Glacier Lance (rooting skill shot)"
Demo.ORDER = 5
Demo.BUILD = 17
Demo.REV = Demo.BUILD -- templates built by an older revision are rebuilt (in Edit mode)
Demo.LIFECYCLE = 2 -- start / stop / failure behaviour (2026-12-05); the look is Demo.BUILD

-- gameplay numbers (the effect shows them honestly)
Demo.SPEED = 60 -- studs / s: 90 studs in 1.5 s
Demo.RANGE = 90
Demo.ROOT_R = 7 -- studs: root radius
Demo.ROOT_TIME = 1.2 -- s: root duration
Demo.TELL = 0.2 -- s: frost gathers at the hand before release
Demo.WAKE_STEP = 4.5 -- studs between frozen-wake clusters (charged)
Demo.CRACK_AT = 0.88 -- s after contact: the stakes crack (the countdown's last third)
Demo.LONG = 36 -- studs the stage target is moved back for the demo shot (flight 47.5 studs = 0.79 s)
-- The hit test is a swept ray (Kit.projectile): the shot itself has no width.  What it has to touch is a body, and
-- the narrowest thing a target can take off the line is its torso, 2 studs wide (4 across the arms).  The head's
-- dense body (crystal fins, colour disc, rim ring) stays inside HEAD_W = 1.5 x that, so the flight picture does not
-- promise a wider hit than the code gives.  Thin rays, the faint aura and the wake's soft edge may pass it.
Demo.HIT_W = 2
Demo.HEAD_W = 3

-- textures made for this demo (skill/scripts/texgen/vfxtex/recipes/demo_projectile.py, uploaded 2026-12-05)
Demo.TEX = {
	crack = 134026415224156, -- gl_crack_star (round 1)
	crackMask = 105675419888362,
	strip = 70592925900339, -- gl_crystal_strip: crystal faces for the crystal strip UV layout (U base -> tip, 6 facet bands)
	stripMask = 72178956792182,
	cracked = 130333839598095, -- gl_crystal_cracked: the same crystal with white fracture lines
	crackedMask = 121848093427324,
	x4 = 78749381557559, -- gl_crystal_x4: four crystals stacked in V (crystal_cluster)
	x4Mask = 99992684788936,
	crackedX4 = 96958537610713,
	crackedX4Mask = 125147602808752,
}

-- textures of the reference pack (catalogue ids; the letter = the reference kit it was read from)
local TX = {
	spindle = 16879840263, -- I  thin spindle (vertical: Rotation 90 with VelocityParallel)
	teardrop = 15268229875, -- I  teardrop
	hit2 = 10198439352, -- I  4x4 muzzle / hit flash
	darkBurst = 127136593142768, -- I  jagged starburst (dark partner of the flash)
	ringBroken = 15269685466, -- I  thin broken ring
	ringCrisp = 133650067075481, -- I  crisp ring, ragged outer fringe
	ringSoft = 88437270828540, -- I  soft ring, radial fringe
	ringThin = 139071870446239, -- I  thin swirling ring
	fringe = 12402897209, -- I  soft ring with radial fringe ("68")
	snowStar = 16504055084, -- I  2x2 snowflake-star frames
	glint = 7922645282, -- I  off-centre streak glint (VelocityParallel, not rotated)
	flare4 = 15615341722, -- I  4-point flare
	dot = 17334135713, -- I  dot
	softDisc = 11448304274, -- I  bright soft disc
	smokeA = 16867447521, -- I  4x4 smoke
	smokeB = 16867387523, -- I  4x4 smoke
	puff = 96092264894202, -- I  smoke puff
	trailWisp = 12823611043, -- F  braided wispy strands (Trail)
	spec = 16879789169, -- F  large soft glow
	wind = 120150903567427, -- F  pair of thin crescent arcs
	spikeRing = 16892247104, -- Z  spiky starburst ring
	streakDot = 124005197513236, -- Z  off-centre soft dot (streak with VelocityParallel)
	trailFlame = 16892453445, -- C  vertical flame strip (Beam / Trail)
	star4 = 13903581452, -- C  four-point star sparkle
	rays4 = 17391818367, -- C  four-point flare with long rays
	burstCore = 7216852934, -- C  small spiky burst core
	shards = 16010698693, -- C  4x4 small triangular shards
	swirlA = 73249515680342, -- I  4x4 swirl / crescent frames
	swirlB = 104922764134050, -- I  4x4 swirl / crescent frames
	arcs = 13622252312, -- C  8x8 thin wiggly arcs
	smokeRoll = 138231890129613, -- I  4x4 rolling puff blobs (the long-lived smoke of the ice impacts)
	chunk = 85403020583447, -- A  2x2 faceted rock chunks (the dark debris of the ARZIE impacts)
	swoosh = 92176991886542, -- I  4x4 curled swoosh frames
}
Demo.TX = TX

-- palette read from the ice references: no white keys, the white comes from Brightness on additive layers
-- (shade = the dark twin of SOFT layers: a saturated dark blue.  Navy and ink smoke read as grey soot beside the ice
-- references; ink stays for crisp shapes: the floor star, the dip, the flash partner, the chunks.)
local C = { pale = "#b0d1ff", mid = "#719cff", deep = "#3271ff", navy = "#252f59", ink = "#0a102b", hot = "#dcebff", shade = "#1c3a9a" }

-- where each ring texture's drawn line sits, as a fraction of the particle's half-width (measured on the top view
-- with the 7-stud marker ring, see DemoProjectile.md)
local RING = { crisp = 0.87, thin = 0.86, soft = 0.80, broken = 0.86, spike = 0.60, fringe = 0.80 }
Demo.RING = RING

-- eases for the snap-and-hold of the stakes (Kit.mesh reads Kit.ease[attr]; added here, the kit file is unchanged)
Kit.ease.glStake = function(u) -- up in about 6 % of the life with a 14 % overshoot, settled by 14 %, then held
	if u < 0.06 then
		local x = u / 0.06
		return 1.14 * (1 - (1 - x) ^ 3)
	elseif u < 0.14 then
		local x = (u - 0.06) / 0.08
		return 1.14 - 0.14 * (x * x * (3 - 2 * x))
	end
	return 1
end
Kit.ease.glFall = function(u) -- pieces: full size for the first third, then shrinking away
	if u < 0.35 then return 0 end
	local x = (u - 0.35) / 0.65
	return x * x
end

----------------------------------------------------------------------------------------------------
-- build helpers
----------------------------------------------------------------------------------------------------

local E = Kit.emitter

local function rnd(r: Random, a: number, b: number): number
	return a + (b - a) * r:NextNumber()
end

-- a crystal mesh element with the UV-mapped crystal surface.  s.Cracked = the fractured, whiter twin.
local function crystal(parent: Instance, meshName: string, s)
	local cluster = meshName == "crystal_cluster"
	local cracked = s.Cracked
	-- (Phase B: at 3.0 / 4.5 the crown was 13 % near-white in the hold beside ICESHOT-1's 0.3 %: the crystal is a
	-- blue body now, white stays with the cores, the glints and the cracked last third)
	local glow = s.Glow or (cracked and 3.8 or 2.4)
	local tint = s.Tint or (cracked and "#e6f1ff" or "#93c2ff")
	s.Cracked, s.Glow, s.Tint = nil, nil, nil
	local p = Kit.mesh(parent, meshName, s)
	local tex, mask
	if cluster then
		tex, mask = cracked and Demo.TEX.crackedX4 or Demo.TEX.x4, cracked and Demo.TEX.crackedX4Mask or Demo.TEX.x4Mask
	else
		tex, mask = cracked and Demo.TEX.cracked or Demo.TEX.strip, cracked and Demo.TEX.crackedMask or Demo.TEX.stripMask
	end
	Kit.surface(p, { Texture = tex, Mask = mask, Emissive = glow, EmissiveTint = tint })
	return p
end

-- a flat emitter carrier on the ground: particles leave along +Y (VelocityPerpendicular = lying on the ground)
local function ground(m: Model, name: string, y: number): Attachment
	return Kit.attachment(m.PrimaryPart, name, CFrame.new(0, y, 0))
end

-- an annulus emitter volume on the ground (Disc shape, ShapePartial = inner radius fraction)
local function annulus(m: Model, name: string, radius: number, y: number): BasePart
	return Kit.carrier(m, name, CFrame.new(0, y, 0), Vector3.new(radius * 2, 0.2, radius * 2))
end

--[[ one stake of the root: stands from its eruption until the crack, is swapped for its cracked twin, and breaks into
	falling pieces exactly at ROOT_TIME.   sp: mesh, pos (Vector3 on the ground), h (height), w (width scale), lean
	(degrees toward the centre), yaw, delay, tier, twin (false = no cracked twin), pieces ]]
local function stake(root: Model, name: string, sp, r: Random)
	local pos: Vector3 = sp.pos
	local out = Vector3.new(pos.X, 0, pos.Z)
	out = out.Magnitude > 1e-3 and out.Unit or Vector3.zAxis
	local lean = math.rad(sp.lean)
	local axis = (Vector3.yAxis * math.cos(lean) - out * math.sin(lean)).Unit
	local tang = Vector3.yAxis:Cross(out).Unit
	local cf = CFrame.fromMatrix(pos + Vector3.new(0, -0.25, 0), tang, axis) * CFrame.Angles(0, sp.yaw or 0, 0)
	local scale = Vector3.new(sp.w, sp.h / 2, sp.w)
	local d = sp.delay
	local crackAt = sp.twin == false and Demo.ROOT_TIME or Demo.CRACK_AT
	crystal(root, sp.mesh, { Name = name, Role = "primary", Tier = sp.tier, Scale = scale, CFrame = cf, Delay = d,
		Duration = crackAt - d, Scale0 = Vector3.new(0.55, 0.02, 0.55), Scale1 = Vector3.one, Ease = "glStake" })
	if sp.twin ~= false then
		crystal(root, sp.mesh, { Name = name .. "Cracked", Role = "primary", Tier = sp.tier, Scale = scale, CFrame = cf,
			Delay = crackAt, Duration = Demo.ROOT_TIME - crackAt, Pulse = { 0.035, 17 }, Cracked = true })
	end
	local n = sp.pieces or 2
	for j = 1, n do
		local f = (j - 0.5) / n
		local pcf = cf * CFrame.new(0, sp.h * f * 0.8, 0) * CFrame.Angles(rnd(r, -0.5, 0.5), rnd(r, 0, math.pi), rnd(r, -0.5, 0.5))
		crystal(root, "crystal_shard", { Name = name .. "Piece" .. j, Role = "secondary", Tier = j == 1 and sp.tier or math.max(sp.tier, 2),
			Scale = Vector3.new(sp.w * 1.25, sp.h * 0.5 / n + 0.35, sp.w * 1.25), CFrame = pcf, Delay = Demo.ROOT_TIME,
			Duration = rnd(r, 0.55, 0.8), Scale0 = 1, Scale1 = 0.08, Ease = "glFall",
			Drift = out * rnd(r, 3, 7) + Vector3.new(rnd(r, -2, 2), 3 + 5 * f + rnd(r, 0, 2), rnd(r, -2, 2)), Gravity = 46,
			Spin = Vector3.new(rnd(r, -320, 320), rnd(r, -160, 160), rnd(r, -320, 320)), Cracked = true, Glow = 3.5 })
	end
end

----------------------------------------------------------------------------------------------------
-- templates
----------------------------------------------------------------------------------------------------

-- TELL: frost light gathers at the casting hand (welded to it by fire); 0 .. TELL
local function buildTell(name: string): Model
	local m = Kit.root(name)
	local core = Kit.attachment(m.PrimaryPart, "Core")
	local vol = Kit.carrier(m, "GatherVol", CFrame.identity, Vector3.new(4.2, 4.2, 4.2))
	E(vol, { Name = "GatherStreaks", Role = "anticipation", Tier = 1, Texture = TX.streakDot, Rate = 120, Duration = Demo.TELL - 0.05,
		Life = { 0.12, 0.16 }, Size = { { 0, 0.12 }, { 0.6, 0.42 }, { 1, 0.1 } }, Speed = { 12, 15 }, Shape = "Sphere", ShapeStyle = "Surface",
		ShapeInOut = "Inward", Orientation = "VelocityParallel", Transparency = { { 0, 0.5 }, { 0.5, 0 }, { 1, 0.2 } },
		Color = { { 0, C.mid }, { 1, C.pale } }, LE = 1, Brightness = 8 })
	E(core, { Name = "GatherRing", Role = "anticipation", Tier = 1, Texture = TX.ringBroken, Count = 1, Locked = true, Life = Demo.TELL,
		Size = { { 0, 1.9 }, { 1, 0.25 } }, Rotation = { 0, 360 }, RotSpeed = 420, Transparency = { { 0, 0.6 }, { 0.6, 0.1 }, { 1, 0 } },
		Color = C.mid, LE = 1, Brightness = 6 })
	E(core, { Name = "GatherCore", Role = "anticipation", Tier = 1, Texture = TX.spec, Count = 1, Locked = true, Life = Demo.TELL + 0.02,
		Size = { { 0, 0.15 }, { 0.8, 0.75 }, { 1, 0.95 } }, Transparency = { { 0, 0.5 }, { 0.6, 0 }, { 1, 0 } },
		Color = { { 0, C.deep }, { 1, C.pale } }, LE = 1, Brightness = 12, ZOffset = 0.5 })
	E(core, { Name = "GatherDark", Role = "dark support", Tier = 1, Texture = TX.spec, Count = 1, Locked = true, Life = Demo.TELL,
		Size = { { 0, 0.5 }, { 1, 1.5 } }, Transparency = { { 0, 0.75 }, { 1, 0.45 } }, Color = C.ink, LE = 0, ZOffset = -0.5 })
	E(core, { Name = "GatherGlint", Role = "accent", Tier = 2, Texture = TX.star4, Count = 1, Delay = 0.11, Locked = true, Life = 0.09,
		Size = { { 0, 0 }, { 0.4, 1.1 }, { 1, 0.3 } }, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 12, ZOffset = 1 })
	return m
end

-- LAUNCH: at the release point, -Z = along the shot.  Everything leaves FORWARD: nothing crosses the caster's head.
local function buildLaunch(name: string): Model
	local m = Kit.root(name)
	local a = Kit.attachment(m.PrimaryPart, "Muzzle", CFrame.new(0, 0, -0.6))
	E(a, { Name = "MuzzleFlash", Role = "primary", Tier = 1, Texture = TX.hit2, Flipbook = "4x4", Count = 1, Locked = true, Life = 0.09,
		Size = { { 0, 2.6 }, { 1, 1.2 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 14, ZOffset = 1 })
	E(a, { Name = "MuzzleStar", Role = "primary", Tier = 1, Texture = TX.rays4, Count = 1, Locked = true, Life = 0.1,
		Size = { { 0, 2.8 }, { 1, 0.5 } }, Rotation = { 35, 55 }, Color = C.pale, LE = 1, Brightness = 10, ZOffset = 1.2 })
	E(a, { Name = "MuzzleDark", Role = "dark support", Tier = 1, Texture = TX.darkBurst, Count = 1, Locked = true, Life = 0.1,
		Size = { { 0, 2.2 }, { 1, 3.0 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0.3 }, { 1, 1 } }, Color = C.ink, LE = 0, ZOffset = -0.5 })
	-- the muzzle ring: born 0.6 studs ahead of the hand and thrown forward along the line (seen from behind the
	-- caster it opens around the lance's path, in front of the hand)
	E(a, { Name = "MuzzleRing", Role = "secondary", Tier = 1, Texture = TX.ringCrisp, Count = 1, Life = 0.2,
		Size = { { 0, 0.25 }, { 0.5, 1.1 }, { 1, 1.5 } }, Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Speed = 26, Drag = 7,
		Direction = "Front", Orientation = "VelocityPerpendicular", Color = C.mid, LE = 1, Brightness = 6 })
	E(a, { Name = "MuzzleRing2", Role = "secondary", Tier = 2, Texture = TX.spikeRing, Count = 1, Delay = 0.03, Life = 0.16,
		Size = { { 0, 0.3 }, { 1, 1.7 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Speed = 30, Drag = 7, Direction = "Front",
		Orientation = "VelocityPerpendicular", Color = C.pale, LE = 1, Brightness = 8 })
	E(a, { Name = "ShotStreaks", Role = "accent", Tier = 2, Texture = TX.streakDot, Count = 10, Life = { 0.1, 0.18 },
		Size = { { 0, 0.5 }, { 1, 0.08 } }, Speed = { 34, 60 }, Drag = 6, Spread = 14, Direction = "Front", Orientation = "VelocityParallel",
		Color = { { 0, C.pale }, { 1, C.mid } }, LE = 1, Brightness = 10 })
	E(a, { Name = "MuzzleGlints", Role = "accent", Tier = 2, Texture = TX.flare4, Count = 6, Life = { 0.25, 0.5 },
		Size = { { 0, 0 }, { 0.2, 0.3 }, { 0.5, 0.12 }, { 0.75, 0.26 }, { 1, 0 } }, Speed = { 6, 16 }, Drag = 5, Spread = 50, Direction = "Front",
		Accel = Vector3.new(0, -8, 0), Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	E(a, { Name = "MuzzleMist", Role = "secondary", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 3, Life = { 0.3, 0.45 },
		Size = { { 0, 0.5 }, { 1, 1.5 } }, Transparency = { { 0, 0.55 }, { 1, 1 } }, Speed = { 6, 12 }, Drag = 5, Spread = 30, Direction = "Front",
		Rotation = { -180, 180 }, Color = C.pale, LE = 0, Brightness = 1 })
	-- a small cold light ahead of the hand (round 1's light at the hand tinted the caster on dark backdrops)
	local la = Kit.attachment(m.PrimaryPart, "LightAt", CFrame.new(0, 0, -3))
	Kit.light(la, { Name = "ReleaseLight", Tier = 2, Color = C.deep, Range = 5, Peak = 1.1, In = 0.02, Out = 0.14 })
	return m
end

-- BODY: Loop layers on the carrier; carrier pivot = lance TIP, -Z = travel.  k = 1 normal, 1.25 charged.
local function buildBody(name: string, k: number): Model
	local m = Kit.root(name)
	local L = 7 * k
	local ws = 2.3 * k
	-- the crystal: driven by fire() (Tier 9: the cue player never shows it), tip at the carrier, base L behind
	local lance = crystal(m, "crystal_lance", { Name = "Lance", Role = "accent", Tier = 9, Scale = Vector3.new(ws, L / 2, ws),
		CFrame = CFrame.new(0, 0, L) * CFrame.Angles(-math.pi / 2, 0, 0), Duration = 0.01, Glow = 3.2, Tint = "#c4e1ff" })
	lance:SetAttribute("LanceLen", L)
	lance:SetAttribute("LanceW", ws)
	-- (Phase C) the spearhead: three crystal fins swept back round the shaft, 0.7 studs behind the tip.  Seen head-on
	-- (the target's view, where a thin lance is a dot) they are a three-bladed star of blue crystal that turns with the
	-- roll, 2.8 studs across (inside HEAD_W); from the side they are the barbs that give the lance its front.  Driven
	-- by fire() like the shaft (Tier 9).  The charged shot's frozen wake is made of the same fins.
	for i = 1, 3 do
		local a = (i - 1) * 2 * math.pi / 3 + 0.5
		local radial = Vector3.new(math.cos(a), math.sin(a), 0)
		local sweep = math.rad(54)
		local axis = (radial * math.cos(sweep) + Vector3.zAxis * math.sin(sweep)).Unit
		local x = Vector3.zAxis:Cross(axis).Unit
		local cf = CFrame.fromMatrix(radial * 0.12 * k + Vector3.new(0, 0, 0.7 * k), x, axis)
		local sc = Vector3.new(1.5 * k, 1.05 * k, 1.5 * k) -- 2.1 studs long (the shard mesh is 2 units long), 0.9 wide
		local fin = crystal(m, "crystal_shard", { Name = "Fin" .. i, Role = "primary", Tier = 9, Scale = sc, CFrame = cf, Duration = 0.01,
			Glow = 2.2, Tint = "#86b6ff" })
		fin:SetAttribute("FinCF", cf)
		fin:SetAttribute("FinScale", sc)
	end
	local tip = Kit.attachment(m.PrimaryPart, "Tip", CFrame.new(0, 0, -0.1))
	local head = Kit.attachment(m.PrimaryPart, "Head", CFrame.new(0, 0, L * 0.22))
	local mid = Kit.attachment(m.PrimaryPart, "Mid", CFrame.new(0, 0, L * 0.5))
	local back = Kit.attachment(m.PrimaryPart, "Back", CFrame.new(0, 0, L * 0.85))

	-- 1. the head: locked light.  A white-hot spindle along the travel line, a teardrop of colour around it, a star
	--    at the tip, a hot core.  This is what reads at 40 and at 100 studs.
	E(mid, { Name = "Spindle", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.spindle, Rate = 30, Life = 0.09,
		Size = L * 0.6, Squash = -0.6, Rotation = 90, Speed = 0.02, Direction = "Front", Orientation = "VelocityParallel",
		Transparency = { { 0, 0.2 }, { 1, 0.35 } }, Color = C.pale, LE = 1, Brightness = 12 })
	-- the colour body (Phase B: beside FIREBALL at 98 studs the head was a white dot on a hairline, 1 % of its box).
	-- Three layers that stay BLUE on a light sky (alpha-blended or darkening, never additive; 3 copies alive each):
	-- a teardrop along the travel line with its fat end forward, a soft fill, and a cloud flipbook that boils and
	-- turns inside it, about 3 studs across.  The white is the small core and the star at the tip, nothing else.
	-- (The swirl flipbooks of the ice kit are thin arcs: at this size they are specks, not a body.)
	E(mid, { Name = "Teardrop", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.teardrop, Rate = 20, Life = 0.15,
		Size = L * 0.6, Squash = -0.4, Rotation = -90, Speed = 0.02, Direction = "Front", Orientation = "VelocityParallel",
		Transparency = { { 0, 0.1 }, { 1, 0.3 } }, Color = C.deep, LE = -1, Brightness = 8, ZOffset = -0.4 })
	E(head, { Name = "BodyFill", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.spec, Rate = 18, Life = 0.16,
		Size = 3.6 * k, Transparency = { { 0, 0.15 }, { 1, 0.3 } }, Color = C.deep, LE = -1, Brightness = 7, ZOffset = -0.6 })
	E(head, { Name = "BodyTurn", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = TX.smokeB, Flipbook = "4x4", Rate = 12,
		Life = { 0.22, 0.3 }, Size = { { 0, 1.9 * k }, { 1, 2.6 * k } }, Rotation = { -180, 180 }, RotSpeed = { -320, 320 },
		Transparency = { { 0, 0.15 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, C.deep }, { 1, C.shade } }, LE = 0, Brightness = 2, ZOffset = 0.2 })
	-- (Phase C) the face of the head: a saturated blue disc that lies ACROSS the travel line, so the camera the shot
	-- flies at sees a blue body inside the rim instead of the white of the additive tip layers on a pale floor.
	E(head, { Name = "FrontFace", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.spec, Rate = 16, Life = 0.16,
		Size = 4.4 * k, Transparency = { { 0, 0.15 }, { 1, 0.3 } }, Speed = 0.02, Direction = "Front", Orientation = "VelocityPerpendicular",
		Color = C.deep, LE = -1, Brightness = 7, ZOffset = -0.3 })
	-- (Phase C: the star was 1.5 -> 1.0 and, head-on, covered the whole colour body with white: on a pale floor the
	-- incoming shot was a white dot on white.  The white is a smaller core now and the blue shows round it.)
	E(tip, { Name = "TipStar", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.star4, Rate = 30, Life = 0.07,
		Size = { { 0, 0.95 * k }, { 1, 0.7 * k } }, Rotation = { 0, 90 }, RotSpeed = { -260, 260 }, Color = C.pale, LE = 1, Brightness = 14, ZOffset = 1 })
	-- (Phase C) the front as the target sees it: a crisp dark-blue rim on the 1.5-stud radius and a turning corona of
	-- dark-blue spikes, both lying across the travel line (VelocityPerpendicular, like the bow pulse): head-on and from
	-- behind the caster they are a ring with a hot centre that holds on a pale floor, from the side they are edge-on
	-- and the shot stays a lance.  Alpha-blended (LE 0), saturated shade blue: nothing here is additive.
	E(tip, { Name = "FrontRim", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = TX.ringCrisp, Rate = 14, Life = 0.16,
		Size = Demo.HEAD_W / 2 / RING.crisp * k, Transparency = { { 0, 0 }, { 1, 0.15 } }, Speed = 0.02, Direction = "Front",
		Orientation = "VelocityPerpendicular", Rotation = { 0, 360 }, Color = C.shade, LE = 0, Brightness = 1, ZOffset = 0.8 })
	E(tip, { Name = "FrontCorona", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = TX.spikeRing, Rate = 14, Life = 0.22,
		Size = { { 0, 2.1 * k }, { 1, 2.6 * k } }, Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } }, Speed = 0.02, Direction = "Front",
		Orientation = "VelocityPerpendicular", Rotation = { 0, 360 }, RotSpeed = { 180, 260 }, Color = C.shade, LE = 0, Brightness = 1, ZOffset = 0.8 })
	-- long rays that flare at the tip once per pulse: with the bow ring they make the head a shape, not a point, head-on
	E(tip, { Name = "TipRays", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = TX.rays4, Rate = 1 / 0.18, Life = 0.17,
		Size = { { 0, 0.5 * k }, { 0.35, 2.7 * k }, { 1, 0.6 * k } }, Rotation = { 30, 60 }, Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 0.7 } },
		Color = C.pale, LE = 1, Brightness = 6, ZOffset = 0.8 })
	E(tip, { Name = "TipCore", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = TX.burstCore, Rate = 24, Life = 0.08,
		Size = 0.8 * k, Color = C.pale, LE = 1, Brightness = 20, ZOffset = 1.2 })
	E(head, { Name = "Aura", Role = "secondary", Tier = 2, Loop = true, Locked = true, Texture = TX.spec, Rate = 16, Life = 0.14,
		Size = 4.2 * k, Transparency = { { 0, 0.8 }, { 1, 0.88 } }, Color = C.deep, LE = 1, Brightness = 2 })
	E(head, { Name = "HeadDark", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = TX.spec, Rate = 16, Life = 0.14,
		Size = 3.2 * k, Transparency = { { 0, 0.25 }, { 1, 0.4 } }, Color = C.shade, LE = 0, ZOffset = -1.5 })

	-- 2. secondary motion with its own period (0.18 s): a spiked bow ring that opens around the tip and is left
	--    behind; head-on it is a growing ring of spikes, side-on a bright tick.  Plus hoops left standing in the air.
	E(tip, { Name = "BowPulse", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = TX.spikeRing, Rate = 1 / 0.18, Life = 0.2,
		Size = { { 0, 0.6 * k }, { 0.6, 3.0 * k }, { 1, 3.5 * k } }, Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Speed = 0.02,
		Direction = "Front", Orientation = "VelocityPerpendicular", Rotation = { 0, 360 }, RotSpeed = 140, Color = C.mid, LE = 1, Brightness = 5 })
	E(head, { Name = "Hoops", Role = "secondary", Tier = 2, Loop = true, Texture = TX.ringCrisp, Rate = 8, Life = 0.34,
		Size = { { 0, 0.9 * k }, { 1, 2.4 * k } }, Transparency = { { 0, 0.2 }, { 1, 1 } }, Speed = 0.5, Direction = "Front",
		Orientation = "VelocityPerpendicular", Color = C.mid, LE = 1, Brightness = 5 })
	E(mid, { Name = "Swirl", Role = "secondary", Tier = 2, Loop = true, Locked = true, Texture = TX.ringThin, Rate = 7, Life = 0.3,
		Size = { { 0, 0.9 * k }, { 1, 1.7 * k } }, Transparency = { { 0, 0.15 }, { 1, 1 } }, Speed = 0.02, Direction = "Front",
		Orientation = "VelocityPerpendicular", Rotation = { 0, 360 }, RotSpeed = { 320, 520 }, Color = C.pale, LE = 1, Brightness = 5 })

	-- 3. the wake: three trails from the same pair of attachments (film each alone: pass.only)
	local tz = 1.2 * k
	local function trailPair(w: number, nm: string)
		return Kit.attachment(m.PrimaryPart, nm .. "A", CFrame.new(w, 0, tz)), Kit.attachment(m.PrimaryPart, nm .. "B", CFrame.new(-w, 0, tz))
	end
	-- (Phase B) the wake is ONE closed body that tapers from the head's width to nothing: WakeBody, an alpha-blended
	-- soft strip in the palette's blues (FIREBALL's own trail recipe: LightEmission near 0, Brightness up).  The hot
	-- core is a thin line inside it, the braided wisp its ragged edge, the dark partner a wider shadow under it.
	-- (Phase C: at Brightness 4 the mid-blue strip came out near white, and from the side at 56 studs on a pale floor
	-- the wake was a pale hairline.  The body is a saturated deep blue at Brightness 1.5 now and the dark partner
	-- below is its shade-blue edge: wider than the body, opaque at the head, so the wake is one closed blue shape
	-- with a darker rim on white and a blue shape with a hot line in it on black.)
	local b0, b1 = trailPair(1.9 * k, "Body")
	local bodyT = Kit.trail(m.PrimaryPart, b0, b1, { Name = "WakeBody", Role = "primary", Tier = 1, Loop = true, Texture = A.T.trail_soft_v,
		TextureMode = "Stretch", TextureLength = 1, Life = 0.42, Width = { { 0, 1 }, { 0.4, 0.62 }, { 1, 0.05 } },
		Transparency = { { 0, 0 }, { 0.5, 0.25 }, { 1, 1 } }, Color = { { 0, C.deep }, { 0.5, C.deep }, { 1, C.shade } },
		LE = 0, Brightness = 1.5, FaceCamera = true })
	bodyT:SetAttribute("TrailZ", tz)
	local c0, c1 = trailPair(0.5 * k, "Core")
	local core = Kit.trail(m.PrimaryPart, c0, c1, { Name = "WakeCore", Role = "primary", Tier = 1, Loop = true, Texture = TX.trailFlame,
		TextureMode = "Stretch", TextureLength = 1, Life = 0.32, Width = { { 0, 1 }, { 0.35, 0.55 }, { 1, 0.1 } },
		Transparency = { { 0, 0 }, { 0.3, 0.25 }, { 0.7, 0.6 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.2, C.pale }, { 1, C.mid } },
		LE = 1, Brightness = 4, FaceCamera = true })
	core:SetAttribute("TrailZ", tz)
	local w0, w1 = trailPair(1.5 * k, "Wisp")
	local wisp = Kit.trail(m.PrimaryPart, w0, w1, { Name = "WakeWisp", Role = "secondary", Tier = 1, Loop = true, Texture = TX.trailWisp,
		TextureMode = "Wrap", TextureLength = 9, Life = 0.6, Width = { { 0, 0.7 }, { 0.3, 1 }, { 1, 0.4 } },
		Transparency = { { 0, 0.15 }, { 0.6, 0.45 }, { 1, 1 } }, Color = { { 0, C.mid }, { 1, C.deep } }, LE = 0.3, Brightness = 3, FaceCamera = true })
	wisp:SetAttribute("TrailZ", tz)
	-- (Phase C, second pass: the soft strip shows about a third of its width, so even at 5.4 studs across it was a
	-- haze round a hairline at 56 studs.  The dark partner is the kit's hard-edged tapered blade now, stretched once
	-- over the whole wake at constant width: the TEXTURE carries the taper, wide at the head, a point at the tail.)
	local d0, d1 = trailPair(1.6 * k, "Dark")
	local dark = Kit.trail(m.PrimaryPart, d0, d1, { Name = "WakeDark", Role = "dark support", Tier = 1, Loop = true, Texture = A.T.trail_tapered_toon_v,
		TextureMode = "Stretch", TextureLength = 1, Life = 0.5, Width = { { 0, 1 }, { 1, 1 } },
		Transparency = { { 0, 0.05 }, { 0.5, 0.3 }, { 1, 1 } }, Color = { { 0, C.shade }, { 1, C.navy } }, LE = 0, Brightness = 1, FaceCamera = true })
	dark:SetAttribute("TrailZ", tz)

	-- 4. shed into the air (world space; rates at or above speed / 3): glitter that falls, star glints that
	--    flicker, crystal chips, cold mist that curls, crescent wisps
	local shed = Kit.carrier(m, "Shed", CFrame.new(0, 0, L * 0.6), Vector3.new(1.4 * k, 1.4 * k, L * 0.7))
	E(shed, { Name = "Glitter", Role = "secondary", Tier = 1, Loop = true, Texture = TX.dot, Rate = 46, Life = { 0.55, 1.1 },
		Size = { { 0, 0.16 }, { 0.3, 0.07 }, { 0.5, 0.15 }, { 0.75, 0.06 }, { 1, 0 } }, Speed = { 0.5, 3 }, Spread = 180, Drag = 1.5,
		Accel = Vector3.new(0, -7, 0), Shape = "Box", Color = C.pale, LE = 1, Brightness = 15 })
	E(shed, { Name = "StarGlints", Role = "accent", Tier = 2, Loop = true, Texture = TX.flare4, Rate = 14, Life = { 0.45, 0.9 },
		Size = { { 0, 0 }, { 0.15, 0.42 }, { 0.4, 0.16 }, { 0.6, 0.36 }, { 0.8, 0.12 }, { 1, 0 } }, Speed = { 0.5, 2.5 }, Spread = 180,
		Accel = Vector3.new(0, -5, 0), Shape = "Box", Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	E(shed, { Name = "Chips", Role = "secondary", Tier = 2, Loop = true, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Rate = 16,
		Life = { 0.4, 0.7 }, Size = { { 0, 0.34 * k }, { 1, 0.1 } }, Speed = { 2, 6 }, Spread = 70, Direction = "Back", Drag = 2,
		Accel = Vector3.new(0, -26, 0), Shape = "Box", Rotation = { -180, 180 }, RotSpeed = { -360, 360 }, Color = C.pale, LE = 0.6, Brightness = 4 })
	-- (Phase C: shed frost in the effect's blue, a little denser, so it lingers as a visible fringe on a pale floor)
	E(back, { Name = "ColdMist", Role = "secondary", Tier = 1, Loop = true, Texture = TX.puff, Rate = 24,
		Life = { 0.35, 0.6 }, Size = { { 0, 0.6 * k }, { 1, 1.5 * k } }, Speed = { 0.5, 2.2 }, Spread = 180, Drag = 3, Accel = Vector3.new(0, -4, 0),
		Rotation = { -180, 180 }, RotSpeed = { -40, 40 }, Transparency = { { 0, 0.45 }, { 0.5, 0.68 }, { 1, 1 } },
		Color = { { 0, "#8fb4ff" }, { 1, C.mid } }, LE = 0.3, Brightness = 1.6 })
	-- (the blue mist is shorter-lived and smaller than BUILD 14's pale one, and sinks: the shot flies at eye height, and
	-- what it sheds in its last studs hangs in front of the rooted player's first-person camera)
	E(back, { Name = "ColdMistDark", Role = "dark support", Tier = 2, Loop = true, Texture = TX.puff, Rate = 10,
		Life = { 0.45, 0.8 }, Size = { { 0, 0.55 * k }, { 1, 1.7 * k } }, Speed = { 0.5, 2 }, Spread = 180, Drag = 3,
		Rotation = { -180, 180 }, RotSpeed = { -40, 40 }, Transparency = { { 0, 0.55 }, { 0.5, 0.72 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1.5,
		ZOffset = -0.5 })
	E(back, { Name = "Wisps", Role = "accent", Tier = 3, Loop = true, Texture = TX.wind, Rate = 9, Life = { 0.25, 0.38 },
		Size = { { 0, 0.8 * k }, { 1, 1.8 * k } }, Speed = 0.3, Direction = "Front", Orientation = "VelocityPerpendicular",
		Rotation = { 0, 360 }, RotSpeed = { 260, 420 }, Transparency = { { 0, 0.3 }, { 1, 1 } }, Color = C.pale, LE = 0.6, Brightness = 3 })
	-- speed streaks left in the air around the path (they run backward relative to the lance)
	local vol = Kit.carrier(m, "Streaks", CFrame.new(0, 0, L * 0.4), Vector3.new(3.2 * k, 3.2 * k, L * 0.7))
	E(vol, { Name = "Speedlines", Role = "accent", Tier = 3, Loop = true, Texture = TX.streakDot, Rate = 30, Life = { 0.12, 0.2 },
		Size = { { 0, 0.5 }, { 1, 0.14 } }, Speed = { 5, 10 }, Direction = "Back", Shape = "Box", ShapeStyle = "Surface",
		Orientation = "VelocityParallel", Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = C.pale, LE = 1, Brightness = 8 })
	Kit.light(head, { Name = "TravelLight", Tier = 2, Loop = true, Color = C.deep, Range = 9, Peak = 1.0, In = 0.05, Out = 0.1 })
	-- 5. (Phase C) the floor cue: fire() keeps this carrier on the ground straight under the tip (one ray down per step,
	--    at most 12 studs).  A soft shade-blue spot under the head and a frost track that fades in half a second.  It
	--    is under and behind the shot, never ahead of it: it tells the lane and the distance (which a head-on dot does
	--    not), and nothing about where the shot will be that the head itself does not show.
	local cue = Kit.carrier(m, "FloorCue", CFrame.new(0, -3.6, 0.6), Vector3.new(0.2, 0.2, 0.2))
	local ca = Kit.attachment(cue, "Up")
	E(ca, { Name = "FloorShade", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = TX.spec, Rate = 14, Life = 0.16,
		Size = 3.4 * k, Transparency = { { 0, 0.3 }, { 1, 0.45 } }, Speed = 0.02, Direction = "Top", Orientation = "VelocityPerpendicular",
		Color = C.shade, LE = 0, Brightness = 1 })
	E(ca, { Name = "FloorFrost", Role = "secondary", Tier = 2, Loop = true, Texture = TX.puff, Rate = 44, Life = { 0.4, 0.55 },
		Size = { { 0, 0.8 * k }, { 1, 1.5 * k } }, Transparency = { { 0, 0.35 }, { 0.6, 0.6 }, { 1, 1 } }, Speed = 0.02, Direction = "Top",
		Orientation = "VelocityPerpendicular", Rotation = { -180, 180 }, Color = { { 0, C.mid }, { 1, C.deep } }, LE = 0.15, Brightness = 1.5 })
	return m
end

-- WAKE (charged only): crystal shards left standing in the air along the path; -Z = travel
local function buildWake(name: string): Model
	local m = Kit.root(name)
	local r = Random.new(23)
	for i = 1, 3 do
		local a = (i - 1) * 2 * math.pi / 3 + rnd(r, -0.2, 0.2)
		local radial = Vector3.new(math.cos(a), math.sin(a), 0)
		local sweep = math.rad(rnd(r, 46, 60)) -- swept back from the radial direction toward +Z
		local axis = (radial * math.cos(sweep) + Vector3.zAxis * math.sin(sweep)).Unit
		local x = Vector3.zAxis:Cross(axis).Unit
		local len = rnd(r, 1.9, 2.5) -- (revision 2: at 2.3-3.0 the blades were solid blue objects next to the camera)
		local cf = CFrame.fromMatrix(radial * 0.22, x, axis)
		local sc = Vector3.new(1.2, len / 2, 1.2)
		crystal(m, "crystal_shard", { Name = "Blade" .. i, Role = "primary", Tier = 1, Scale = sc, CFrame = cf, Duration = 0.47,
			Scale0 = Vector3.new(0.5, 0.05, 0.5), Scale1 = Vector3.one, Ease = "glStake", Glow = 3 })
		crystal(m, "crystal_shard", { Name = "Fall" .. i, Role = "secondary", Tier = 1, Scale = sc, CFrame = cf, Delay = 0.47, Duration = 0.5,
			Scale0 = 1, Scale1 = 0.08, Ease = "glFall", Drift = Vector3.new(rnd(r, -1, 1), 1.5, rnd(r, -1, 1)), Gravity = 40,
			Spin = Vector3.new(rnd(r, -240, 240), 0, rnd(r, -240, 240)), Cracked = true })
	end
	local a = Kit.attachment(m.PrimaryPart, "Glint")
	E(a, { Name = "WakeGlint", Role = "accent", Tier = 2, Texture = TX.star4, Count = 1, Delay = 0.04, Locked = true, Life = 0.16,
		Size = { { 0, 0 }, { 0.3, 1.2 }, { 1, 0 } }, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 12 })
	E(a, { Name = "WakeFrost", Role = "secondary", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 2, Life = { 0.4, 0.6 },
		Size = { { 0, 0.6 }, { 1, 1.6 } }, Transparency = { { 0, 0.6 }, { 1, 1 } }, Speed = { 0.5, 2 }, Spread = 180, Rotation = { -180, 180 },
		Color = C.pale, LE = 0, Brightness = 1 })
	return m
end

-- DIP: one frame before contact, at the point about to be hit, -Z = normal.  A dark jagged burst: the flash gets a
-- frame of darkness to explode out of.
local function buildDip(name: string): Model
	local m = Kit.root(name)
	local a = Kit.attachment(m.PrimaryPart, "At")
	E(a, { Name = "DipBurst", Role = "anticipation", Tier = 1, Texture = TX.darkBurst, Count = 1, Life = 0.06,
		Size = { { 0, 4.6 }, { 1, 2.6 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0.15 }, { 0.7, 0.2 }, { 1, 1 } }, Color = C.ink,
		LE = 0, ZOffset = 1.5 })
	E(a, { Name = "DipDisc", Role = "anticipation", Tier = 1, Texture = TX.spec, Count = 1, Life = 0.06,
		Size = { { 0, 4.2 }, { 1, 2.4 } }, Transparency = { { 0, 0.4 }, { 1, 0.7 } }, Color = C.ink, LE = 0, ZOffset = 1 })
	return m
end

-- BURST: at the hit point on a character, -Z = surface normal (back toward the shooter).  k scales it (charged).
local function buildBurst(name: string, k: number): Model
	local m = Kit.root(name)
	local a = Kit.attachment(m.PrimaryPart, "Hit")
	-- the contact flash: 2-3 frames, angular (a snowflake star, a ring of spikes, a white flipbook core)
	E(a, { Name = "FlashStar", Role = "primary", Tier = 1, Texture = TX.snowStar, Flipbook = "2x2", FlipMode = "Random", Count = 1, Life = 0.055,
		Size = { { 0, 4.6 }, { 1, 6.2 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 12, ZOffset = 2.5 })
	E(a, { Name = "FlashCore", Role = "primary", Tier = 1, Texture = TX.hit2, Flipbook = "4x4", Count = 1, Life = 0.07,
		Size = { { 0, 4.4 }, { 1, 3.0 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 20, ZOffset = 3 })
	E(a, { Name = "FlashSpikes", Role = "primary", Tier = 1, Texture = TX.spikeRing, Count = 1, Life = 0.11,
		Size = { { 0, 2.2 }, { 0.5, 5.6 }, { 1, 6.6 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } },
		Color = C.mid, LE = 1, Brightness = 10, ZOffset = 2 })
	-- (Phase C: on a pale floor the contact was a white flash on white.  The white keeps its size; behind it stand a
	-- deep-blue snowflake star and a shade-blue jagged burst that are LARGER than the white layers and alpha-blended,
	-- so the first frames are a white core in a blue star with a dark-blue spiked rim.  Before: one ink burst smaller
	-- than the white, at transparency 0.3, which the white covered.)
	E(a, { Name = "FlashBlue", Role = "primary", Tier = 1, Texture = TX.snowStar, Flipbook = "2x2", FlipMode = "Random", Count = 1, Life = 0.15,
		Size = { { 0, 6.4 }, { 1, 9.4 } },Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Color = C.deep, LE = 0,
		Brightness = 2, ZOffset = 2.2 })
	E(a, { Name = "FlashDark", Role = "dark support", Tier = 1, Texture = TX.darkBurst, Count = 1, Life = 0.18,
		Size = { { 0, 5.8 }, { 1, 9.0 } },Rotation = { -180, 180 }, Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = C.shade, LE = 0,
		Brightness = 1, ZOffset = 1.4 })
	E(a, { Name = "FlashRays", Role = "accent", Tier = 2, Texture = TX.rays4, Count = 1, Delay = 0.04, Life = 0.16,
		Size = { { 0, 3.4 }, { 1, 0.6 } }, Rotation = { 30, 60 }, Color = C.pale, LE = 1, Brightness = 10, ZOffset = 2.6 })
	-- a volume of swirling cold around the hit for a third of a second: bright swirl shells with dark navy crescents
	-- inside them (round 2, revision 1: next to ICESHOT-1 the hit was a flash and then bare crystal)
	-- (Phase B: beside ICESHOT-1 at 56 studs the additive shell did not show at all on a light floor: motion 1.5
	-- against 6.6 in the first half second, near-white 0.5 % against 1.8 %.)  The mass is alpha-blended now, lives
	-- for half a second, is drawn IN FRONT of the crystal that erupts behind it (ZOffset), and has four parts: pale
	-- cloud shapes that boil and turn, a saturated blue mass inside them, an ink twin behind, curled swooshes on top,
	-- round a small hot core.  (The swirl flipbooks used before are thin arcs: they were never a mass at this size.)
	E(a, { Name = "ColdMass", Role = "secondary", Tier = 1, Texture = TX.smokeB, Flipbook = "4x4", Count = 4, Delay = 0.02, Life = { 0.45, 0.7 },
		Size = { { 0, 3.2 }, { 0.25, 5.6 }, { 1, 7.0 } }, Rotation = { -180, 180 }, RotSpeed = { -220, 220 }, Speed = { 1, 4 }, Spread = 180, Drag = 3,
		Transparency = { { 0, 0.1 }, { 0.4, 0.35 }, { 1, 1 } }, Color = { { 0, C.mid }, { 1, C.deep } }, LE = 0, Brightness = 3, ZOffset = 3 })
	E(a, { Name = "ColdMassDeep", Role = "secondary", Tier = 1, Texture = TX.smokeRoll, Flipbook = "4x4", Count = 3, Delay = 0.02, Life = { 0.4, 0.6 },
		Size = { { 0, 3.0 }, { 0.3, 5.0 }, { 1, 6.0 } }, Rotation = { -180, 180 }, RotSpeed = { -280, 280 }, Transparency = { { 0, 0.1 }, { 0.5, 0.35 }, { 1, 1 } },
		Color = C.deep, LE = -0.5, Brightness = 5, ZOffset = 2.6 })
	E(a, { Name = "ColdMassDark", Role = "dark support", Tier = 1, Texture = TX.smokeB, Flipbook = "4x4", Count = 3, Delay = 0.02, Life = { 0.4, 0.65 },
		Size = { { 0, 3.4 }, { 0.4, 6.0 }, { 1, 7.4 } }, Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Speed = { 1, 5 }, Spread = 180, Drag = 3,
		Transparency = { { 0, 0.1 }, { 0.5, 0.35 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1.5, ZOffset = 2.2 })
	E(a, { Name = "SwooshesDark", Role = "dark support", Tier = 1, Texture = TX.swoosh, Flipbook = "4x4", Count = 4, Delay = 0.02, Life = { 0.35, 0.5 },
		Size = { { 0, 3.6 }, { 0.4, 6.4 }, { 1, 7.6 } }, Rotation = { -180, 180 }, RotSpeed = { -380, 380 }, Transparency = { { 0, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = C.navy, LE = 0, Brightness = 1, ZOffset = 3.1 })
	E(a, { Name = "Swooshes", Role = "accent", Tier = 2, Texture = TX.swoosh, Flipbook = "4x4", Count = 3, Delay = 0.02, Life = { 0.3, 0.45 },
		Size = { { 0, 3.0 }, { 0.4, 5.5 }, { 1, 6.5 } }, Rotation = { -180, 180 }, RotSpeed = { -420, 420 }, Transparency = { { 0, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = C.pale, LE = 1, Brightness = 6, ZOffset = 3.3 })
	E(a, { Name = "CoreGlow", Role = "primary", Tier = 1, Texture = TX.spec, Count = 1, Delay = 0.03, Life = 0.26,
		Size = { { 0, 2.2 }, { 1, 0.8 } }, Transparency = { { 0, 0.1 }, { 0.6, 0.35 }, { 1, 1 } }, Color = C.pale, LE = 1, Brightness = 8, ZOffset = 3.6 })
	E(a, { Name = "CoreSpikes", Role = "primary", Tier = 1, Texture = TX.burstCore, Count = 2, Delay = 0.03, Life = { 0.24, 0.3 },
		Size = { { 0, 3.6 }, { 1, 1.6 } }, Rotation = { -180, 180 }, RotSpeed = { -120, 120 }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Color = C.hot, LE = 1, Brightness = 30, ZOffset = 3.8 })
	-- (revision 2) the nova: thin ragged rings of light that open from the hit to the root radius in a sixth of a second
	-- and are gone by half a second: for that moment the effect is a volume of light as wide as the root, not a
	-- crown of crystal with a flash on it (line-up v1: ours was the smallest and the least luminous of the row)
	E(a, { Name = "NovaShell", Role = "secondary", Tier = 1, Texture = TX.swirlB, Flipbook = "4x4", Count = 4, Delay = 0.02, Life = { 0.34, 0.5 },
		Size = { { 0, 2.6 }, { 0.3, 7.2 }, { 1, 8.6 } }, Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Transparency = { { 0, 0.05 }, { 0.4, 0.4 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 1, C.mid } }, LE = 1, Brightness = 6, ZOffset = 2.8 })
	E(a, { Name = "NovaShellDeep", Role = "secondary", Tier = 1, Texture = TX.swirlB, Flipbook = "4x4", Count = 3, Delay = 0.02, Life = { 0.34, 0.5 },
		Size = { { 0, 2.6 }, { 0.3, 7.0 }, { 1, 8.4 } }, Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Transparency = { { 0, 0.1 }, { 0.4, 0.45 }, { 1, 1 } },
		Color = { { 0, C.deep }, { 1, C.shade } }, LE = 0, Brightness = 3, ZOffset = 2.6 })
	E(a, { Name = "NovaGlow", Role = "secondary", Tier = 2, Texture = TX.spec, Count = 1, Delay = 0.02, Life = 0.4,
		Size = { { 0, 4 }, { 0.3, 11 }, { 1, 13 } }, Transparency = { { 0, 0.55 }, { 0.3, 0.7 }, { 1, 1 } }, Color = C.mid, LE = 1, Brightness = 3, ZOffset = 1 })
	-- (revision 2: at 0.35-0.5 s this ring outlived the flash and read as a bubble standing around the target's head;
	-- now it is a shell that leaves in a quarter of a second)
	E(a, { Name = "SwirlRing", Role = "accent", Tier = 2, Texture = TX.ringThin, Count = 2, Delay = 0.03, Life = { 0.2, 0.27 },
		Size = { { 0, 1.5 }, { 0.4, 5.2 }, { 1, 7.2 } }, Rotation = { -180, 180 }, RotSpeed = { 240, 420 }, Transparency = { { 0, 0.1 }, { 0.5, 0.5 }, { 1, 1 } },
		Color = C.pale, LE = 1, Brightness = 10, ZOffset = 1.6 })
	-- the far read (revision 2: from behind the caster the hit sits 45-90 studs away and was a 30-pixel blob): an upright
	-- needle of light over the target for a fifth of a second, with the dark navy partner the reference gives this texture
	local up = Kit.attachment(m.PrimaryPart, "Pillar", CFrame.new(0, 3.4, 0))
	E(up, { Name = "Pillar", Role = "primary", Tier = 1, Texture = TX.spindle, Count = 1, Delay = 0.02, Life = 0.2,
		Size = { { 0, 3 }, { 0.25, 7.5 }, { 1, 8.5 } }, Transparency = { { 0, 0 }, { 0.45, 0.2 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.mid } },
		LE = 1, Brightness = 9, Orientation = "FacingCameraWorldUp", ZOffset = 2.2 })
	E(up, { Name = "PillarDark", Role = "dark support", Tier = 2, Texture = TX.spindle, Count = 1, Delay = 0.02, Life = 0.27,
		Size = { { 0, 3.6 }, { 0.25, 9 }, { 1, 10 } }, Transparency = { { 0, 0.25 }, { 0.5, 0.45 }, { 1, 1 } }, Color = C.navy,
		LE = 0, Brightness = 1, Orientation = "FacingCameraWorldUp", ZOffset = 0.6 })
	E(a, { Name = "ChipsDark", Role = "dark support", Tier = 2, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 10,
		Life = { 0.45, 0.8 }, Size = { { 0, 0.6 }, { 1, 0.2 } }, Speed = { 14, 30 }, Direction = "Back", Spread = 80, Drag = 3.5, Accel = Vector3.new(0, -42, 0),
		Rotation = { -180, 180 }, RotSpeed = { -420, 420 }, Color = C.ink, LE = 0, Brightness = 1, ZOffset = 0.8 })
	-- (Phase C: the dark chips went out in a full sphere and four of them flew up the lane through the rooted player's
	-- first-person view.  The burst's Front is the hit normal, toward the caster: they go Back now, on past the target.)
	-- thrown outward: crystal chips with gravity, streak glints with drag, star glints that linger and flicker
	E(a, { Name = "Chips", Role = "secondary", Tier = 1, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 20,
		Life = { 0.45, 0.8 }, Size = { { 0, 0.5 }, { 1, 0.16 } }, Speed = { 16, 34 }, Spread = 180, Drag = 3.5, Accel = Vector3.new(0, -42, 0),
		Rotation = { -180, 180 }, RotSpeed = { -420, 420 }, Color = C.pale, LE = 0.6, Brightness = 4, ZOffset = 1 })
	E(a, { Name = "Streaks", Role = "accent", Tier = 1, Texture = TX.glint, Count = 26, Life = { 0.3, 0.7 },
		Size = { { 0, 0.7 }, { 1, 0.18 } }, Speed = { 22, 70 }, Spread = 180, Drag = 5.2, Orientation = "VelocityParallel",
		Color = C.pale, LE = 1, Brightness = 20 })
	E(a, { Name = "Lingering", Role = "accent", Tier = 2, Texture = TX.flare4, Count = 26, Life = { 0.8, 1.8 },
		Size = { { 0, 0 }, { 0.1, 0.72 }, { 0.3, 0.26 }, { 0.5, 0.6 }, { 0.75, 0.2 }, { 1, 0 } }, Speed = { 16, 60 }, Spread = 180, Drag = 5.2,
		Accel = Vector3.new(0, -4, 0), Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	-- (Phase B) the sparkle field: dots thrown past the 7-stud ring that hang and twinkle for one to two seconds
	-- (the ice references' numbers scaled to this radius: speed over drag = 4 to 13 studs of travel)
	E(a, { Name = "SparkField", Role = "accent", Tier = 1, Texture = TX.dot, Count = 90, Life = { 0.9, 2.0 },
		Size = { { 0, 0.42 }, { 0.15, 0.14 }, { 0.3, 0.36 }, { 0.5, 0.12 }, { 0.7, 0.3 }, { 0.85, 0.1 }, { 1, 0 } }, Speed = { 26, 82 }, Spread = 180,
		Drag = 6.2, Accel = Vector3.new(0, -2.5, 0), Color = C.pale, LE = 1, Brightness = 15 })
	-- (Phase B) dark chunks of frozen ground with gravity: the bold ink accent that reads at 31 and 56 studs
	-- BUILD 14: dark BLUE ice, smaller and fewer, tier 2.  BUILD 13's navy chunks (0.95, 14) read as black lumps on a light
	-- floor and flew at the rooted player's own camera (d5sp first person, +0.12 s)
	-- BUILD 15 (Phase C): the chunks left this template.  Born at the hit point with a full-sphere spread, two of them
	-- crossed the rooted player's first-person view at +0.12 s (d5sv).  They are in ROOT now (ChunksL / R / B): born
	-- 2.7 studs out beside and behind the target and thrown outward only.
	-- cold mist thrown OUTWARD in a shell (not at the target's eyes: round 1's mist hid the root from the target),
	-- with its ink twin (the reference pairs every bright layer with a "darker one")
	local shell = Kit.carrier(m, "MistShell", CFrame.identity, Vector3.new(1.6, 1.6, 1.6))
	E(shell, { Name = "MistOut", Role = "secondary", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 12, Life = { 0.5, 0.9 },
		Size = { { 0, 1.6 }, { 1, 5.0 } }, Transparency = { { 0, 0.5 }, { 0.5, 0.72 }, { 1, 1 } }, Speed = { 14, 28 }, Drag = 6,
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -180, 180 }, Color = C.pale, LE = 0.4, Brightness = 2.5 })
	E(shell, { Name = "MistOutDark", Role = "dark support", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 7, Life = { 0.5, 0.85 },
		Size = { { 0, 1.4 }, { 1, 4.4 } }, Transparency = { { 0, 0.45 }, { 0.5, 0.7 }, { 1, 1 } }, Speed = { 12, 24 }, Drag = 6,
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -180, 180 }, Color = C.shade, LE = 0, Brightness = 1.5, ZOffset = -0.5 })
	Kit.light(a, { Name = "BurstLight", Tier = 2, Color = C.mid, Range = 11, Peak = 2.6, In = 0.02, Out = 0.22 })
	if k ~= 1 then Kit.rescale(m, k) end
	return m
end

-- ROOT: at the ground under the rooted character, Y up, -Z = the shot's direction (so +Z looks back at the caster).
-- k = stake height scale; tomb = an inner ring of crystals around the target (charged).
local function buildRoot(name: string, k: number, tomb: boolean): Model
	local m = Kit.root(name)
	local R = Demo.ROOT_R
	local T = Demo.ROOT_TIME
	local g = ground(m, "Ground", 0.12)
	local g2 = ground(m, "Ground2", 0.2)
	local flat = { Speed = 0.02, Direction = "Top", Orientation = "VelocityPerpendicular" }
	local function F(att, s)
		for k2, v in pairs(flat) do if s[k2] == nil then s[k2] = v end end
		return E(att, s)
	end

	-- 1. the shock: a crisp ring that runs from the centre to the rim in 0.15 s and LANDS on it
	local sCrisp = R / RING.crisp
	F(g2, { Name = "Shock", Role = "primary", Tier = 1, Texture = TX.ringCrisp, Count = 1, Life = 0.3,
		Size = { { 0, sCrisp * 0.1 }, { 0.2, sCrisp * 0.62 }, { 0.5, sCrisp }, { 1, sCrisp } }, Transparency = { { 0, 0 }, { 0.5, 0 }, { 1, 0.6 } },
		Rotation = { 0, 360 }, Color = C.mid, LE = 1, Brightness = 6 })
	F(g, { Name = "ShockSpikes", Role = "secondary", Tier = 1, Texture = TX.spikeRing, Count = 1, Life = 0.2,
		Size = { { 0, 1 }, { 0.6, R / RING.spike }, { 1, R / RING.spike * 1.05 } }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
		Rotation = { 0, 360 }, Color = C.pale, LE = 1, Brightness = 5 })
	F(g, { Name = "ShockWind", Role = "secondary", Tier = 2, Texture = TX.wind, Count = 2, Life = 0.26,
		Size = { { 0, 1.5 }, { 1, R * 1.05 } }, Transparency = { { 0, 0.2 }, { 1, 1 } }, Rotation = { 0, 360 }, RotSpeed = { 380, 520 },
		Color = C.pale, LE = 0.6, Brightness = 3 })
	-- 2. the rim: the gameplay edge stays lit for the whole root (re-emitted crisp ring = shimmer), a dark floor
	--    inside it grounds the pale crystal on a light floor, frost fringe on the ground
	F(g2, { Name = "Rim", Role = "primary", Tier = 1, Texture = TX.ringCrisp, Rate = 14, Delay = 0.14, Duration = T - 0.14, Life = { 0.2, 0.28 },
		Size = { { 0, sCrisp * 0.992 }, { 1, sCrisp * 1.008 } }, Transparency = { { 0, 0.85 }, { 0.3, 0.5 }, { 1, 1 } }, Rotation = { 0, 360 },
		Color = C.deep, LE = 1, Brightness = 3 })
	F(g, { Name = "FloorDark", Role = "dark support", Tier = 1, Texture = TX.spec, Count = 1, Life = T + 0.35,
		Size = { { 0, R * 0.4 }, { 0.05, R * 1.5 }, { 1, R * 1.5 } }, Transparency = { { 0, 0.3 }, { 0.75, 0.4 }, { 1, 1 } }, Color = C.ink, LE = 0 })
	-- (Phase B) a jagged ink star on the ground under the ice: the dark shape the pale crown stands on, at 31 and 56 studs
	F(g, { Name = "FloorStar", Role = "dark support", Tier = 1, Texture = TX.darkBurst, Count = 1, Delay = 0.02, Life = T + 0.3,
		Size = { { 0, R * 0.5 }, { 0.05, R * 1.3 }, { 1, R * 1.38 } }, Transparency = { { 0, 0.15 }, { 0.8, 0.3 }, { 1, 1 } }, Rotation = { 0, 360 },
		Color = C.ink, LE = 0, Brightness = 1 })
	F(g, { Name = "FloorFrost", Role = "secondary", Tier = 1, Texture = TX.fringe, Count = 1, Life = T + 0.25,
		Size = { { 0, 1 }, { 0.07, R / RING.fringe }, { 1, R / RING.fringe } }, Transparency = { { 0, 0.1 }, { 0.1, 0.3 }, { 0.8, 0.4 }, { 1, 1 } },
		Rotation = { 0, 360 }, Color = C.deep, LE = 1, Brightness = 5 })
	local rim = annulus(m, "RimVol", R, 0.25)
	E(rim, { Name = "RimGlints", Role = "accent", Tier = 2, Texture = TX.flare4, Rate = 34, Delay = 0.15, Duration = T - 0.15, Life = { 0.25, 0.5 },
		Size = { { 0, 0 }, { 0.2, 0.34 }, { 0.5, 0.12 }, { 0.75, 0.3 }, { 1, 0 } }, Speed = { 0.5, 2.5 }, Direction = "Top", Shape = "Disc",
		ShapePartial = 0.96, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	E(rim, { Name = "RimMist", Role = "secondary", Tier = 2, Texture = TX.puff, Rate = 24, Delay = 0.12, Duration = T - 0.2, Life = { 0.7, 1.2 },
		Size = { { 0, 0.7 }, { 1, 2.2 } }, Speed = { 0.3, 1.2 }, Direction = "Top", Shape = "Disc", ShapePartial = 0.9, Rotation = { -180, 180 },
		Transparency = { { 0, 0.55 }, { 0.5, 0.75 }, { 1, 1 } }, Color = C.pale, LE = 0.4, Brightness = 2.5 })
	-- (Phase B) soft cold matter in the hold: a mist shell that rolls out along the ground from the eruption, past the
	-- rim, and hangs for one to two seconds (low: under the target's eye line), with an ink twin under it
	E(g2, { Name = "GroundRoll", Role = "secondary", Tier = 1, Texture = TX.puff, Count = 16, Delay = 0.06, Life = { 1.0, 1.9 },
		Size = { { 0, 1.1 }, { 0.3, 2.6 }, { 1, 3.8 } }, Speed = { 16, 34 }, Drag = 3.6, Direction = "Front", Spread = { 4, 180 },
		Rotation = { -180, 180 }, RotSpeed = { -30, 30 }, Transparency = { { 0, 0.4 }, { 0.3, 0.62 }, { 0.7, 0.82 }, { 1, 1 } },
		Color = { { 0, C.pale }, { 1, C.mid } }, LE = 0.4, Brightness = 2.5 })
	E(g, { Name = "GroundRollDark", Role = "dark support", Tier = 2, Texture = TX.puff, Count = 9, Delay = 0.06, Life = { 0.9, 1.6 },
		Size = { { 0, 1.0 }, { 0.3, 2.3 }, { 1, 3.2 } }, Speed = { 14, 30 }, Drag = 3.6, Direction = "Front", Spread = { 3, 180 },
		Rotation = { -180, 180 }, RotSpeed = { -30, 30 }, Transparency = { { 0, 0.45 }, { 0.4, 0.68 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1.5,
		ZOffset = -0.6 })
	-- 3. the countdown: a thin ring that leaves the rim at contact and closes on the target exactly at ROOT_TIME,
	--    brightening as it closes
	local sThin = 1 / RING.thin
	F(g2, { Name = "Noose", Role = "primary", Tier = 1, Texture = TX.ringCrisp, Count = 1, Delay = 0.1, Life = T - 0.1,
		Size = { { 0, (R - 0.5) / RING.crisp }, { 1, 1.3 / RING.crisp } }, Transparency = { { 0, 0.5 }, { 0.6, 0.2 }, { 1, 0 } }, Rotation = { 0, 360 },
		RotSpeed = 110, Color = { { 0, C.mid }, { 0.7, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 5 })
	F(g2, { Name = "NooseThin", Role = "secondary", Tier = 2, Texture = TX.ringThin, Count = 1, Delay = 0.1, Life = T - 0.1,
		Size = { { 0, R * sThin }, { 1, 1.0 * sThin } }, Transparency = { { 0, 0.4 }, { 1, 0 } }, Rotation = { 0, 360 },
		RotSpeed = -160, Color = C.pale, LE = 1, Brightness = 10 })
	F(g, { Name = "NooseBroken", Role = "secondary", Tier = 2, Texture = TX.ringBroken, Count = 1, Delay = 0.1, Life = T - 0.1,
		Size = { { 0, R / RING.broken }, { 1, 1.2 / RING.broken } }, Transparency = { { 0, 0.7 }, { 0.6, 0.4 }, { 1, 0.1 } }, Rotation = { 0, 360 },
		RotSpeed = -70, Color = C.mid, LE = 1, Brightness = 5 })

	-- 4. the stakes.  Angles from +Z (toward the caster): open at the front, tallest behind the target.
	local r = Random.new(7)
	local function at(deg: number, radius: number): Vector3
		local a = math.rad(deg)
		return Vector3.new(math.sin(a) * radius, 0, math.cos(a) * radius)
	end
	local ro = R - 1.15
	-- inner clamps at the legs: first out of the ground
	for i, deg in ipairs({ 45, 135, 225, 315 }) do
		stake(m, "Clamp" .. i, { mesh = "crystal_spike", pos = at(deg + rnd(r, -6, 6), 1.5), h = ({ 2.7, 3.2, 3.0, 2.6 })[i] * k, w = 1.9,
			lean = 20, yaw = rnd(r, 0, 6), delay = 0.004 * i, tier = 1, pieces = 1 }, r)
	end
	-- a mid ring of low shards: 0.04 s
	for i, deg in ipairs({ 20, 95, 170, 250, 320 }) do
		stake(m, "Mid" .. i, { mesh = "crystal_shard", pos = at(deg, 3.6 + rnd(r, -0.3, 0.3)), h = rnd(r, 1.3, 1.9) * k, w = 1.5,
			lean = rnd(r, -12, 16), yaw = rnd(r, 0, 6), delay = 0.04 + 0.004 * i, tier = 2, twin = false, pieces = 1 }, r)
	end
	-- the crown at the rim: front (low, open) to back (clusters, tallest), 0.08 .. 0.12 s
	local crown = {
		{ 34, "crystal_shard", 2.0, 1.7, 26, 0.08 }, { -34, "crystal_shard", 2.2, 1.7, 24, 0.08 },
		{ 74, "crystal_spike", 3.4, 2.4, 22, 0.09 }, { -74, "crystal_spike", 3.7, 2.4, 22, 0.09 },
		{ 112, "crystal_spike", 4.7, 2.7, 19, 0.10 }, { -112, "crystal_spike", 4.4, 2.7, 20, 0.10 },
		{ 148, "crystal_cluster", 5.5, 2.3, 12, 0.11 }, { -148, "crystal_cluster", 5.2, 2.3, 13, 0.11 },
		{ 180, "crystal_cluster", 6.8, 2.7, 9, 0.12 },
	}
	for i, c in ipairs(crown) do
		stake(m, "Crown" .. i, { mesh = c[2], pos = at(c[1] + rnd(r, -4, 4), ro), h = c[3] * k, w = c[4], lean = c[5],
			yaw = c[2] == "crystal_cluster" and math.pi or rnd(r, 0, 6), delay = c[6], tier = 1, pieces = c[2] == "crystal_cluster" and 3 or 2 }, r)
	end
	if tomb then
		for i, deg in ipairs({ 0, 72, 144, 216, 288 }) do
			stake(m, "Tomb" .. i, { mesh = i % 2 == 0 and "crystal_cluster" or "crystal_spike", pos = at(deg + 36, 0.9),
				h = ({ 5.6, 5.0, 6.2, 5.2, 5.6 })[i], w = 2.6, lean = 9, yaw = rnd(r, 0, 6), delay = 0.03 + 0.008 * i, tier = 1, pieces = 2 }, r)
		end
	end
	-- 4b. (Phase B) the cue at the rooted player's own eye height.  The rim, the noose and the crown's feet are all on
	-- the ground, and a rooted player looks ahead, not down.  Six small shards hang in the air round the head, tips
	-- inward, and creep in for the whole root (the noose's countdown, where the eyes are); a thin halo at the same
	-- height closes with them.  Open toward the caster: no shard within 35 degrees of the shot line.
	local EYE = 4.35
	for i, deg in ipairs({ 38, 92, 150, 210, 268, 322 }) do
		local out = at(deg, 1)
		local axis = (-out + Vector3.new(0, -0.1, 0)).Unit
		local tang = Vector3.yAxis:Cross(out).Unit
		local cf = CFrame.fromMatrix(at(deg, 3.7) + Vector3.new(0, EYE + (i % 2 == 0 and 0.35 or -0.2), 0), tang, axis)
			* CFrame.Angles(0, rnd(r, 0, 6), 0)
		local sc = Vector3.new(1.05, 0.8, 1.05)
		local d = 0.1 + 0.012 * i
		crystal(m, "crystal_shard", { Name = "Shackle" .. i, Role = "secondary", Tier = 1, Scale = sc, CFrame = cf, Delay = d,
			Duration = T - d, Scale0 = Vector3.new(0.5, 0.02, 0.5), Scale1 = Vector3.one, Ease = "glStake", Drift = Vector3.new(0, 0.85, 0), Glow = 3.2 })
		crystal(m, "crystal_shard", { Name = "ShacklePiece" .. i, Role = "secondary", Tier = 2, Scale = sc * 0.8, CFrame = cf * CFrame.new(0, 0.9, 0),
			Delay = T, Duration = rnd(r, 0.45, 0.65), Scale0 = 1, Scale1 = 0.08, Ease = "glFall",
			Drift = Vector3.new(rnd(r, -2, 2), -rnd(r, 3, 6), rnd(r, -2, 2)), Gravity = 40,
			Spin = Vector3.new(rnd(r, -320, 320), rnd(r, -160, 160), rnd(r, -320, 320)), Cracked = true, Glow = 3.5 })
	end
	local eye = Kit.attachment(m.PrimaryPart, "Eye", CFrame.new(0, EYE, 0))
	F(eye, { Name = "EyeHalo", Role = "secondary", Tier = 1, Texture = TX.ringThin, Count = 1, Delay = 0.12, Life = T - 0.12,
		Size = { { 0, 3.9 * sThin }, { 1, 2.2 * sThin } }, Transparency = { { 0, 0.55 }, { 0.5, 0.3 }, { 1, 0.05 } }, Rotation = { 0, 360 }, RotSpeed = 150,
		Color = { { 0, C.mid }, { 1, C.pale } }, LE = 1, Brightness = 6 })
	F(eye, { Name = "EyeHaloDark", Role = "dark support", Tier = 2, Texture = TX.ringBroken, Count = 1, Delay = 0.12, Life = T - 0.12,
		Size = { { 0, 4.1 / RING.broken }, { 1, 2.4 / RING.broken } }, Transparency = { { 0, 0.5 }, { 1, 0.25 } }, Rotation = { 0, 360 }, RotSpeed = -90,
		Color = C.ink, LE = 0, Brightness = 1 })
	local eyeVol = Kit.carrier(m, "EyeVol", CFrame.new(0, EYE, 0), Vector3.new(7.4, 0.7, 7.4))
	E(eyeVol, { Name = "EyeGlints", Role = "accent", Tier = 2, Texture = TX.flare4, Rate = 12, Delay = 0.16, Duration = T - 0.22, Life = { 0.3, 0.55 },
		Size = { { 0, 0 }, { 0.2, 0.3 }, { 0.5, 0.1 }, { 0.75, 0.26 }, { 1, 0 } }, Speed = { 0.2, 0.9 }, Direction = "Top", Shape = "Disc",
		ShapePartial = 0.75, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	-- (Phase B) cold breath off the tallest crystal, behind the target: the tall mark of a landed root for the caster
	-- 45 to 90 studs away (the hold was 30 % of ICESHOT-1's box height against its 62 %)
	local plume = Kit.attachment(m.PrimaryPart, "Plume", CFrame.new(0, 4.2 * k, -ro))
	-- (Phase C: hot -> pale at Brightness 3 was a white cloud on the light floor and grey smoke on the dark one at
	-- +0.5 s.  The plume is in the effect's hue now: a cold blue-grey that still reads as mist on both.)
	E(plume, { Name = "BackPlume", Role = "secondary", Tier = 1, Texture = TX.puff, Count = 7, Delay = 0.11, Life = { 0.6, 1.1 },
		Size = { { 0, 0.9 }, { 1, 2.9 } }, Speed = { 16, 30 }, Drag = 3.2, Direction = "Top", Spread = 9, Rotation = { -180, 180 },
		Transparency = { { 0, 0.3 }, { 0.5, 0.58 }, { 1, 1 } }, Color = { { 0, "#5f8ff5" }, { 1, "#3d6fe8" } }, LE = 0.4, Brightness = 1.6 })
	E(plume, { Name = "BackPlumeDark", Role = "dark support", Tier = 2, Texture = TX.puff, Count = 3, Delay = 0.11, Life = { 0.55, 1.0 },
		Size = { { 0, 0.8 }, { 1, 2.5 } }, Speed = { 10, 20 }, Drag = 3.2, Direction = "Top", Spread = 9, Rotation = { -180, 180 },
		Transparency = { { 0, 0.5 }, { 0.5, 0.7 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1.5, ZOffset = -0.5 })
	E(plume, { Name = "PlumeGlints", Role = "accent", Tier = 2, Texture = TX.dot, Count = 18, Delay = 0.11, Life = { 0.7, 1.5 },
		Size = { { 0, 0.3 }, { 0.3, 0.1 }, { 0.5, 0.26 }, { 0.75, 0.08 }, { 1, 0 } }, Speed = { 12, 36 }, Drag = 3, Direction = "Top", Spread = 16,
		Color = C.pale, LE = 1, Brightness = 15 })
	-- (Phase C) the chunks of frozen ground (BUILD 14 threw them from the hit point in every direction and two crossed
	-- the rooted player's first-person view).  Three birth points 2.7 studs out from the target's axis: left, right
	-- and behind (as the shot flew); each throws outward and up only, the side ones turned 25 degrees to the back.
	-- Nothing is born in front of the target and nothing flies inward, so a chunk can only get smaller on the rooted
	-- player's screen.  Same sprite, colour and count (9) as before; the back ones are slower so they land inside
	-- the ring and do not reach a third-person camera behind the target.
	for _, cs in ipairs({ { "ChunksL", Vector3.new(-2.7, 2.6, -0.3), Vector3.new(-0.91, 0.45, -0.42), 14, 26 },
		{ "ChunksR", Vector3.new(2.7, 2.6, -0.3), Vector3.new(0.91, 0.45, -0.42), 14, 26 },
		{ "ChunksB", Vector3.new(0, 2.6, -2.9), Vector3.new(0, 0.6, -1), 10, 18 } }) do
		local ca = Kit.attachment(m.PrimaryPart, cs[1] .. "At", CFrame.lookAt(cs[2], cs[2] + cs[3]))
		E(ca, { Name = cs[1], Role = "dark support", Tier = 2, Texture = TX.chunk, Flipbook = "2x2", FlipMode = "Random", Count = 3,
			Life = { 0.5, 0.85 }, Size = { { 0, 0.6 }, { 0.7, 0.48 }, { 1, 0 } }, Speed = { cs[4], cs[5] }, Direction = "Front", Spread = 36, Drag = 2.2,
			Accel = Vector3.new(0, -52, 0), Rotation = { -180, 180 }, RotSpeed = { -300, 300 }, Color = C.shade, LE = 0.15, Brightness = 2.2, ZOffset = 0.6 })
	end
	-- stake dressing: frost thrown up at the crown's feet as it erupts, glints running up the crystal while it holds
	local feet = annulus(m, "FeetVol", ro, 0.3)
	E(feet, { Name = "EruptFrost", Role = "secondary", Tier = 1, Texture = TX.smokeA, Flipbook = "4x4", Count = 16, Delay = 0.07,
		Life = { 0.35, 0.55 }, Size = { { 0, 0.7 }, { 1, 2.1 } }, Speed = { 5, 12 }, Drag = 5, Direction = "Top", Spread = 25, Shape = "Disc",
		ShapePartial = 0.85, Rotation = { -180, 180 }, Transparency = { { 0, 0.5 }, { 0.5, 0.7 }, { 1, 1 } }, Color = C.pale, LE = 0.4, Brightness = 2.5 })
	E(feet, { Name = "EruptChips", Role = "secondary", Tier = 2, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 22, Delay = 0.07,
		Life = { 0.4, 0.7 }, Size = { { 0, 0.42 }, { 1, 0.12 } }, Speed = { 10, 22 }, Drag = 3, Direction = "Top", Spread = 35, Shape = "Disc",
		ShapePartial = 0.85, Accel = Vector3.new(0, -44, 0), Rotation = { -180, 180 }, RotSpeed = { -400, 400 }, Color = C.pale, LE = 0.6, Brightness = 4 })
	E(feet, { Name = "ClimbGlints", Role = "accent", Tier = 2, Texture = TX.streakDot, Rate = 16, Delay = 0.2, Duration = T - 0.3, Life = { 0.3, 0.5 },
		Size = { { 0, 0.1 }, { 0.3, 0.36 }, { 1, 0.05 } }, Speed = { 5, 9 }, Direction = "Top", Shape = "Disc", ShapePartial = 0.85,
		Orientation = "VelocityParallel", Color = C.pale, LE = 1, Brightness = 10 })
	-- 5. the last third: fracture light crackles on the crown, the cracked twins take over (stake())
	local crownVol = Kit.carrier(m, "CrownVol", CFrame.new(0, 2.4 * k, -1.2), Vector3.new(ro * 2, 3.6 * k, ro * 2 - 2))
	-- the hold is alive: star glints flicker on the crown and cold dust rises through it for the whole root
	E(crownVol, { Name = "HoldGlints", Role = "accent", Tier = 1, Texture = TX.flare4, Rate = 18, Delay = 0.16, Duration = T - 0.2, Life = { 0.35, 0.75 },
		Size = { { 0, 0 }, { 0.15, 0.46 }, { 0.4, 0.16 }, { 0.6, 0.4 }, { 0.8, 0.12 }, { 1, 0 } }, Shape = "Sphere", ShapeStyle = "Surface",
		Speed = { 0.2, 1.2 }, Spread = 180, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	E(crownVol, { Name = "HoldDust", Role = "secondary", Tier = 2, Texture = TX.dot, Rate = 30, Delay = 0.12, Duration = T - 0.15, Life = { 0.7, 1.3 },
		Size = { { 0, 0.14 }, { 0.3, 0.06 }, { 0.5, 0.13 }, { 0.75, 0.05 }, { 1, 0 } }, Shape = "Sphere", Speed = { 0.6, 2 }, Direction = "Top",
		Spread = 40, Color = C.pale, LE = 1, Brightness = 15 })
	E(crownVol, { Name = "CrackArcs", Role = "accent", Tier = 1, Texture = TX.arcs, Flipbook = "8x8", FlipMode = "Random", Rate = 46,
		Delay = Demo.CRACK_AT - 0.02, Duration = T - Demo.CRACK_AT, Life = { 0.06, 0.12 }, Size = { { 0, 1.1, 0.4 }, { 1, 1.1, 0.4 } }, Shape = "Sphere", ShapeStyle = "Surface",
		Speed = 0, Rotation = { -180, 180 }, Color = C.hot, LE = 1, Brightness = 14 })
	E(g2, { Name = "CrackTick", Role = "accent", Tier = 1, Texture = TX.star4, Count = 1, Delay = Demo.CRACK_AT, Life = 0.09, Speed = 0,
		Orientation = "FacingCamera", Size = { { 0, 0.5 }, { 0.4, 2.6 }, { 1, 0.4 } }, Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 12, ZOffset = 2 })
	-- 6. the break, exactly at ROOT_TIME: a snap flash, a ring leaving the rim, chips and glitter falling
	local centre = Kit.attachment(m.PrimaryPart, "Centre", CFrame.new(0, 2.6, 0))
	E(centre, { Name = "BreakStar", Role = "primary", Tier = 1, Texture = TX.snowStar, Flipbook = "2x2", FlipMode = "Random", Count = 1, Delay = T,
		Life = 0.06, Size = { { 0, 3.2 }, { 1, 4.6 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 10, ZOffset = 2 })
	F(g2, { Name = "BreakRing", Role = "primary", Tier = 1, Texture = TX.ringSoft, Count = 1, Delay = T, Life = 0.2,
		Size = { { 0, R / RING.soft }, { 1, (R + 2.6) / RING.soft } }, Transparency = { { 0, 0.1 }, { 1, 1 } }, Rotation = { 0, 360 },
		Color = C.pale, LE = 1, Brightness = 4 })
	E(feet, { Name = "BreakChips", Role = "secondary", Tier = 1, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 30, Delay = T,
		Life = { 0.5, 0.9 }, Size = { { 0, 0.5 }, { 1, 0.14 } }, Speed = { 8, 20 }, Drag = 2.5, Direction = "Top", Spread = 50, Shape = "Disc",
		ShapePartial = 0.3, Accel = Vector3.new(0, -44, 0), Rotation = { -180, 180 }, RotSpeed = { -420, 420 }, Color = C.pale, LE = 0.6, Brightness = 4 })
	E(crownVol, { Name = "BreakGlitter", Role = "accent", Tier = 2, Texture = TX.dot, Count = 46, Delay = T, Life = { 0.7, 1.5 },
		Size = { { 0, 0.18 }, { 0.3, 0.07 }, { 0.5, 0.16 }, { 0.75, 0.06 }, { 1, 0 } }, Speed = { 1, 6 }, Spread = 180, Drag = 2, Shape = "Sphere",
		Accel = Vector3.new(0, -9, 0), Color = C.pale, LE = 1, Brightness = 15 })
	E(feet, { Name = "BreakMist", Role = "secondary", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 8, Delay = T, Life = { 0.5, 0.8 },
		Size = { { 0, 0.9 }, { 1, 2.4 } }, Speed = { 1, 4 }, Direction = "Top", Shape = "Disc", ShapePartial = 0.4, Rotation = { -180, 180 },
		Transparency = { { 0, 0.6 }, { 1, 1 } }, Color = C.pale, LE = 0.4, Brightness = 2.5 })
	local la = Kit.attachment(m.PrimaryPart, "LightAt", CFrame.new(0, 1.6, 0))
	Kit.light(la, { Name = "RootLight", Tier = 2, Color = C.deep, Range = R * 1.5, Peak = 1.7, In = 0.03, Hold = T - 0.1, Out = 0.35 })
	return m
end

-- SURFACE: wall or floor, -Z = surface normal.  The crack star lies on the surface; everything else leaves along the normal.
local function buildSurface(name: string): Model
	local m = Kit.root(name)
	local a = Kit.attachment(m.PrimaryPart, "Hit", CFrame.new(0, 0, -0.15))
	local onSurface = CFrame.Angles(-math.pi / 2, 0, 0) -- disc normal (+Y) -> -Z (out of the surface)
	local crack = Kit.mesh(m, "disc_planar", { Name = "Crack", Role = "primary", Tier = 1, Scale = 3.4, CFrame = CFrame.new(0, 0, -0.04) * onSurface,
		Duration = 1.7, FadeOut = 0.7, Scale0 = 0.4, Scale1 = 1, Ease = "outCubic" })
	Kit.decal(crack, { Name = "Glow", Texture = Demo.TEX.crack, Mask = Demo.TEX.crackMask, Color = "#ffffff", Emissive = 3, ZIndex = 2 })
	local flatS = { Speed = 0.02, Direction = "Front", Orientation = "VelocityPerpendicular" }
	local function F(s)
		for k2, v in pairs(flatS) do if s[k2] == nil then s[k2] = v end end
		return E(a, s)
	end
	F({ Name = "SurfaceRing", Role = "primary", Tier = 1, Texture = TX.ringCrisp, Count = 1, Life = 0.22,
		Size = { { 0, 0.6 }, { 0.5, 3.8 }, { 1, 4.6 } }, Transparency = { { 0, 0 }, { 0.5, 0.15 }, { 1, 1 } }, Rotation = { 0, 360 },
		Color = C.mid, LE = 1, Brightness = 8 })
	F({ Name = "SurfaceFringe", Role = "secondary", Tier = 1, Texture = TX.fringe, Count = 1, Life = 0.5,
		Size = { { 0, 1 }, { 0.2, 4.2 }, { 1, 4.6 } }, Transparency = { { 0, 0.1 }, { 0.3, 0.4 }, { 1, 1 } }, Rotation = { 0, 360 },
		Color = C.deep, LE = 1, Brightness = 6 })
	F({ Name = "SurfaceDark", Role = "dark support", Tier = 1, Texture = TX.spec, Count = 1, Life = 1.4,
		Size = { { 0, 1.5 }, { 0.06, 4.4 }, { 1, 4.4 } }, Transparency = { { 0, 0.4 }, { 0.6, 0.5 }, { 1, 1 } }, Color = C.ink, LE = 0 })
	E(a, { Name = "SurfaceFlash", Role = "primary", Tier = 1, Texture = TX.snowStar, Flipbook = "2x2", FlipMode = "Random", Count = 1, Life = 0.055,
		Size = { { 0, 3.2 }, { 1, 4.4 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 12, ZOffset = 1.5 })
	E(a, { Name = "SurfaceCore", Role = "primary", Tier = 1, Texture = TX.burstCore, Count = 1, Life = 0.1,
		Size = { { 0, 2.6 }, { 1, 1.2 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 15, ZOffset = 1.6 })
	E(a, { Name = "Debris", Role = "secondary", Tier = 1, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 18,
		Life = { 0.45, 0.8 }, Size = { { 0, 0.45 }, { 1, 0.14 } }, Speed = { 14, 30 }, Spread = 50, Direction = "Front", Drag = 3,
		Accel = Vector3.new(0, -45, 0), Rotation = { -180, 180 }, RotSpeed = { -400, 400 }, Color = C.pale, LE = 0.6, Brightness = 4 })
	E(a, { Name = "SurfaceStreaks", Role = "accent", Tier = 2, Texture = TX.glint, Count = 12, Life = { 0.2, 0.5 },
		Size = { { 0, 0.5 }, { 1, 0.12 } }, Speed = { 20, 55 }, Spread = 65, Direction = "Front", Drag = 5.5, Orientation = "VelocityParallel",
		Color = C.pale, LE = 1, Brightness = 20 })
	E(a, { Name = "SurfaceMist", Role = "secondary", Tier = 2, Texture = TX.smokeB, Flipbook = "4x4", Count = 4, Life = { 0.45, 0.7 },
		Size = { { 0, 0.8 }, { 1, 2.2 } }, Transparency = { { 0, 0.55 }, { 1, 1 } }, Speed = { 3, 8 }, Spread = 55, Direction = "Front", Drag = 4,
		Rotation = { -180, 180 }, Color = C.pale, LE = 0, Brightness = 1 })
	local vol = Kit.carrier(m, "GlintVol", CFrame.new(0, 0, -0.4), Vector3.new(4.5, 4.5, 0.3))
	E(vol, { Name = "SurfaceGlints", Role = "accent", Tier = 2, Texture = TX.flare4, Rate = 9, Delay = 0.2, Duration = 0.8, Life = { 0.25, 0.4 },
		Size = { { 0, 0 }, { 0.3, 0.4 }, { 0.6, 0.15 }, { 0.8, 0.3 }, { 1, 0 } }, Shape = "Box", Rotation = { 0, 45 }, Color = C.pale, LE = 1, Brightness = 15 })
	Kit.light(a, { Name = "SurfaceLight", Tier = 2, Color = C.mid, Range = 7, Peak = 2.0, In = 0.02, Out = 0.3 })
	return m
end

-- STUB: the lance broken into the surface, -Z = shot direction, root at the hit point: three crystal shards fanned
-- back out of the hit (toward the shooter), held 0.42 s, then they drop and shrink away.
local function buildStub(name: string, k: number): Model
	local m = Kit.root(name)
	local r = Random.new(5)
	for i = 1, 3 do
		local a = (i - 1) * 2 * math.pi / 3 + rnd(r, -0.3, 0.3)
		local radial = Vector3.new(math.cos(a), math.sin(a), 0)
		local tilt = math.rad(rnd(r, 26, 40))
		local axis = (Vector3.zAxis * math.cos(tilt) + radial * math.sin(tilt)).Unit -- +Z = back toward the shooter
		local x = radial:Cross(axis).Unit
		local len = rnd(r, 1.7, 2.4) * k
		local cf = CFrame.fromMatrix(-axis * 0.2, x, axis)
		local sc = Vector3.new(1.7 * k, len / 2, 1.7 * k)
		crystal(m, i == 2 and "crystal_spike" or "crystal_shard", { Name = "Shard" .. i, Role = "secondary", Tier = 1, Scale = sc, CFrame = cf,
			Duration = 0.42, Scale0 = Vector3.new(0.4, 0.1, 0.4), Scale1 = Vector3.one, Ease = "glStake", Glow = 3 })
		crystal(m, "crystal_shard", { Name = "ShardFall" .. i, Role = "secondary", Tier = 1, Scale = sc, CFrame = cf, Delay = 0.42, Duration = 0.6,
			Scale0 = 1, Scale1 = 0.08, Ease = "glFall", Drift = Vector3.new(rnd(r, -1.5, 1.5), 3, rnd(r, -1.5, 1.5)), Gravity = 45,
			Spin = Vector3.new(rnd(r, -300, 300), 0, rnd(r, -300, 300)), Cracked = true })
	end
	return m
end

-- FIZZLE: the miss at max range, -Z = travel.  No flash, ring or light: it dims and lets go.
local function buildFizzle(name: string): Model
	local m = Kit.root(name)
	local vol = Kit.carrier(m, "Vol", CFrame.new(0, 0, 3), Vector3.new(1.6, 1.6, 6))
	E(vol, { Name = "FizzleGlitter", Role = "primary", Tier = 1, Texture = TX.dot, Count = 26, Life = { 0.6, 1.2 },
		Size = { { 0, 0.16 }, { 0.3, 0.07 }, { 0.5, 0.14 }, { 0.75, 0.05 }, { 1, 0 } }, Speed = { 0.5, 3 }, Spread = 180, Drag = 1.5,
		Accel = Vector3.new(0, -8, 0), Shape = "Box", Color = C.pale, LE = 1, Brightness = 12 })
	E(vol, { Name = "FizzleChips", Role = "secondary", Tier = 1, Texture = TX.shards, Flipbook = "4x4", FlipMode = "Random", Count = 8,
		Life = { 0.5, 0.8 }, Size = { { 0, 0.3 }, { 1, 0.1 } }, Speed = { 2, 6 }, Spread = 180, Drag = 2, Accel = Vector3.new(0, -22, 0),
		Shape = "Box", Rotation = { -180, 180 }, RotSpeed = { -300, 300 }, Color = C.pale, LE = 0.6, Brightness = 3 })
	E(vol, { Name = "FizzleMist", Role = "secondary", Tier = 2, Texture = TX.smokeA, Flipbook = "4x4", Count = 4, Life = { 0.5, 0.8 },
		Size = { { 0, 0.7 }, { 1, 1.8 } }, Transparency = { { 0, 0.6 }, { 1, 1 } }, Speed = { 0.5, 2 }, Spread = 180, Drag = 2, Shape = "Box",
		Rotation = { -180, 180 }, Color = C.pale, LE = 0, Brightness = 1 })
	return m
end

local cache = {}

local function effectsFolder(): Instance
	local f = VFXSkill:FindFirstChild("Effects")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Effects"
		f.Parent = VFXSkill
	end
	return f
end

-- creates the templates under ReplicatedStorage.VFXSkill.Effects.DEMO-PROJECTILE (Edit mode: Kit.surface needs it).
-- Needs only VFXKit, VFXAssets and the mesh kit (26 meshes); no stage.
function Demo.build(force: boolean?)
	local folder = effectsFolder()
	local mine = folder:FindFirstChild(Demo.KEY)
	local current = mine and mine:FindFirstChild("BODY") and (mine:GetAttribute("Rev") == Demo.REV or RunService:IsRunning())
	if current and not force then
		return mine
	end
	if mine then mine:Destroy() end
	cache = {}
	mine = Instance.new("Folder")
	mine.Name = Demo.KEY
	mine:SetAttribute("Rev", Demo.REV)
	buildTell("TELL").Parent = mine
	buildLaunch("LAUNCH").Parent = mine
	buildBody("BODY", 1).Parent = mine
	buildBody("BODY-CHARGED", 1.25).Parent = mine
	buildWake("WAKE").Parent = mine
	buildDip("DIP").Parent = mine
	buildBurst("BURST", 1).Parent = mine
	buildBurst("BURST-CHARGED", 1.35).Parent = mine
	buildRoot("ROOT", 1, false).Parent = mine
	buildRoot("ROOT-CHARGED", 1.3, true).Parent = mine
	buildSurface("SURFACE").Parent = mine
	buildStub("STUB", 1).Parent = mine
	buildStub("STUB-CHARGED", 1.25).Parent = mine
	buildFizzle("FIZZLE").Parent = mine
	mine.Parent = folder
	return mine
end

----------------------------------------------------------------------------------------------------
-- fire: any two points
----------------------------------------------------------------------------------------------------

-- shots = in flight; all = every shot since the last reset (its endings may still be playing)
local live = { shots = {}, all = {}, handles = {}, conns = {}, scratch = {}, threads = {} }

-- (LIFECYCLE 2) a scratch instance that is removed before the next reset leaves the list
local function unscratch(inst: Instance)
	local i = table.find(live.scratch, inst)
	if i then table.remove(live.scratch, i) end
end

local function sizeMesh(part: BasePart, scale: Vector3)
	local unit = part:GetAttribute("UnitSize")
	local up = part:GetAttribute("UnitPivot")
	part.Size = Vector3.new(math.max(unit.X * scale.X, 0.001), math.max(unit.Y * scale.Y, 0.001), math.max(unit.Z * scale.Z, 0.001))
	part.PivotOffset = CFrame.new(up.Position * scale) * up.Rotation
end

local function characterOf(inst: Instance?): Model?
	local m = inst and inst:FindFirstAncestorOfClass("Model")
	while m do
		if m:FindFirstChildOfClass("Humanoid") then return m end
		m = m:FindFirstAncestorOfClass("Model")
	end
	return nil
end

-- the frozen status on the rooted character: a pale ice tint for exactly the root time (returns the Highlight: a
-- hard cancel of the shot removes it at once)
local function freezeTint(model: Model, ts: number): Highlight
	local hl = Instance.new("Highlight")
	hl.Name = "D5_Freeze"
	hl.FillColor = Color3.fromRGB(176, 209, 255)
	hl.OutlineColor = Color3.fromRGB(220, 235, 255)
	hl.FillTransparency, hl.OutlineTransparency = 1, 1
	hl.DepthMode = Enum.HighlightDepthMode.Occluded
	hl.Adornee = model
	hl.Parent = model
	table.insert(live.scratch, hl)
	TweenService:Create(hl, TweenInfo.new(0.05 / ts), { FillTransparency = 0.5, OutlineTransparency = 0.15 }):Play()
	task.delay(Demo.ROOT_TIME / ts, function()
		if not hl.Parent then return end
		local tw = TweenService:Create(hl, TweenInfo.new(0.25 / ts), { FillTransparency = 1, OutlineTransparency = 1 })
		tw:Play()
		tw.Completed:Once(function()
			unscratch(hl)
			hl:Destroy()
		end)
	end)
	return hl
end

--[[ Demo.fire(from, to, opts) -> shot      client.  from / to = Vector3 (any two points; `to` sets the direction,
	opts.range the length, default RANGE)
		opts.charge    0 | 1         1 = charged shot (frozen wake in flight, larger impact)
		opts.speed     review speed (1 = real time, 0.25 = slow motion: travel, cues, particles, trails all slowed)
		opts.quality   1..3
		opts.ignore    instances the shot passes through (the caster)
		opts.hand      BasePart: the tell is welded there (else it plays at `from`); opts.tell = false skips the tell
		opts.feel      false = no camera feel (hit-stop, shake, FOV punch, flash); it is also off in slow motion
		opts.only      review: name of the one trail that is left on ("WakeBody" | "WakeCore" | "WakeWisp" | "WakeDark"), every
		               other body layer is removed (for filming a strip layer alone)
		opts.onHit(pos, normal, hitInstance | nil, kind)   kind = "character" | "surface" | "miss"
	shot:Cancel()      soft: the lance fizzles where it is, trails fade
	shot:Cancel(true)  hard: everything of this shot is removed at once (also the frozen tint on the character it rooted)
	shot.ended         (LIFECYCLE 2) true once the shot flies no more and everything it spawned is back in the pool;
	                   shot.onEnded(shot), if set, is called once at that moment (on a hard cancel: inside the call) ]]
function Demo.fire(from: Vector3, to: Vector3, opts)
	opts = opts or {}
	local ts = math.clamp(opts.speed or 1, 0.01, 1)
	local q = opts.quality
	local charged = (opts.charge or 0) >= 0.5
	local T = Demo.build()
	local dir = (to - from).Unit
	local range = opts.range or Demo.RANGE
	local feel = ts >= 1 and opts.feel ~= false and RunService:IsClient()
	local shot = { cancelled = false, ended = false, handles = {}, conns = {}, threads = {}, charged = charged }
	table.insert(live.shots, shot)
	table.insert(live.all, shot)
	local count = charged and 1.4 or 1

	-- (LIFECYCLE 2) the end of the shot: `flying` from the cast until it has hit, missed or was cancelled, `pending` =
	-- what it spawned and is not back in the pool yet (one-shots, the body)
	local pending, flying = 0, true
	local function settle()
		if shot.ended or flying or pending > 0 then return end
		shot.ended = true
		if shot.onEnded then shot.onEnded(shot) end
	end
	local function back()
		pending -= 1
		settle()
	end

	local function spawn(name: string, cf: CFrame, extra)
		local o = { quality = q, speed = ts, scale = count, onDone = back }
		if extra then for k2, v in pairs(extra) do o[k2] = v end end
		pending += 1
		local h = Kit.spawn(T[name], cf, o)
		table.insert(shot.handles, h)
		return h
	end
	local function forget()
		local i = table.find(live.shots, shot)
		if i then table.remove(live.shots, i) end
	end

	-- 1. tell at the hand
	local tellTime = 0
	if opts.tell ~= false then
		tellTime = Demo.TELL
		if opts.hand then
			spawn("TELL", opts.hand.CFrame * CFrame.new(0, -0.75, 0), { weldTo = opts.hand })
		else
			spawn("TELL", CFrame.lookAt(from, from + dir))
		end
	end

	local function release()
		if shot.cancelled then return end
		if not opts.only then spawn("LAUNCH", CFrame.lookAt(from, from + dir)) end
		-- 2. body: a fresh clone per shot (its trails keep their own history)
		local body = (charged and T["BODY-CHARGED"] or T.BODY):Clone()
		local trails = {}
		for _, d in ipairs(body:GetDescendants()) do
			if opts.only and (d:IsA("ParticleEmitter") or d:IsA("PointLight") or (d:IsA("Trail") and d.Name ~= opts.only)) then
				d:Destroy()
			elseif d:IsA("Trail") then
				d.Lifetime = d.Lifetime / ts -- slow-motion review: a trail is not slowed by the kit
				table.insert(trails, d)
			end
		end
		body:PivotTo(CFrame.lookAt(from, from + dir))
		body.Parent = Kit.container()
		shot.body = body
		local lance = body:FindFirstChild("Lance")
		local L, W = lance:GetAttribute("LanceLen"), lance:GetAttribute("LanceW")
		pending += 1
		local loop = Kit.loop(body, { quality = q, speed = ts, onDone = function()
			body:Destroy()
			back()
		end })
		shot.loop = loop
		for _, t in ipairs(trails) do t.Enabled = false end -- each trail starts once its attachments have left the release point
		local roll = 0
		local len = 0
		local lastWake = -math.huge
		local dipped = false
		local showLance = not opts.only
		-- the spearhead fins (Phase C): they turn with the shaft's roll and grow out of the tip over the first 3 studs
		local fins = {}
		for _, d in ipairs(body:GetChildren()) do
			local fcf = d:GetAttribute("FinCF")
			if fcf then
				d.Transparency = 1
				if opts.only then d:Destroy() else table.insert(fins, { part = d, cf = fcf, scale = d:GetAttribute("FinScale") }) end
			end
		end
		local floorCue = body:FindFirstChild("FloorCue")
		local function poseLance(pivot: CFrame, l: number, wk: number, grow: number?)
			sizeMesh(lance, Vector3.new(W * wk, math.max(l, 0.02) / 2, W * wk))
			lance:PivotTo(pivot * CFrame.new(0, 0, l) * CFrame.Angles(-math.pi / 2, 0, 0) * CFrame.Angles(0, roll, 0))
			local g = math.max((grow or 1) * wk, 0.02)
			local spin = pivot * CFrame.Angles(0, 0, -roll)
			for _, f in ipairs(fins) do
				sizeMesh(f.part, f.scale * g)
				f.part:PivotTo(spin * (f.cf.Rotation + f.cf.Position * g))
			end
		end
		local function showCrystal(on: boolean)
			lance.Transparency = on and 0 or 1
			for _, f in ipairs(fins) do f.part.Transparency = on and 0 or 1 end
		end
		lance.Transparency = 1

		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local ignore = { Kit.container() }
		for _, i in ipairs(opts.ignore or {}) do table.insert(ignore, i) end
		params.FilterDescendantsInstances = ignore

		-- the crystal shrinks to nothing where it stopped (miss, soft cancel); a surfaced mesh is not faded
		local function shrink()
			local t0 = os.clock()
			local pivot = body:GetPivot()
			local l0 = len
			local cn
			cn = RunService.Heartbeat:Connect(function(dt)
				local u = math.clamp((os.clock() - t0) * ts / 0.3, 0, 1)
				roll += 12 * dt * ts * (1 - u)
				local e = 1 - (1 - u) ^ 2
				if lance.Parent then
					poseLance(pivot, l0 * (1 - 0.85 * e), 1 - 0.97 * e)
					if u >= 1 then showCrystal(false) end
				end
				if u >= 1 then cn:Disconnect() end
			end)
			table.insert(shot.conns, cn)
		end
		shot.shrink = shrink

		shot.motion = Kit.projectile({
			carrier = body, from = from, to = from + dir * range, speed = Demo.SPEED * ts, params = params,
			onStep = function(pos: Vector3, look: Vector3, dt: number)
				local travelled = (pos - from).Magnitude
				len = math.min(L, travelled)
				roll += 12 * dt * ts -- about two turns a second around the travel axis: the barbs make it visible
				poseLance(body:GetPivot(), len, 1, math.clamp(travelled / 3, 0.05, 1))
				if showLance and len > 0.05 and lance.Transparency > 0 then showCrystal(true) end
				-- the floor cue rides the ground straight under the tip (parked far below when there is no floor within
				-- 12 studs, or the thing under the shot is not a floor)
				if floorCue then
					local down = workspace:Raycast(pos, Vector3.new(0, -12, 0), params)
					if down and down.Normal.Y > 0.7 then
						floorCue.CFrame = CFrame.new(down.Position + Vector3.new(0, 0.08, 0))
					else
						floorCue.CFrame = CFrame.new(pos.X, pos.Y - 600, pos.Z)
					end
				end
				for _, t in ipairs(trails) do
					if not t.Enabled and travelled >= (t:GetAttribute("TrailZ") or 0) + 0.2 and not loop.stopped then t.Enabled = true end
				end
				-- the dip: what will be hit within the next 0.035 s gets one dark frame before the flash
				if not dipped and not opts.only then
					local ahead = workspace:Raycast(pos, look * (Demo.SPEED * 0.035), params)
					if ahead then
						dipped = true
						spawn("DIP", CFrame.lookAt(ahead.Position + ahead.Normal * 0.3, ahead.Position + ahead.Normal * 1.3), { scale = 1 })
						if feel and characterOf(ahead.Instance) then
							Kit.flash({ Brightness = -0.08, Contrast = 0.08, In = 0.01, Out = 0.04 })
						end
					end
				end
				-- charged: the frozen wake, left behind the lance's tail every WAKE_STEP studs
				if charged and not opts.only then
					local tail = travelled - len
					if tail >= 1.5 and tail - lastWake >= Demo.WAKE_STEP then
						lastWake = tail
						spawn("WAKE", CFrame.lookAt(pos - look * len, pos) * CFrame.Angles(0, 0, math.random() * 2 * math.pi), { scale = 1 })
					end
				end
			end,
			onHit = function(pos: Vector3, normal: Vector3, hit: Instance?)
				if shot.cancelled then return end
				forget()
				loop:Stop() -- contact frame: body layers stop, trails fade from where they are
				local model = characterOf(hit)
				local kind
				if model then
					kind = "character"
					showCrystal(false)
					-- (Phase C) the dark blade of the wake ends at the target's face: left to fade over its 0.5 s it is a
					-- navy wedge across the lower middle of the rooted player's first-person view.  Cut to 0.2 s it is
					-- drawn into the hit and gone by +0.12 s; from the side the flash covers the cut.
					for _, t in ipairs(trails) do
						if t.Name == "WakeDark" then t.Lifetime = math.min(t.Lifetime, 0.2 / ts) end
					end
					local burst = spawn(charged and "BURST-CHARGED" or "BURST", CFrame.lookAt(pos + normal * 0.25, pos + normal * 1.25))
					-- the root sits on the ground under the character, turned to the shot
					local hrp = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
					local centre = hrp and hrp.Position or pos
					local gp = RaycastParams.new()
					gp.FilterType = Enum.RaycastFilterType.Exclude
					local gi = { model, Kit.container() }
					for _, i in ipairs(opts.ignore or {}) do table.insert(gi, i) end
					gp.FilterDescendantsInstances = gi
					local down = workspace:Raycast(centre, Vector3.new(0, -30, 0), gp)
					local groundAt = down and down.Position or (centre - Vector3.new(0, 3, 0))
					local flat = Vector3.new(dir.X, 0, dir.Z)
					if flat.Magnitude < 1e-3 then flat = Vector3.new(0, 0, -1) end
					local root = spawn(charged and "ROOT-CHARGED" or "ROOT", CFrame.lookAt(groundAt, groundAt + flat.Unit), { scale = 1 })
					shot.freeze = freezeTint(model, ts)
					if feel then
						-- sized for a 6 s cooldown rooting hit: a short stop on the flash, a firm shake, a small punch in
						Kit.hitStop(nil, 0.06, { burst.instance, root.instance }, 0.05)
						Kit.flash({ Brightness = 0.1, Contrast = 0.06, Tint = "#e2efff", In = 0.015, Out = 0.14 })
						Kit.shake(charged and 0.42 or 0.32, 0.28)
						Kit.fovPunch(charged and -4 or -3, 0.03, 0.26)
					end
				elseif hit then
					kind = "surface"
					showCrystal(false)
					spawn("SURFACE", CFrame.lookAt(pos + normal * 0.05, pos + normal * 1.05))
					spawn(charged and "STUB-CHARGED" or "STUB", CFrame.lookAt(pos, pos + dir), { scale = 1 })
					if feel then
						Kit.shake(0.14, 0.18)
						Kit.fovPunch(-1.2, 0.03, 0.2)
					end
				else
					kind = "miss"
					spawn("FIZZLE", CFrame.lookAt(pos, pos + dir))
					shrink()
				end
				flying = false -- the ending is spawned: the shot ends when the last of it is back in the pool
				settle()
				if opts.onHit then task.spawn(opts.onHit, pos, normal, hit, kind) end
			end,
		})
	end

	if tellTime > 0 then
		table.insert(shot.threads, task.delay(tellTime / ts, release))
	else
		release()
	end

	function shot.Cancel(self, hard: boolean?)
		if self.cancelled then
			if not hard then return end
		end
		local wasLive = not self.cancelled
		self.cancelled = true
		forget()
		for _, th in ipairs(self.threads) do pcall(task.cancel, th) end
		if self.motion then self.motion:Cancel() end
		if hard then
			for _, cn in ipairs(self.conns) do cn:Disconnect() end
			if self.loop then self.loop:Stop(true) end
			if self.body and self.body.Parent then self.body:Destroy() end
			for _, h in ipairs(self.handles) do h:Cancel(true) end
			-- (LIFECYCLE 2) the frozen tint on the rooted character goes with the root
			if self.freeze then
				unscratch(self.freeze)
				self.freeze:Destroy()
				self.freeze = nil
			end
			pending = 0
		elseif wasLive and self.loop and not self.loop.stopped then
			-- soft: the lance fizzles where it is
			self.loop:Stop()
			local pivot = self.body:GetPivot()
			pending += 1
			local h = Kit.spawn(T.FIZZLE, pivot, { quality = q, speed = ts, onDone = back })
			table.insert(self.handles, h)
			self.shrink()
		elseif wasLive and not self.loop then
			-- soft, still in the tell: the gathering frost lets go
			for _, h in ipairs(self.handles) do h:Cancel() end
		end
		flying = false
		settle()
	end
	return shot
end

--[[ Demo.fireAt(fromCFrame, target, opts) -> shot     Phase B entry: no stage, no caster clip.
	fromCFrame  CFrame at the release point (only its position is used when a target is given)
	target      a rig (Model: aimed at its UpperTorso / primary part), a BasePart, a Vector3, or nil (fires along
	            fromCFrame's look vector)
	opts        as Demo.fire (tell defaults to false here: pass tell = true and hand = <BasePart> for the gather) ]]
function Demo.fireAt(fromCF: CFrame, target, opts)
	opts = opts or {}
	if opts.tell == nil then opts.tell = false end
	local from = fromCF.Position
	local to
	if typeof(target) == "Vector3" then
		to = target
	elseif typeof(target) == "Instance" and target:IsA("Model") then
		local aim = target:FindFirstChild("UpperTorso") or target:FindFirstChild("Torso") or target.PrimaryPart
		to = aim and aim.Position or target:GetPivot().Position
	elseif typeof(target) == "Instance" and target:IsA("BasePart") then
		to = target.Position
	else
		to = from + fromCF.LookVector * Demo.RANGE
	end
	return Demo.fire(from, to, opts)
end

----------------------------------------------------------------------------------------------------
-- the stage demo: caster clip + fire on the marks (DemoStage and VFXAnim are loaded only here)
----------------------------------------------------------------------------------------------------

local function stageModule()
	local ok, mod = pcall(function() return require(script.Parent.DemoStage) end)
	return ok and mod or nil
end
local function stage(): Model?
	local S = stageModule()
	return S and S.get() or nil
end

local function clips()
	if cache.clips then return cache.clips end
	local Anim = require(VFXSkill.VFXAnim)
	local c = {}
	-- left-hand cast (the right hand holds the katana): cock back, snap forward on the release, follow through, settle
	c.cast = Anim.clipFromPoses({
		length = 0.85,
		poses = {
			{ t = 0, ease = "Sine", dir = "Out", UpperTorso = { 0, 0, 0 }, LowerTorso = { 0, 0, 0 }, Head = { 0, 0, 0 },
				LeftUpperArm = { 0, 0, 0 }, LeftLowerArm = { 0, 0, 0 }, LeftHand = { 0, 0, 0 } },
			{ t = 0.13, ease = "Cubic", dir = "In", UpperTorso = { 6, 28, 0 }, LowerTorso = { 0, 8, 0 }, Head = { 0, -18, 0 },
				LeftUpperArm = { 35, 30, -25 }, LeftLowerArm = { 75, 0, 0 }, LeftHand = { 20, 0, 0 } },
			{ t = 0.2, ease = "Quint", dir = "Out", UpperTorso = { -8, -24, 0 }, LowerTorso = { 0, -6, 0 }, Head = { 0, 14, 0 },
				LeftUpperArm = { 92, -12, 0 }, LeftLowerArm = { 0, 0, 0 }, LeftHand = { -10, 0, 0 } },
			{ t = 0.27, ease = "Sine", dir = "InOut", UpperTorso = { -10, -28, 0 }, LeftUpperArm = { 96, -14, 0 } },
			{ t = 0.5, ease = "Sine", dir = "InOut", UpperTorso = { -5, -20, 0 }, LowerTorso = { 0, -4, 0 }, Head = { 0, 10, 0 },
				LeftUpperArm = { 86, -10, 0 }, LeftLowerArm = { 8, 0, 0 }, LeftHand = { 0, 0, 0 } },
			{ t = 0.85, UpperTorso = { 0, 0, 0 }, LowerTorso = { 0, 0, 0 }, Head = { 0, 0, 0 },
				LeftUpperArm = { 0, 0, 0 }, LeftLowerArm = { 0, 0, 0 }, LeftHand = { 0, 0, 0 } },
		},
	})
	-- the rooted target: knocked back a little on contact, then held frozen for the root time, then let go
	local hitPose = { ease = "Constant", UpperTorso = { -12, 6, 0 }, Head = { -10, 0, 0 }, LeftUpperArm = { 10, 0, -28 },
		RightUpperArm = { 10, 0, 28 }, LeftLowerArm = { 25, 0, 0 }, RightLowerArm = { 25, 0, 0 } }
	local hold = table.clone(hitPose)
	hold.ease, hold.dir = "Sine", "InOut"
	local p0 = { t = 0, ease = "Quint", dir = "Out", UpperTorso = { 0, 0, 0 }, Head = { 0, 0, 0 }, LeftUpperArm = { 0, 0, 0 },
		RightUpperArm = { 0, 0, 0 }, LeftLowerArm = { 0, 0, 0 }, RightLowerArm = { 0, 0, 0 } }
	local p1 = table.clone(hitPose)
	p1.t = 0.07
	hold.t = Demo.ROOT_TIME
	local p3 = table.clone(p0)
	p3.t, p3.ease, p3.dir = Demo.ROOT_TIME + 0.4, nil, nil
	c.frozen = Anim.clipFromPoses({ length = Demo.ROOT_TIME + 0.4, poses = { p0, p1, hold, p3 } })
	cache.clips = c
	return c
end
Demo.clips = clips

local function homeOf(rig: Model): CFrame
	local home = rig:GetAttribute("D5Home")
	if not home then
		home = rig:GetPivot()
		rig:SetAttribute("D5Home", home)
	end
	return home
end

local function restRig(rig: Model)
	local Anim = require(VFXSkill.VFXAnim)
	for _, j in pairs(Anim.bind(rig)) do
		if not (j:IsA("Motor6D") and j.Name == "Grip") then j.Transform = CFrame.identity end
	end
	rig:PivotTo(homeOf(rig))
end

local wallUsers = {} -- [D5_Wall part] = shots fired at it that have not ended (the entry leaves with the last shot)

local function scratchPart(name: string, cf: CFrame, size: Vector3, props)
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.CanCollide, p.CanTouch = false, false
	p.Size = size
	p.CFrame = cf
	for k, v in pairs(props or {}) do p[k] = v end
	p:SetAttribute("VFXPreviewKeep", true)
	p.Parent = workspace
	table.insert(live.scratch, p)
	return p
end

-- where the stage target stands for the demo shot: LONG studs further down the lane than its stage mark
function Demo.targetCFrame(): CFrame?
	local st = stage()
	local target = st and st:FindFirstChild("Target")
	if not target then return nil end
	return CFrame.new(0, 0, -Demo.LONG) * homeOf(target)
end

--[[ the stage demo.  The target is moved LONG studs back first, so the default shot flies 47.5 studs (0.79 s).
	opts.mode     "character" (default: from the caster's hand mark at the target), "hit" (the same line from 15 studs in
	              front of the target, no caster and no tell: for filming the hit without the flight), "miss" (passes
	              beside the target, fizzles at 90 studs), "wall" (a wall stands in the line 30 studs out), "floor" (aimed
	              at the floor in front of the target), "angle" (another start point, side-on to the target, about 36
	              studs), "headon" (from 60 studs straight at the target's face; the caster is not used)
	opts.charge   0 | 1;  opts.speed (review speed);  opts.quality;  opts.feel;  opts.only (one trail alone)
	opts.cancelAt seconds after the cast: cancel the shot (opts.cancelHard = true for a hard cancel)
	opts.camPos / opts.camLook   fixed review camera for this play (VFXPreview), e.g. the target's eyes ]]
function Demo.play(opts)
	opts = opts or {}
	local ts = math.clamp(opts.speed or 1, 0.01, 1)
	local st = stage()
	assert(st, "DemoProjectile: build the stage first (DemoStage.build)")
	local Anim = require(VFXSkill.VFXAnim)
	local marks = st:FindFirstChild("Marks")
	local caster, target = st:FindFirstChild("Caster"), st:FindFirstChild("Target")
	homeOf(caster)
	homeOf(target)
	target:PivotTo(Demo.targetCFrame())
	if opts.camPos then
		require(VFXSkill.VFXPreview).camera(opts.camPos, opts.camLook or target.Head.Position, opts.fov or 60)
	end
	local mode = opts.mode or "character"
	local wall -- mode "wall": the part the shot is fired at
	local from = marks.ShotFrom.Position
	local aim = target:FindFirstChild("UpperTorso") or target.PrimaryPart
	local to = Vector3.new(aim.Position.X, marks.ShotTo.Position.Y + 0.4, aim.Position.Z)
	local useCaster = true
	if mode == "hit" then
		from = to + (from - to).Unit * 15
		useCaster = false
	elseif mode == "miss" then
		to = to + Vector3.new(9, 0, 0)
	elseif mode == "floor" then
		to = Vector3.new(to.X, 0, to.Z + 7)
	elseif mode == "wall" then
		local d = (to - from).Unit
		local at = from + d * 30
		wall = workspace:FindFirstChild("D5_Wall")
		if not wall then
			wall = scratchPart("D5_Wall", CFrame.lookAt(Vector3.new(at.X, 5, at.Z), Vector3.new(at.X, 5, at.Z) - Vector3.new(d.X, 0, d.Z)),
				Vector3.new(12, 10, 1), { Color = Color3.fromRGB(118, 116, 112), Material = Enum.Material.Concrete, CanQuery = true })
		end
	elseif mode == "angle" then
		from = aim.Position + Vector3.new(28, 3, 22)
		to = aim.Position
		useCaster = false
	elseif mode == "headon" then
		local head = target:FindFirstChild("Head")
		from = head.Position + Vector3.new(14, 0, 60)
		to = head.Position
		useCaster = false
	end
	local c = clips()
	local hand
	if useCaster then
		if live.castH then live.castH:Stop(false) end
		restRig(caster)
		live.castH = Anim.play(caster, c.cast, { speed = ts })
		table.insert(live.handles, live.castH)
		hand = caster:FindFirstChild("LeftHand")
	end
	local shot = Demo.fire(from, to, {
		charge = opts.charge, speed = ts, quality = opts.quality, feel = opts.feel, hand = hand, only = opts.only,
		ignore = { caster }, tell = useCaster or opts.tell == true,
		onHit = function(_, _, hit, kind)
			if kind == "character" and characterOf(hit) == target then
				if live.frozenH then live.frozenH:Stop(false) end
				live.frozenH = Anim.play(target, c.frozen, { speed = ts })
				table.insert(live.handles, live.frozenH)
			end
		end,
	})
	if wall then
		-- (LIFECYCLE 2) the wall is a prop of the shots fired at it: it goes when the last of them has ended (stub and
		-- debris back in the pool) or was hard-cancelled.  Left standing it would stop every later shot down the lane.
		wallUsers[wall] = (wallUsers[wall] or 0) + 1
		shot.onEnded = function()
			local n = (wallUsers[wall] or 1) - 1
			wallUsers[wall] = n > 0 and n or nil
			if n <= 0 then
				unscratch(wall)
				wall:Destroy()
			end
		end
	end
	if opts.cancelAt then
		table.insert(live.threads, task.delay(opts.cancelAt / ts, function() shot:Cancel(opts.cancelHard == true) end))
	end
	return shot
end

function Demo.reset()
	for _, th in ipairs(live.threads) do pcall(task.cancel, th) end
	table.clear(live.threads)
	-- every shot since the last reset: bodies, tells, launches, wakes and endings (they outlive their shot) go at once
	for _, s in ipairs(table.clone(live.all)) do s:Cancel(true) end
	table.clear(live.all)
	table.clear(live.shots)
	for _, h in ipairs(live.handles) do pcall(function() h:Stop(false) end) end
	table.clear(live.handles)
	live.castH, live.frozenH = nil, nil
	for _, p in ipairs(live.scratch) do pcall(function() p:Destroy() end) end
	table.clear(live.scratch)
	table.clear(wallUsers)
	local st = stage()
	if st then
		for _, rig in ipairs({ st:FindFirstChild("Caster"), st:FindFirstChild("Target") }) do
			if rig then restRig(rig) end
		end
	end
	pcall(Kit.resetFeel)
end

-- the shots fired by this module that are still flying (for cleanup checks)
function Demo.liveShots(): number
	return #live.shots
end

-- cost of every template at a quality level (Kit.estimate)
function Demo.estimate(qual: number?)
	local f = Demo.build()
	local out = {}
	for _, t in ipairs(f:GetChildren()) do out[t.Name] = Kit.estimate(t, qual or 3) end
	return out
end

-- capture framings: the flight (the whole 47.5-stud lane) and the hit (the root at the moved target)
Demo.capture = {
	centre = Vector3.new(0, 3.2, -14 - Demo.LONG),
	radius = 9,
	duration = 3.2,
	flight = { centre = Vector3.new(0, 3.8, -26), radius = 26, duration = 1.5 },
	hit = { centre = Vector3.new(0, 3.2, -14 - Demo.LONG), radius = 9, duration = 2.5 },
}

-- a VFXCapture spec for this demo: every pass field is passed to Demo.play (mode, charge, quality, cancelAt, camPos ...)
-- o.frame = "flight" | "hit" picks a framing from Demo.capture; pass.ring = true draws the 7-stud marker ring
function Demo.spec(o)
	o = o or {}
	local st = stage()
	local fr = type(o.frame) == "string" and Demo.capture[o.frame] or Demo.capture
	local spec = {
		key = Demo.KEY,
		centre = o.centre or fr.centre,
		radius = o.radius or fr.radius,
		duration = o.duration or fr.duration,
		isolate = o.isolate or st,
		preload = effectsFolder():FindFirstChild(Demo.KEY),
		play = function(p)
			local po = {}
			for k, v in pairs(o.defaults or {}) do po[k] = v end
			for k, v in pairs(p.pass or {}) do po[k] = v end
			po.speed = p.slow or 1
			Demo.play(po)
		end,
		reset = function(pass)
			Demo.reset()
			st.Target:PivotTo(Demo.targetCFrame())
			if pass and pass.ring then
				-- marker pass: the 7-stud gameplay ring on the ground under the target (48 thin red segments)
				local tgt = Demo.targetCFrame().Position
				local n = 48
				local seg = 2 * math.pi * Demo.ROOT_R / n * 1.02
				for i = 1, n do
					local a = (i - 0.5) * 2 * math.pi / n
					local p = Vector3.new(tgt.X + math.cos(a) * Demo.ROOT_R, 0.14, tgt.Z + math.sin(a) * Demo.ROOT_R)
					scratchPart("D5_Marker", CFrame.lookAt(p, p + Vector3.new(-math.sin(a), 0, math.cos(a))),
						Vector3.new(0.18, 0.06, seg), { Material = Enum.Material.Neon, Color = Color3.fromRGB(255, 40, 40), CanQuery = false })
				end
			end
		end,
	}
	return spec
end

return Demo
