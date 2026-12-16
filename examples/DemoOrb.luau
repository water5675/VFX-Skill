--!nonstrict
--[[
	DemoOrb ("Tidal Core"): a charge objective in an arena.  Part of the roblox-high-end-vfx-creator skill (examples/).
	Key DEMO-ORB.  Documentation: DemoOrb.md.
	Source marker (checked after every push): DEMOORB-B6

	Use: one core per arena floats at a fixed point (the stage's Marks.Float).  Players stand near it and channel; the
	charge rises 0 -> 1; at 1 it releases (the payoff), if the channel breaks first it is cancelled.  On screen for tens
	of seconds, read by everyone from 10 to 120 studs and from every side, with fights next to it.

	The motif is a GLASS GLOBE THAT FILLS: a globe drawn in thin lines of light (latitude rings, a rim, whirling
	crescents) around a tide of saturated blue.  The charge is the water level, told by structure, not by exposure:
		low  (< 1/3)   a little tide in the bottom, the lowest latitude lit, ONE gyro ring, floor seal r 3.5-5, 2 streams
		mid  (< 2/3)   half full with a glowing waterline at the equator, three latitudes lit, TWO rings, seal r 5-7
		full (>= 2/3)  the tide fills the globe, every latitude lit, THREE rings; at 1 an ORANGE release ring locks
		               round the equator, a lens streak flickers and a lash strikes the floor every 2-3 s (the warning)
	The value range is the same at every charge (round 2, d4xa pair board: BUILD 5 washed out to a white disc at full):
	a small white-hot core, inside a saturated blue tide (negative LightEmission with high Brightness: saturated but
	not additive, so it cannot bloom to white), inside a navy halo.  "More" comes from lit lines, rings and motion.

	Every texture is a reference-pack texture of the place (ids in PT; catalogue skill/references/reference-textures.md);
	BUILD 6 has no mesh and no code-made map.  Each layer names the reference layer its numbers started from.

	Interface
		Demo.build(force?)            templates DEMO-ORB, -SUMMON, -SURGE, -LASHHIT, -RELEASE, -CANCEL (Edit mode or client)
		Demo.start(opts) -> handle    client; opts.cf (default Marks.Float), opts.charge (0..1, default 0), opts.quality,
		                              opts.speed (slow-motion review), opts.only (isolation subset), opts.summon = false
		                              (start steady), opts.manual (no frame connection: call h:Step(dt) yourself)
		    h:SetCharge(x)  h:Surge()  h:MoveTo(cf)  h:Stop(hard?)  h:Dismiss({ cancelled = bool })
		Demo.setCharge(x)  Demo.surge()  Demo.dismiss({ cancelled = bool })   on the current orb
		Demo.play(opts)   DemoRunner contract: summons the orb at Marks.Float (charge 0.5), a second call releases it
		Demo.reset()      hard-stops every orb, puts the stage Target back
		Demo.estimate(quality?, charge?)   steady-state cost of the main orb (Kit.estimate cannot see it, see there)
		Demo.capture      spec fields for VFXCapture.film

	LIFECYCLE 2 (2026-12-05, behaviour only, templates and BUILD 6 untouched): h:Stop(true) and Demo.reset() also remove
	the one-shots the orb has already fired (summon, surge, lash hit, release, cancel splash); before, they played out
	(+9 to +20 instances for up to 1.5 s).  A soft stop and a normal release are unchanged.  Demo.estimate added.
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local VFXSkill = ReplicatedStorage:WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Demo = {}
Demo.KEY = "DEMO-ORB"
Demo.TITLE = "Tidal Core (charge objective)"
Demo.ORDER = 4
Demo.BUILD = 6 -- bump when the layer set changes: build() then replaces the saved templates
Demo.MARK = "DEMOORB-B6"
Demo.LIFECYCLE = 2 -- start / stop / failure behaviour (2026-12-05); the look is Demo.BUILD

-- reference-pack textures (the place's own; "from" in DemoOrb.md names the reference layer each recipe started from)
local PT = {
	darkGlow = "rbxassetid://448862775", -- ORB "Dark": large soft glow, LE -1 (the navy partner)
	darkSmoke = "rbxassetid://7216852031", -- ORB "Dark" / R6 cloud: textured soft smoke (negative LE)
	softGlow = "rbxassetid://16879789169", -- FIREBALL / LQ-SNOWFLAKES: round soft blob
	dot = "rbxassetid://12386378844", -- small bright dot with a halo
	speck = "rbxassetid://8030760338", -- R6-AURA specks: small hard dot
	ringThin = "rbxassetid://16877946118", -- LQ-FLAMECROWN: clean thin ring (radius 0.65 of the sprite)
	ringBroken = "rbxassetid://15269685466", -- thin broken ring, two arcs (radius 0.70)
	ringArcs = "rbxassetid://14850595833", -- broken thin ring arcs (radius 0.88)
	ringSoft = "rbxassetid://139071870446239", -- thin swirling ring (radius 0.72)
	arcSegs = "rbxassetid://16877853821", -- ORB "Circle1": 4x4 dotted arc segments
	dotRings = "rbxassetid://13712002536", -- ORB "wavering": 4x4 dotted clusters
	ripple = "rbxassetid://16877839414", -- KING-AURA: 4x4 thin ripple rings
	swirl = "rbxassetid://13367229656", -- KING / ARZIE: two-arc swirl (radius 0.70)
	crescent = "rbxassetid://12713358087", -- ORB "Lines": thin crescent arc
	glint = "rbxassetid://73245886600206", -- KING-AURA: crisp four-point glint
	sparkle = "rbxassetid://89272816038619", -- GALACTIC-AURA: 4x4 small sparkles
	glare = "rbxassetid://3052949762", -- ORB "Glare": horizontal lens-flare streak
	shock = "rbxassetid://133650067075481", -- crisp ring with a ragged fringe
	spindle = "rbxassetid://106048361727685", -- GALACTIC / AQUA: thin pointed spindle with a bright core
	star = "rbxassetid://13903581452", -- four-point star sparkle
	starburst = "rbxassetid://16892247104", -- spiky starburst ring
	shards = "rbxassetid://16010698693", -- 4x4 small triangular shards
	puff = "rbxassetid://8187308218", -- cloud puff (used at negative LE)
	strands = "rbxassetid://1246346065", -- AQUA-AURA beam: flowing strands
	bandRagged = "rbxassetid://16892471050", -- beam: ragged-edged band
	bandSoft = "rbxassetid://16892512753", -- beam / trail: soft band
	wavy = "rbxassetid://107728113301604", -- R6-AURA beam: wide tile of wavy streaks
	jagged = "rbxassetid://113721094979137", -- beam: two thin jagged lines (arcs)
}
Demo.PLACE_TEXTURES = PT

local C = {
	ink = "#050a1f", navy = "#0b1c4f", deep = "#1745b0", blue = "#1f6bff", cyan = "#3fe0ff", ice = "#c4f7ff", white = "#ffffff",
	orange = "#ff8a2a", orangeW = "#ffd29a",
}

local R_TIDE, R_SHELL = 2.86, 3.1
-- latitude lines of the globe: height as a share of the radius, texture, the ring's radius inside its sprite, turn rate
local LATS = {
	{ y = -0.78, tex = "ringThin", frac = 0.65, rot = { 20, 40 }, tier = 1 },
	{ y = -0.42, tex = "ringBroken", frac = 0.70, rot = { 110, 150 }, tier = 2 },
	{ y = 0.0, tex = "ringArcs", frac = 0.88, rot = { -40, -20 }, tier = 1 },
	{ y = 0.42, tex = "ringBroken", frac = 0.70, rot = { -150, -110 }, tier = 2 },
	{ y = 0.78, tex = "ringThin", frac = 0.65, rot = { 20, 40 }, tier = 1 },
}
local RINGS = { -- radius, tilt (deg), precession / spin (deg / s), nutation (deg, hz), phase
	{ r = 3.55, tilt = 64, prec = 13.1, spin = 47, nut = 7, nhz = 0.071, ph = 0.3, tier = 1 },
	{ r = 3.9, tilt = 31, prec = -19.7, spin = -36, nut = 9, nhz = 0.053, ph = 2.2, tier = 2 },
	{ r = 4.25, tilt = 79, prec = 8.3, spin = 29, nut = 5, nhz = 0.089, ph = 4.1, tier = 2 },
}
local ORANGE = { r = 4.7, spin = 23 }
local THRESH = { 1 / 3, 2 / 3, 1 }
local RELEASE_HIT = 0.34 -- seconds from Dismiss() to the release frame (the dip)

----------------------------------------------------------------------------------------------------
-- build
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

-- every layer of the main template is driven by this module: Kit sees Tier 9 and leaves it alone; DTier is ours
local function own(inst: Instance, tier: number)
	inst:SetAttribute("DTier", tier)
	inst:SetAttribute("Tier", 9)
	return inst
end

-- symmetric fades (the place's 0:1 0.5:0 1:1 shape, held a little at the top so a layer never blinks)
local function fade(peak: number, hold: number?)
	hold = hold or 0.25
	return { { 0, 1 }, { 0.5 - hold, peak }, { 0.5 + hold, peak }, { 1, 1 } }
end

-- lies flat (normal = the attachment's up), locked to its part
local function flat(s)
	s.Orientation, s.Direction, s.Speed = "VelocityPerpendicular", "Top", 0.01
	if s.Locked == nil then s.Locked = true end
	return s
end

local KAPPA = 0.5523 -- a quarter circle as one cubic: control points at 0.5523 r along the tangents

-- a ring of light: four quarter-circle beams on a carrier part (a ribbon of flowing strands + a hot ragged line).
-- The carrier is moved by the driver; the driver also sets the radius (attachment positions, curve sizes) and widths
local function lightRing(fx: Model, name: string, tier: number, glowColour: string, lineColour: string)
	local car = own(Kit.carrier(fx, name, CFrame.identity, Vector3.new(0.2, 0.2, 0.2)), tier)
	local atts = {}
	for k = 1, 4 do atts[k] = Kit.attachment(car, "Q" .. k) end
	for k = 1, 4 do
		local a0, a1 = atts[k], atts[k % 4 + 1]
		-- from GALACTIC / the aura demo's crescents: strands ribbon LE 1 Br 3.2.  Narrow and dim here so three rings
		-- stay line work (BUILD 5's soft band read as white tubes, d4xa pair board)
		own(Kit.beam(car, a0, a1, { Name = name .. "Glow" .. k, Role = "ring: ribbon of strands", Texture = PT.strands,
			TextureMode = "Wrap", TextureLength = 5, TextureSpeed = 1.3, Width = 0.42, Segments = 12, Color = glowColour, LE = 1,
			Brightness = 0.7, Transparency = 0.25, FaceCamera = true }), tier)
		own(Kit.beam(car, a0, a1, { Name = name .. "Line" .. k, Role = "ring: hot line", Texture = PT.bandRagged,
			TextureMode = "Wrap", TextureLength = 1.6, TextureSpeed = 2.2, Width = 0.11, Segments = 12, Color = lineColour,
			LE = 1, Brightness = 1.9, FaceCamera = true, ZOffset = 0.05 }), tier)
	end
	-- a bead riding the ring sheds tiny crisp sparks in world space (they lag when the orb is carried)
	local bead = Kit.attachment(car, "Bead")
	own(Kit.emitter(bead, { Name = name .. "Bead", Role = "ring: bead sparks", Texture = PT.speck, Rate = 0,
		Life = { 0.3, 0.55 }, Size = { { 0, 0.3 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0.4 } }, Color = lineColour,
		LE = 1, Brightness = 14, Speed = { 0, 0.6 }, Spread = 180, Locked = false }), tier)
	return car
end

local function buildMain(): Model
	local fx = Kit.root(Demo.KEY, CFrame.identity)
	local P = fx.PrimaryPart
	local coreAtt = Kit.attachment(P, "Core")

	------------------------------------------------------------------ dark partner (holds on a white backdrop to 120)
	-- from ORB "Dark" 448862775 (LE -1, Br 0.3, size 6.19, rate 3 x life 3) and "Dark" 7216852031 (LE -10, rate 10)
	own(Kit.emitter(coreAtt, { Name = "DarkHalo", Role = "dark partner", Texture = PT.darkGlow, Rate = 3, Life = 3,
		Size = 5.2, Rotation = { 0, 360 }, RotSpeed = { 100, 125 }, Transparency = fade(0, 0.2), Color = C.navy, LE = -1,
		Brightness = 0.3, Locked = true, ZOffset = -1.5 }), 1)
	own(Kit.emitter(coreAtt, { Name = "DarkSmoke", Role = "dark partner: churning edge", Texture = PT.darkSmoke, Rate = 3,
		Life = 1.0, Size = { { 0, 2.6 }, { 1, 6.2 } }, Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
		Transparency = fade(0.5, 0.2), Color = C.navy, LE = -4, Brightness = 0.6, Locked = true, ZOffset = -1.4 }), 2)
	-- the empty part of the glass is deep blue, not a black hole (d4xd pair board: 72 % of the box darkened at low)
	-- An additive glow here did not show at any brightness over the stacked dark layers (d4xl: still 66-76 % darkened);
	-- the tide's own recipe does (negative LE + high Brightness = a saturated colour that cannot bloom), kept dimmer
	own(Kit.emitter(coreAtt, { Name = "GlassFill", Role = "glass: deep blue fill", Texture = PT.darkSmoke, Rate = 2, Life = 1.2,
		Size = R_SHELL / 0.78, Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Transparency = fade(0.3), Color = "#2463ea",
		LE = -1.5, Brightness = 6, Locked = true, ZOffset = -0.8 }), 1)
	-- soft light round the whole thing, BEHIND the halo (d4xh: local contrast 6.5 against ORB 3.1 at 26 studs, "hard edges")
	own(Kit.emitter(coreAtt, { Name = "Haze", Role = "soft light behind the halo", Texture = PT.dot, Rate = 2, Life = 1.4,
		Size = 8.5, Transparency = fade(0.5), Color = "#2a6cff", LE = 1, Brightness = 1.2, Locked = true, ZOffset = -2.4 }), 2)

	------------------------------------------------------------------ the glass: a rim and latitude lines
	own(Kit.emitter(coreAtt, { Name = "Rim", Role = "glass: broken outline", Texture = PT.ringArcs, Rate = 2.2,
		Life = { 1.0, 1.3 }, Size = R_SHELL / 0.88, Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
		Transparency = fade(0.05, 0.2), Color = C.ice, LE = 1, Brightness = 1.0, Locked = true, ZOffset = 0.2 }), 1)
	-- from LQ-FLAMECROWN's floor ring 16877946118 (rate 3, life 1, Br 1.3): the crisp circle of the glass
	own(Kit.emitter(coreAtt, { Name = "RimFine", Role = "glass: crisp outline", Texture = PT.ringThin, Rate = 2, Life = 1,
		Size = R_SHELL / 0.65, Transparency = fade(0.1, 0.2), Color = C.cyan, LE = 1, Brightness = 0.8, Locked = true,
		ZOffset = 0.15 }), 2)
	-- latitude lines: flat thin rings at five heights.  The driver lights the ones under the waterline (ice, bright)
	-- and leaves the others faint (deep blue): the level reads as structure from every side
	for i, la in ipairs(LATS) do
		local rr = R_SHELL * math.sqrt(1 - la.y * la.y)
		local att = Kit.attachment(P, "LatAt" .. i, CFrame.new(0, la.y * R_SHELL, 0))
		own(Kit.emitter(att, flat({ Name = "Lat" .. i, Role = "glass: latitude line", Texture = PT[la.tex], Rate = 2, Life = 1,
			Size = rr / la.frac, Rotation = { -180, 180 }, RotSpeed = la.rot, Transparency = fade(0.05, 0.2), Color = C.blue,
			LE = 1, Brightness = 1.6 })), la.tier)
	end

	------------------------------------------------------------------ the tide (primary: the charge level)
	-- a saturated body that fills the glass from the bottom.  From R6-AURA's cloud (7216852031, LE -4, Br 20) by way
	-- of the aura demo (LE -1.5, Br 9): negative LE keeps it saturated on a white backdrop and it cannot bloom white.
	-- The driver moves "Tide" to the middle of the filled part and "Surface" to the waterline, and scales both
	local tide = Kit.attachment(P, "Tide")
	own(Kit.emitter(tide, { Name = "TideBody", Role = "primary: the tide", Texture = PT.darkSmoke, Rate = 3, Life = 1.0,
		Size = R_TIDE / 0.78, Rotation = { -180, 180 }, RotSpeed = { -25, 25 }, Transparency = fade(0.1, 0.2), Color = "#2f9cff",
		LE = -1.5, Brightness = 10, Locked = true, ZOffset = -0.6 }), 1)
	own(Kit.emitter(tide, { Name = "TideGlow", Role = "tide: inner light", Texture = PT.dot, Rate = 3, Life = { 0.9, 1.2 },
		Size = R_TIDE / 0.7, Transparency = fade(0.25), Color = "#1f6bff", LE = 1, Brightness = 2.6, Locked = true,
		ZOffset = -0.5 }), 2)
	-- bubbles of light rising through the tide (from R6-AURA specks 8030760338: size 0.11, Br 18, 60 / s)
	own(Kit.emitter(tide, { Name = "Motes", Role = "small: motes rising in the tide", Texture = PT.speck, Rate = 20,
		Life = { 0.5, 0.9 }, Size = { { 0, 0 }, { 0.2, 0.16 }, { 1, 0 } }, Speed = { 1.2, 3.2 }, Spread = 70, Direction = "Top",
		Drag = 1, Color = C.ice, LE = 1, Brightness = 18, Locked = true, ZOffset = 0.5, Shape = "Sphere", ShapeStyle = "Volume" }), 2)
	local surf = Kit.attachment(P, "Surface")
	own(Kit.emitter(surf, flat({ Name = "SurfaceRing", Role = "primary: the waterline", Texture = PT.ringSoft, Rate = 3,
		Life = { 0.8, 1.0 }, Size = R_TIDE / 0.72, Rotation = { -180, 180 }, RotSpeed = { 60, 90 }, Transparency = fade(0.05),
		Color = C.cyan, LE = 1, Brightness = 3 })), 1)
	own(Kit.emitter(surf, flat({ Name = "SurfaceLine", Role = "primary: the waterline, crisp", Texture = PT.ringArcs, Rate = 3,
		Life = { 0.6, 0.8 }, Size = R_TIDE / 0.88, Rotation = { -180, 180 }, RotSpeed = { 60, 90 }, Transparency = fade(0), Color = C.ice,
		LE = 1, Brightness = 2.6 })), 1)
	-- from KING-AURA's flat ripple flipbook 16877839414 (Br 8): ripples running out over the water surface
	own(Kit.emitter(surf, flat({ Name = "SurfaceRipple", Role = "the water surface", Texture = PT.ripple, Flipbook = "4x4",
		FlipMode = "OneShot", Rate = 3, Life = { 0.7, 0.9 }, Size = { { 0, 0.4 }, { 1, R_TIDE / 0.8 } },
		Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = C.ice, LE = 1, Brightness = 2.5 })), 2)

	------------------------------------------------------------------ the heart: a small white-hot core (same size at every charge)
	own(Kit.emitter(coreAtt, { Name = "CoreDot", Role = "value: white-hot core", Texture = PT.dot, Rate = 7,
		Life = { 0.55, 0.75 }, Size = 1.8, Rotation = { -180, 180 }, RotSpeed = { -25, 25 }, Transparency = fade(0),
		Color = "#ffffff", LE = 1, Brightness = 16, Locked = true, ZOffset = 1.2 }), 1)
	-- from KING-AURA's flashes (glint 73245886600206): a crisp star instead of BUILD 5's soft disc
	own(Kit.emitter(coreAtt, { Name = "CoreStar", Role = "value: core star", Texture = PT.glint, Rate = 3, Life = 0.75,
		Size = { { 0, 1.2 }, { 0.5, 1.7 }, { 1, 1.2 } }, Rotation = { -12, 12 }, RotSpeed = { -20, 20 }, Transparency = fade(0.05, 0.15),
		Color = C.ice, LE = 1, Brightness = 6, Locked = true, ZOffset = 1.3 }), 1)
	-- from ORB "Lines" 12713358087 (rate 5, life 0.5, RotSpeed 400-600, VelocityPerpendicular, Br 2)
	own(Kit.emitter(coreAtt, { Name = "Swirl", Role = "mid: crescents whirling inside the glass", Texture = PT.crescent,
		Rate = 6, Life = { 0.45, 0.6 }, Size = { { 0, 1.9 }, { 1, 3.0 } }, Orientation = "VelocityPerpendicular", Speed = 0.01,
		Spread = 180, Rotation = { -180, 180 }, RotSpeed = { 400, 600 }, Transparency = { { 0, 1 }, { 0.3, 0 }, { 1, 1 } },
		Color = C.ice, LE = 1, Brightness = 2.4, Locked = true, ZOffset = 0.3 }), 1)
	-- from ORB "Circle1" 16877853821 (4x4, Br 30, size 0 -> 4, rate 5, life 1): dotted arcs in random planes
	own(Kit.emitter(coreAtt, { Name = "DotArcs", Role = "small: dotted arcs", Texture = PT.arcSegs, Flipbook = "4x4",
		FlipMode = "OneShot", Rate = 5, Life = 1, Size = { { 0, 0.6 }, { 1, 3.4 } }, Orientation = "VelocityPerpendicular",
		Speed = 0.01, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Transparency = fade(0, 0.2), Color = C.cyan,
		LE = 1, Brightness = 10, Locked = true, ZOffset = 0.3 }), 2)
	-- from ORB "wavering" 13712002536 (4x4 @20, Br 10, life 0.5-0.7, size 0 -> 9.6)
	own(Kit.emitter(coreAtt, { Name = "DotRings", Role = "small: dotted clusters radiating", Texture = PT.dotRings,
		Flipbook = "4x4", FlipMode = "OneShot", FlipFps = 20, Rate = 4, Life = { 0.5, 0.7 }, Size = { { 0, 0.4 }, { 1, 3.4 } },
		Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Rotation = { -180, 180 },
		Transparency = { { 0, 1 }, { 0.2, 0 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 8, Locked = true, ZOffset = 0.3 }), 2)
	-- from ORB "Glare" 3052949762 (Br 20, size 7.12, life 0.75, rate 3): only at full, and smaller
	own(Kit.emitter(coreAtt, { Name = "Glare", Role = "full: lens streak (about to release)", Texture = PT.glare, Rate = 0,
		Life = 0.75, Size = 3.2, Squash = { { 0, -0.5 }, { 1, 0.5 } }, Transparency = fade(0.3, 0.1), Color = C.cyan,
		LE = 1, Brightness = 1.0, Locked = true, ZOffset = 1.5 }), 1)
	-- the inhale before the release: one ring closing on the core
	own(Kit.emitter(coreAtt, { Name = "DipRing", Role = "release: the inhale", Texture = PT.ringArcs, Rate = 0, Life = 0.3,
		Size = { { 0, 9 }, { 1, 1.5 } }, Rotation = { -180, 180 }, RotSpeed = { 200, 320 }, Transparency = { { 0, 1 }, { 0.25, 0.1 }, { 1, 0 } },
		Color = C.ice, LE = 1, Brightness = 2.6, Locked = true, ZOffset = 0.6 }), 1)

	------------------------------------------------------------------ sparkle on the glass surface (the smallest scale)
	local ball = own(Kit.carrier(fx, "GlassBall", CFrame.identity, Vector3.new(2 * R_SHELL, 2 * R_SHELL, 2 * R_SHELL)), 2)
	-- from GALACTIC-AURA's sparkle 89272816038619 (4x4, 30 / s, Br 10)
	own(Kit.emitter(ball, { Name = "Twinkle", Role = "small: sparkles on the glass", Texture = PT.sparkle, Flipbook = "4x4",
		FlipMode = "Loop", FlipFps = 1, FlipRandomStart = true, Shape = "Sphere", ShapeStyle = "Surface", Rate = 30,
		Life = { 0.25, 0.55 }, Size = { { 0, 0 }, { 0.3, 1.5 }, { 1, 0 } }, Speed = 0, Rotation = { -180, 180 }, Color = C.ice,
		LE = 1, Brightness = 8, Locked = true, ZOffset = 0.4 }), 2)
	-- from KING-AURA's flashes (glint, 5 / s)
	own(Kit.emitter(ball, { Name = "Glint", Role = "small: hard glints on the glass", Texture = PT.glint, Shape = "Sphere",
		ShapeStyle = "Surface", Rate = 5, Life = { 0.18, 0.3 }, Size = { { 0, 0 }, { 0.4, 0.65 }, { 1, 0 } }, Speed = 0,
		Rotation = { -20, 20 }, Color = "#ffffff", LE = 1, Brightness = 6, Locked = true, ZOffset = 0.5 }), 2)

	------------------------------------------------------------------ gyro rings + the orange release ring
	for i, rg in ipairs(RINGS) do lightRing(fx, "Ring" .. i, rg.tier, C.cyan, C.ice) end
	lightRing(fx, "OrangeRing", 1, C.orange, C.orangeW)
	local shed = Kit.attachment(P, "Shed")
	own(Kit.emitter(shed, { Name = "OrangeShed", Role = "full: sparks off the orange ring", Texture = PT.spindle, Rate = 0,
		Life = { 0.35, 0.6 }, Size = { { 0, 0.7 }, { 1, 0.15 } }, Speed = { 2, 5 }, Spread = 50, Drag = 2,
		Accel = Vector3.new(0, -6, 0), Orientation = "VelocityParallel", Color = C.orange, LE = 1, Brightness = 8,
		ZOffset = 0.2 }), 2)

	------------------------------------------------------------------ crawling arcs (attachments moved by the driver)
	for i = 1, 3 do
		local a0 = Kit.attachment(P, "Arc" .. i .. "A")
		local a1 = Kit.attachment(P, "Arc" .. i .. "B")
		own(Kit.beam(P, a0, a1, { Name = "Arc" .. i, Role = "crawling arc", Texture = PT.jagged, TextureMode = "Wrap",
			TextureLength = 2.4, TextureSpeed = 3, Width0 = 1.0, Width1 = 1.0, Segments = 12, Color = C.ice, LE = 1,
			Brightness = 6, FaceCamera = true }), 2)
	end
	-- the surge lash: snaps out to a point on the camera's side, 7-8.5 studs away, and hits (DEMO-ORB-LASHHIT)
	local lash0 = Kit.attachment(P, "LashA")
	local lash1 = Kit.attachment(P, "LashB")
	own(Kit.beam(P, lash0, lash1, { Name = "Lash", Role = "surge: lash", Texture = PT.jagged, TextureMode = "Wrap",
		TextureLength = 3, TextureSpeed = 6, Width0 = 4.4, Width1 = 2.2, Segments = 16, Color = C.ice, LE = 1,
		Brightness = 10, FaceCamera = true }), 1)
	own(Kit.beam(P, lash0, lash1, { Name = "LashGlow", Role = "surge: lash, ribbon", Texture = PT.strands, TextureMode = "Wrap",
		TextureLength = 4, TextureSpeed = 7, Width0 = 1.7, Width1 = 0.8, Segments = 16, Color = C.cyan, LE = 1, Brightness = 2.2,
		Transparency = 0.15, FaceCamera = true, ZOffset = -0.05 }), 1)
	own(Kit.beam(P, lash0, lash1, { Name = "LashCore", Role = "surge: lash, hot line", Texture = PT.bandRagged,
		TextureMode = "Wrap", TextureLength = 2, TextureSpeed = 8, Width0 = 0.5, Width1 = 0.22, Segments = 16, Color = C.white,
		LE = 1, Brightness = 8, FaceCamera = true, ZOffset = 0.1 }), 1)

	------------------------------------------------------------------ floor: a designed seal instead of a flat tint
	local floor = own(Kit.carrier(fx, "Floor", CFrame.new(0, -6, 0), Vector3.new(0.2, 0.2, 0.2)), 1)
	local poolAtt = Kit.attachment(floor, "PoolPoint", CFrame.new(0, 0.08, 0))
	-- sizes for a seal of radius 6 (the driver scales them with the charge)
	-- from ORB "Dark" (448862775, LE -1, Br 0.3) laid flat: a smooth navy disc the lines sit on.  The aura demo's smoke
	-- disc (7216852031) showed its cloud pattern as blotches on the light floor at this size (rev 1 still)
	own(Kit.emitter(poolAtt, flat({ Name = "FloorShade", Role = "floor: navy disc", Texture = PT.darkGlow, Rate = 1.3,
		Life = 2, Size = 6 / 0.7, Rotation = { -180, 180 }, RotSpeed = { 10, 20 }, Transparency = fade(0.6, 0.2), Color = C.deep,
		LE = -1, Brightness = 0.3 })), 1)
	-- the channel range as thin broken arcs that crawl round (rate 3 x life 1 from LQ-FLAMECROWN's floor ring; its
	-- clean ring 16877946118 became a thick white band at this size, rev 1 still)
	own(Kit.emitter(poolAtt, flat({ Name = "FloorRim", Role = "floor: the channel range", Texture = PT.ringArcs, Rate = 3, Life = 1,
		Size = 6 / 0.88, Rotation = { -180, 180 }, RotSpeed = { 25, 40 }, Transparency = fade(0.05, 0.2), Color = C.cyan, LE = 1,
		Brightness = 0.9 })), 1)
	-- from GALACTIC-AURA's turning swirl floor (13367229656, 6 / s, Br 5)
	own(Kit.emitter(poolAtt, flat({ Name = "FloorSwirl", Role = "floor: the whirlpool", Texture = PT.swirl, Rate = 4,
		Life = { 0.8, 1.0 }, Size = { { 0, 6 * 0.8 / 0.7 }, { 1, 6 * 0.35 / 0.7 } }, Rotation = { -180, 180 }, RotSpeed = { 160, 220 },
		Transparency = fade(0.3, 0.2), Color = C.cyan, LE = 1, Brightness = 1.0 })), 1)
	local lightAtt = Kit.attachment(floor, "LightPoint", CFrame.new(0, 1.3, 0))
	own(Kit.light(lightAtt, { Name = "PoolLight", Role = "light", Color = C.cyan, Range = 6, Brightness = 0 }), 2)
	-- from KING-AURA's flat ring flipbooks (16877839414, Br 8), run INWARD: the tide is drawn in.  World space, so
	-- they lag when the orb is carried
	local rippleAtt = Kit.attachment(floor, "RipplePoint", CFrame.new(0, 0.14, 0))
	own(Kit.emitter(rippleAtt, { Name = "FloorRipple", Role = "flow: inward ripples", Texture = PT.ripple, Flipbook = "4x4",
		FlipMode = "OneShot", Orientation = "VelocityPerpendicular", Direction = "Top", Speed = 0.01, Rate = 2, Life = 1.1,
		Size = { { 0, 6 / 0.8 }, { 1, 1.2 } }, Transparency = { { 0, 1 }, { 0.2, 0.1 }, { 1, 0.3 } }, Color = C.ice, LE = 1,
		Brightness = 1.6, ZOffset = 0.05, Locked = false }), 2)
	for i = 1, 6 do
		local a0 = Kit.attachment(floor, "Stream" .. i .. "A")
		local a1 = Kit.attachment(P, "Stream" .. i .. "B")
		-- from R6-AURA's limb steam (107728113301604, LE 1, Br 1)
		own(Kit.beam(P, a0, a1, { Name = "Stream" .. i, Role = "flow: intake", Texture = PT.wavy, TextureMode = "Wrap",
			TextureLength = 4, TextureSpeed = -1.4, Width0 = 0.55, Width1 = 0.22, Segments = 16, Color = C.cyan, LE = 1,
			Brightness = 1.4, Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 0.85, 0.15 }, { 1, 0.6 } }, FaceCamera = true }), 2)
	end

	------------------------------------------------------------------ intake specks (world space: they lag when carried)
	local speckBox = own(Kit.carrier(fx, "SpeckBox", CFrame.identity, Vector3.new(15, 9.6, 15)), 3)
	own(Kit.emitter(speckBox, { Name = "Specks", Role = "flow: intake specks", Texture = PT.speck, Shape = "Sphere",
		ShapeStyle = "Surface", ShapeInOut = "Inward", Rate = 8, Life = { 1.0, 1.2 }, Speed = { 3.4, 4.2 },
		Size = { { 0, 0 }, { 0.2, 0.2 }, { 0.85, 0.15 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.2, 0 }, { 1, 0.2 } },
		Color = C.ice, LE = 1, Brightness = 14, Locked = false }), 3)

	------------------------------------------------------------------ summon spirals (three trails, driver-moved)
	for i = 1, 3 do
		local s = own(Kit.carrier(fx, "Spiral" .. i, CFrame.identity, Vector3.new(0.2, 0.2, 0.2)), 2)
		local a0 = Kit.attachment(s, "T0", CFrame.new(0, 0.22, 0))
		local a1 = Kit.attachment(s, "T1", CFrame.new(0, -0.22, 0))
		own(Kit.trail(s, a0, a1, { Name = "SpiralTrail", Role = "summon: spiral in", Texture = PT.bandSoft, Life = 0.22,
			Width = { { 0, 1.6 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.ice, LE = 1, Brightness = 5,
			FaceCamera = true }), 2)
	end

	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

local function glow(att, over)
	local s = { Texture = PT.softGlow, Count = 1, Life = 0.25, Size = { { 0, 4 }, { 1, 8 } },
		Transparency = { { 0, 0.3 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 2.5, ZOffset = 2 }
	for k, v in pairs(over) do s[k] = v end
	return Kit.emitter(att, s)
end

-- the summon: streaks converge, a point of light, then the orb pops (the driver pops the layers) with a ring + flash
local function buildSummon(): Model
	local fx = Kit.root(Demo.KEY .. "-SUMMON", CFrame.identity)
	local P = fx.PrimaryPart
	local box = Kit.carrier(fx, "Converge", CFrame.identity, Vector3.new(15, 9.6, 15))
	Kit.emitter(box, { Name = "Streaks", Role = "summon: streaks in", Texture = PT.spindle, Shape = "Sphere",
		ShapeStyle = "Surface", ShapeInOut = "Inward", Count = 18, Life = { 0.38, 0.44 }, Speed = { 15, 18 },
		Size = { { 0, 1.3 }, { 1, 0.7 } }, Orientation = "VelocityParallel",
		Transparency = { { 0, 1 }, { 0.25, 0 }, { 0.85, 0.1 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 8 })
	local c = Kit.attachment(P, "Centre")
	Kit.emitter(c, { Name = "Point", Role = "summon: a point of light", Delay = 0.36, Texture = PT.star, Count = 1,
		Life = 0.3, Size = { { 0, 0 }, { 0.4, 3.4 }, { 1, 0.8 } }, Color = C.ice, LE = 1, Brightness = 8, ZOffset = 4 })
	Kit.emitter(c, { Name = "PointDot", Role = "summon: the point", Delay = 0.36, Texture = PT.dot, Count = 1, Life = 0.2,
		Size = { { 0, 1 }, { 1, 3 } }, Color = "#ffffff", LE = 1, Brightness = 10, ZOffset = 4 })
	glow(c, { Name = "PopFlash", Role = "summon: pop", Delay = 0.48, Life = 0.2, Size = { { 0, 4 }, { 1, 9 } },
		Transparency = { { 0, 0.3 }, { 1, 1 } }, Color = C.ice, Brightness = 2.5 })
	Kit.emitter(c, { Name = "PopRing", Role = "summon: small ring", Delay = 0.48, Texture = PT.shock, Count = 1, Life = 0.3,
		Size = { { 0, 3.5 }, { 1, 7.4 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 6,
		ZOffset = 0 })
	Kit.emitter(c, { Name = "PopSparkle", Role = "summon: sparkle", Delay = 0.48, Texture = PT.sparkle, Flipbook = "4x4",
		FlipMode = "Loop", FlipFps = 1, FlipRandomStart = true, Count = 16, Life = { 0.3, 0.6 }, Speed = { 4, 10 }, Spread = 180,
		Drag = 3, Size = { { 0, 0 }, { 0.3, 2.4 }, { 1, 0 } }, Color = C.ice, LE = 1, Brightness = 10 })
	Kit.light(c, { Name = "PopLight", Role = "summon", Delay = 0.48, Color = C.cyan, Range = 12, Peak = 1.2, In = 0.04, Out = 0.3 })
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

local function buildSurge(): Model
	local fx = Kit.root(Demo.KEY .. "-SURGE", CFrame.identity)
	local c = Kit.attachment(fx.PrimaryPart, "Centre")
	glow(c, { Name = "SurgeFlash", Role = "surge: core flares", Life = 0.18, Size = { { 0, 1.4 }, { 1, 3 } },
		Transparency = { { 0, 0.4 }, { 1, 1 } }, Color = C.cyan, Brightness = 1.4 })
	Kit.emitter(c, { Name = "SurgeStar", Role = "surge: glint", Texture = PT.star, Count = 1, Life = 0.25,
		Size = { { 0, 1.2 }, { 0.3, 3.4 }, { 1, 1.6 } }, Rotation = { -20, 20 }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.ice,
		LE = 1, Brightness = 6, ZOffset = 3 })
	Kit.emitter(c, { Name = "SurgeRing", Role = "surge: ring", Texture = PT.ringThin, Count = 1, Life = 0.36,
		Size = { { 0, 4.6 }, { 1, 9.5 } }, Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 1.6 })
	Kit.emitter(c, { Name = "SurgeArcs", Role = "surge: broken ring", Texture = PT.ringArcs, Count = 1, Life = 0.42,
		Size = { { 0, 3.6 }, { 1, 8 } }, Rotation = { -180, 180 }, RotSpeed = { 120, 200 }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = C.ice, LE = 1, Brightness = 2.2 })
	Kit.emitter(c, { Name = "SurgeSparkle", Role = "surge: sparkle", Texture = PT.sparkle, Flipbook = "4x4", FlipMode = "Loop",
		FlipFps = 1, FlipRandomStart = true, Count = 10, Life = { 0.25, 0.5 }, Speed = { 5, 12 }, Spread = 180, Drag = 4,
		Size = { { 0, 0 }, { 0.3, 1.4 }, { 1, 0 } }, Color = C.ice, LE = 1, Brightness = 10 })
	Kit.light(c, { Name = "SurgeLight", Role = "surge", Color = C.cyan, Range = 11, Peak = 0.9, In = 0.03, Out = 0.3 })
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

-- the small hit where the surge lash lands
local function buildLashHit(): Model
	local fx = Kit.root(Demo.KEY .. "-LASHHIT", CFrame.identity)
	local c = Kit.attachment(fx.PrimaryPart, "Centre")
	Kit.emitter(c, { Name = "HitDark", Role = "lash hit: dark partner", Texture = PT.darkGlow, Count = 1, Life = 0.4,
		Size = { { 0, 1.6 }, { 1, 2.8 } }, Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = C.navy, LE = -1, Brightness = 0.3,
		ZOffset = -0.3 })
	Kit.emitter(c, { Name = "HitStar", Role = "lash hit: star", Texture = PT.star, Count = 1, Life = 0.22,
		Size = { { 0, 1 }, { 0.25, 3 }, { 1, 1 } }, Rotation = { -25, 25 }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
		Color = C.ice, LE = 1, Brightness = 8, ZOffset = 1 })
	Kit.emitter(c, { Name = "HitRing", Role = "lash hit: ring", Texture = PT.ringThin, Count = 1, Life = 0.3,
		Size = { { 0, 0.6 }, { 0.4, 2.0 }, { 1, 2.6 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 6 })
	Kit.emitter(c, { Name = "HitSparks", Role = "lash hit: orange sparks", Texture = PT.spindle, Count = 12,
		Life = { 0.3, 0.5 }, Size = { { 0, 1.0 }, { 1, 0.2 } }, Speed = { 8, 15 }, Spread = 180, Drag = 3,
		Accel = Vector3.new(0, -14, 0), Orientation = "VelocityParallel", Color = C.orange, LE = 1, Brightness = 10, ZOffset = 0.3 })
	Kit.emitter(c, { Name = "HitSpecks", Role = "lash hit: glitter", Texture = PT.speck, Count = 14, Life = { 0.35, 0.7 },
		Size = { { 0, 0.22 }, { 1, 0 } }, Speed = { 3, 9 }, Spread = 180, Drag = 2, Accel = Vector3.new(0, -10, 0), Color = C.ice,
		LE = 1, Brightness = 14 })
	Kit.light(c, { Name = "HitLight", Role = "lash hit", Color = C.cyan, Range = 6, Peak = 0.8, In = 0.02, Out = 0.2 })
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

-- released at full: the round's climax.  The driver plays the dip (0.34 s: rings close in, the globe and the floor
-- seal shrink, the light drops) and spawns this on the hit frame.  Every layer starts on that frame; the order comes
-- from the lifetimes.  The floor wave stops at the channel range (10 studs); height carries the size (a jet to ~17).
local function buildRelease(): Model
	local fx = Kit.root(Demo.KEY .. "-RELEASE", CFrame.identity)
	local P = fx.PrimaryPart
	local c = Kit.attachment(P, "Centre")
	glow(c, { Name = "ReleaseFlash", Role = "release: flash (0.1 s)", Life = 0.12, Size = { { 0, 5 }, { 1, 11 } },
		Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Color = C.white, Brightness = 4 })
	Kit.emitter(c, { Name = "Star", Role = "release: star", Texture = PT.star, Count = 1, Life = 0.32,
		Size = { { 0, 3 }, { 0.25, 12 }, { 1, 5 } }, Rotation = { -15, 15 }, Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } },
		Color = C.ice, LE = 1, Brightness = 8, ZOffset = 3 })
	Kit.emitter(c, { Name = "Burst", Role = "release: starburst", Texture = PT.starburst, Count = 1, Life = 0.3,
		Size = { { 0, 3 }, { 1, 9 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.ice, LE = 1,
		Brightness = 6, ZOffset = 2 })
	Kit.emitter(c, { Name = "ShockRing", Role = "release: ring in the air", Texture = PT.shock, Count = 1, Life = 0.4,
		Size = { { 0, 3.5 }, { 0.4, 9 }, { 1, 11.5 } }, Transparency = { { 0, 0 }, { 0.5, 0.5 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 6 })
	-- the jet: light thrown straight up (height is free; the floor radius is not)
	Kit.emitter(c, { Name = "Jet", Role = "release: jet of light", Texture = PT.spindle, Count = 30, Life = { 0.3, 0.55 },
		Size = { { 0, 2.4 }, { 1, 0.3 } }, Speed = { 44, 84 }, Direction = "Top", Spread = 8, Drag = 3.2,
		Orientation = "VelocityParallel", Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = C.ice, LE = 1, Brightness = 9 })
	local top = Kit.attachment(P, "JetTop", CFrame.new(0, 17, 0))
	Kit.beam(P, c, top, { Name = "JetColumn", Role = "release: column of water-light", Texture = PT.wavy, TextureMode = "Wrap",
		TextureLength = 6, TextureSpeed = -5, Width0 = 3.6, Width1 = 0.9, Segments = 8, Color = C.cyan, LE = 1, Brightness = 3,
		Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } }, FaceCamera = true, Duration = 0.36, WidthIn = 0.04, WidthOut = 0.26 })
	Kit.beam(P, c, top, { Name = "JetLine", Role = "release: column, hot line", Texture = PT.bandRagged, TextureMode = "Wrap",
		TextureLength = 3, TextureSpeed = -9, Width0 = 0.7, Width1 = 0.2, Segments = 8, Color = C.white, LE = 1, Brightness = 5,
		Transparency = { { 0, 0 }, { 0.8, 0.2 }, { 1, 1 } }, FaceCamera = true, ZOffset = 0.1, Duration = 0.3, WidthIn = 0.03,
		WidthOut = 0.22 })
	local up = Kit.attachment(P, "Up", CFrame.new(0, 5, 0))
	glow(up, { Name = "JetGlow", Role = "release: column glow", Count = 2, Life = 0.45, Size = { { 0, 3 }, { 1, 5 } },
		Squash = { { 0, 1.6 }, { 1, 2.4 } }, Transparency = { { 0, 0.35 }, { 1, 1 } }, Color = C.blue, Brightness = 2, ZOffset = 0 })
	Kit.emitter(c, { Name = "Sparks", Role = "release: orange sparks", Texture = PT.spindle, Count = 34, Life = { 0.5, 0.85 },
		Size = { { 0, 1.6 }, { 1, 0.3 } }, Speed = { 14, 26 }, Spread = 180, Drag = 3, Accel = Vector3.new(0, -12, 0),
		Orientation = "VelocityParallel", Color = C.orange, LE = 1, Brightness = 10 })
	Kit.emitter(c, { Name = "Shards", Role = "release: cyan shards", Texture = PT.shards, Flipbook = "4x4", FlipMode = "Random",
		Count = 16, Life = { 0.3, 0.5 }, Size = { { 0, 1.2 }, { 1, 0.3 } }, Speed = { 18, 28 }, Spread = 180, Drag = 4,
		Rotation = { -180, 180 }, RotSpeed = { -300, 300 }, Color = C.cyan, LE = 1, Brightness = 6 })
	-- follow-through: glitter that hangs and falls for a second, sparkles left where the globe was
	Kit.emitter(c, { Name = "Glitter", Role = "release: falling glitter", Texture = PT.speck, Count = 70, Life = { 0.8, 1.5 },
		Size = { { 0, 0.26 }, { 0.7, 0.2 }, { 1, 0 } }, Speed = { 5, 20 }, Spread = 180, Drag = 2.4, Accel = Vector3.new(0, -9, 0),
		Color = C.ice, LE = 1, Brightness = 14 })
	Kit.emitter(c, { Name = "Afterglow", Role = "release: sparkles left behind", Texture = PT.sparkle, Flipbook = "4x4",
		FlipMode = "Loop", FlipFps = 1, FlipRandomStart = true, Count = 26, Life = { 0.5, 1.2 }, Speed = { 2, 9 }, Spread = 180,
		Drag = 3, Size = { { 0, 0 }, { 0.3, 2.6 }, { 1, 0 } }, Color = C.ice, LE = 1, Brightness = 10 })
	-- dark partner, faded in late so it does not show as a dark ring under the flash (findings_round3 C5)
	Kit.emitter(c, { Name = "DarkCloud", Role = "release: dark partner", Texture = PT.darkSmoke, Count = 3, Life = { 0.9, 1.1 },
		Size = { { 0, 3 }, { 1, 6.5 } }, Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
		Transparency = { { 0, 1 }, { 0.2, 0.45 }, { 0.5, 0.6 }, { 1, 1 } }, Color = C.navy, LE = -3, Brightness = 0.6, ZOffset = -1 })
	-- on the floor (moved to the floor at spawn): the tide goes out as one wave to the channel range
	local fl = Kit.attachment(P, "Floor", CFrame.new(0, -5.9, 0))
	fl:SetAttribute("Floor", true)
	Kit.emitter(fl, flat({ Name = "WaveRim", Role = "release: the wave's crest", Texture = PT.ringThin, Count = 2,
		Life = { 0.42, 0.55 }, Size = { { 0, 3 }, { 0.35, 11.5 }, { 1, 15.4 } }, Transparency = { { 0, 0 }, { 0.6, 0.15 }, { 1, 1 } },
		Color = C.ice, LE = 1, Brightness = 7, Locked = false }))
	Kit.emitter(fl, flat({ Name = "WaveFoam", Role = "release: foam rings behind the crest", Texture = PT.ripple, Flipbook = "4x4",
		FlipMode = "OneShot", Count = 4, Life = { 0.5, 0.85 }, Size = { { 0, 1.5 }, { 0.4, 8 }, { 1, 11.5 } },
		Transparency = { { 0, 0 }, { 1, 0.6 } }, Color = C.cyan, LE = 1, Brightness = 6, Locked = false }))
	Kit.emitter(fl, flat({ Name = "WaveOrange", Role = "release: the orange ring breaks", Texture = PT.shock, Count = 1,
		Life = 0.45, Size = { { 0, 4 }, { 0.4, 10 }, { 1, 12.5 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.orange, LE = 1,
		Brightness = 6, Locked = false }))
	Kit.emitter(fl, flat({ Name = "WaveShade", Role = "release: wet floor (dark partner)", Texture = PT.darkSmoke, Count = 2,
		Life = { 1.0, 1.3 }, Size = { { 0, 4 }, { 0.3, 10 }, { 1, 12 } }, Rotation = { -180, 180 },
		Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 0.6, 0.55 }, { 1, 1 } }, Color = C.deep, LE = -2, Brightness = 2.2, Locked = false }))
	Kit.emitter(fl, { Name = "Spray", Role = "release: spray off the wave", Texture = PT.speck, Shape = "Disc", Count = 40,
		Life = { 0.4, 0.8 }, Size = { { 0, 0.24 }, { 1, 0 } }, Speed = { 14, 24 }, Direction = "Top", Spread = { 80, 80 }, Drag = 3,
		Accel = Vector3.new(0, -16, 0), Color = C.ice, LE = 1, Brightness = 14 })
	Kit.light(c, { Name = "ReleaseLight", Role = "release", Color = C.ice, Range = 14, Peak = 2.2, In = 0.03, Out = 0.5 })
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

-- cancelled: no flash, no orange; a dark puff, the tide drains out of the bottom and splashes on the floor
local function buildCancel(): Model
	local fx = Kit.root(Demo.KEY .. "-CANCEL", CFrame.identity)
	local P = fx.PrimaryPart
	local c = Kit.attachment(P, "Centre")
	Kit.emitter(c, { Name = "Puff", Role = "cancel: dark puff (negative LE)", Texture = PT.puff, Count = 6,
		Life = { 0.7, 0.9 }, Size = { { 0, 2.6 }, { 1, 5.2 } }, Speed = { 1, 2 }, Direction = "Bottom", Spread = 40,
		Rotation = { -180, 180 }, RotSpeed = { -40, 40 }, Transparency = { { 0, 0.1 }, { 0.5, 0.35 }, { 1, 1 } },
		Color = C.navy, LE = -0.5, Brightness = 2, ZOffset = 0.5 })
	local bottom = Kit.attachment(P, "Bottom", CFrame.new(0, -2.7, 0))
	Kit.emitter(bottom, { Name = "Drain", Role = "cancel: the tide drains", Texture = PT.spindle, Count = 22,
		Life = { 0.26, 0.3 }, Size = { { 0, 1.2 }, { 1, 0.7 } }, Speed = { 3, 5 }, Direction = "Bottom", Spread = 18,
		Accel = Vector3.new(0, -26, 0), Orientation = "VelocityParallel", Color = C.cyan, LE = 1, Brightness = 7,
		Transparency = { { 0, 0 }, { 1, 0.5 } } })
	Kit.emitter(bottom, { Name = "DimSparks", Role = "cancel: dim sparks", Texture = PT.speck, Count = 14,
		Life = { 0.3, 0.5 }, Size = { { 0, 0.3 }, { 1, 0 } }, Speed = { 2, 5 }, Spread = 70, Direction = "Bottom", Drag = 2,
		Accel = Vector3.new(0, -12, 0), Color = C.blue, LE = 1, Brightness = 8 })
	-- moved to the floor at spawn
	local splash = Kit.attachment(P, "Floor", CFrame.new(0, -5.85, 0))
	splash:SetAttribute("Floor", true)
	Kit.emitter(splash, flat({ Name = "Splash", Role = "cancel: splash on the floor", Delay = 0.3, Texture = PT.ripple,
		Flipbook = "4x4", FlipMode = "OneShot", Count = 3, Life = { 0.5, 0.7 }, Size = { { 0, 1 }, { 1, 4.5 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.cyan, LE = 1, Brightness = 5, Locked = false }))
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

local NAMES = { "", "-SUMMON", "-SURGE", "-LASHHIT", "-RELEASE", "-CANCEL" }

function Demo.build(force: boolean?): Model
	local folder = effectsFolder()
	local existing = folder:FindFirstChild(Demo.KEY)
	local all = existing ~= nil and existing:GetAttribute("Build") == Demo.BUILD
	for _, n in ipairs(NAMES) do
		if not folder:FindFirstChild(Demo.KEY .. n) then all = false end
	end
	if all and not force then return existing end
	for _, n in ipairs(NAMES) do
		local t = folder:FindFirstChild(Demo.KEY .. n)
		if t then
			pcall(Kit.invalidate, t)
			t:Destroy()
		end
	end
	local fx = buildMain()
	fx.Parent = folder
	buildSummon().Parent = folder
	buildSurge().Parent = folder
	buildLashHit().Parent = folder
	buildRelease().Parent = folder
	buildCancel().Parent = folder
	return fx
end

local preloaded = false
function Demo.preload()
	if preloaded then return end
	preloaded = true
	local folder = effectsFolder()
	local list = {}
	for _, n in ipairs(NAMES) do
		local t = folder:FindFirstChild(Demo.KEY .. n)
		if t then table.insert(list, t) end
	end
	pcall(Kit.preload, list)
end

-- isolation subsets (review only): layers not named are switched off on the clone
-- (a carrier's name keeps everything on it: a ring's beams and bead, the GlassBall's sparkles)
Demo.SUBSETS = {
	dark = { DarkHalo = true, DarkSmoke = true, TideBody = true },
	lines = { Rim = true, RimFine = true, Lat1 = true, Lat2 = true, Lat3 = true, Lat4 = true, Lat5 = true, SurfaceRing = true,
		SurfaceLine = true, SurfaceRipple = true, Swirl = true, DotArcs = true, DotRings = true },
	sparkle = { GlassBall = true, Motes = true, CoreDot = true, CoreStar = true, Glare = true },
	body = { DarkHalo = true, DarkSmoke = true, GlassFill = true, Haze = true, TideBody = true, TideGlow = true, Motes = true, Rim = true, RimFine = true,
		Lat1 = true, Lat2 = true, Lat3 = true, Lat4 = true, Lat5 = true, SurfaceRing = true, SurfaceLine = true,
		SurfaceRipple = true, Swirl = true, DotArcs = true, DotRings = true, GlassBall = true, CoreDot = true, CoreStar = true,
		Glare = true },
	rings = { Ring1 = true, Ring2 = true, Ring3 = true, OrangeRing = true, CoreDot = true },
	floor = { Floor = true, Stream1 = true, Stream2 = true, Stream3 = true, Stream4 = true, Stream5 = true, Stream6 = true },
}

----------------------------------------------------------------------------------------------------
-- running it
----------------------------------------------------------------------------------------------------

local function stage() return workspace:FindFirstChild("VFXDemoStage") end
local function floatCF(): CFrame
	local s = stage()
	local m = s and s:FindFirstChild("Marks") and s.Marks:FindFirstChild("Float")
	if m then return CFrame.new(m.Position) end
	return CFrame.new(0, 6, -14)
end
Demo.floatCF = floatCF

local function lerp(a, b, t) return a + (b - a) * t end
local function clamp01(x) return math.clamp(x, 0, 1) end
local function smooth(x) x = clamp01(x) return x * x * (3 - 2 * x) end
local function backOut(u)
	local s = 2.2
	u = clamp01(u) - 1
	return 1 + u * u * ((s + 1) * u + s)
end
local function band(c) return 1 + (c >= THRESH[1] - 1e-6 and 1 or 0) + (c >= THRESH[2] - 1e-6 and 1 or 0) end
local function poolRadius(c)
	if c <= 0.5 then return lerp(3.5, 6, c / 0.5) end
	return lerp(6, 9, (c - 0.5) / 0.5)
end

local live = {} -- every handle that still owns instances
local current = nil -- the orb a game would talk to (Demo.setCharge / surge / dismiss)

-- (LIFECYCLE 2) [one-shot handle] = the orb that fired it, from the spawn until the clone is back in the pool.  A
-- one-shot outlives its orb (the release plays after the orb is gone), so the set lives here, not on the orb.
local shots = {}

local function spawnAt(name: string, cf: CFrame, h, weld: boolean?)
	local tpl = effectsFolder():FindFirstChild(Demo.KEY .. name)
	if not tpl or h.manual then return nil end
	local hh = Kit.spawn(tpl, cf, { quality = h.quality, speed = h.speed, weldTo = weld and h.rootPart or nil,
		onDone = function(one) shots[one] = nil end })
	shots[hh] = h
	return hh
end

-- hard end of the one-shots of one orb (owner) or of every orb (nil): back in the pool when this returns
local function clearShots(owner)
	for hh, o in pairs(shots) do
		if owner == nil or o == owner then
			pcall(hh.Cancel, hh, true)
			shots[hh] = nil
		end
	end
end

local LIT = { colour = ColorSequence.new(Kit.color("#8fe6ff")), bright = 2.8 }
local UNLIT = { colour = ColorSequence.new(Kit.color("#3d8dff")), bright = 2.0 }

function Demo.start(opts)
	opts = opts or {}
	if not preloaded and not opts.manual then task.spawn(Demo.preload) end
	local quality = math.clamp(opts.quality or Kit.quality, 1, 3)
	local speed = math.clamp(opts.speed or 1, 0.01, 1)
	local inst = Demo.build():Clone()
	local keep = opts.only and Demo.SUBSETS[opts.only]
	inst.Parent = opts.parent or Kit.container()
	local rootPart = inst.PrimaryPart

	local h = {
		instance = inst, rootPart = rootPart, quality = quality, speed = speed, manual = opts.manual == true,
		charge = clamp01(opts.charge or 0), stopped = false, dismissing = nil, cf = opts.cf or floatCF(),
	}
	local cs = opts.summon == false and h.charge or 0 -- the shown (smoothed) charge
	local t = opts.summon == false and 2 or 0 -- local time (review speed applied)
	local tidePop = opts.summon == false and 1 or 0

	-- collect layers; a layer above this quality, or outside the isolation subset, is switched off for good
	local function on(d): boolean
		local tier = d:GetAttribute("DTier")
		if tier and tier > quality then return false end
		if keep and not keep[d.Name] then
			local car = d:FindFirstAncestorWhichIsA("BasePart")
			if not (car and keep[car.Name]) then return false end
		end
		return true
	end
	local E, B, L = {}, {}, {}
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			d.Enabled = false
			d.TimeScale = speed
			E[d.Name] = { e = d, on = on(d), size = d.Size, rate = d.Rate, lastK = nil }
		elseif d:IsA("Beam") then
			d.Enabled = false
			B[d.Name] = { b = d, on = on(d), w0 = d.Width0, w1 = d.Width1, ts = d.TextureSpeed, br = d.Brightness, k = 0 }
			d.TextureSpeed = d.TextureSpeed * speed
		elseif d:IsA("Trail") then
			d.Enabled = false
			B[d.Name .. d.Parent.Name] = { b = d, on = on(d) }
		elseif d:IsA("Light") then
			d.Brightness = 0
			L[d.Name] = { l = d, on = on(d) }
		end
	end
	local floorPart = inst:FindFirstChild("Floor")
	local speckBox = inst:FindFirstChild("SpeckBox")
	local glassBall = inst:FindFirstChild("GlassBall")
	local spirals = {}
	for i = 1, 3 do
		local s = inst:FindFirstChild("Spiral" .. i)
		local tr = s and s:FindFirstChild("SpiralTrail")
		if s and tr and on(tr) then table.insert(spirals, { part = s, trail = tr, th0 = (i - 1) * 2.094 + 0.4, y0 = ({ 2.2, -1.6, 0.4 })[i] }) end
	end
	local streams = {}
	for i = 1, 6 do
		local b = B["Stream" .. i]
		if b and b.on then
			table.insert(streams, { b = b, i = i, a0 = b.b.Attachment0, a1 = b.b.Attachment1, k = 0 })
			b.b.Width0, b.b.Width1 = 0, 0
		end
	end
	local arcs = {}
	for i = 1, 3 do
		local b = B["Arc" .. i]
		if b and b.on then
			table.insert(arcs, { b = b, i = i, a0 = b.b.Attachment0, a1 = b.b.Attachment1, next = 0.3 * i, live = 0 })
		end
	end
	local lats = {}
	for i, la in ipairs(LATS) do
		lats[i] = { att = rootPart:FindFirstChild("LatAt" .. i), y = la.y * R_SHELL, lit = nil, k = -1 }
	end

	-- rings of light (four quarter-circle beams on a carrier each)
	local function collectRing(name)
		local car = inst:FindFirstChild(name)
		if not car then return nil end
		local rr = { name = name, car = car, atts = {}, beams = {}, r = -1, shown = false, bead = car:FindFirstChild("Bead") }
		for k = 1, 4 do
			rr.atts[k] = car:FindFirstChild("Q" .. k)
			for _, n in ipairs({ "Glow", "Line" }) do
				local b = B[name .. n .. k]
				if b and b.on then
					table.insert(rr.beams, b)
					b.b.Enabled = false
				end
			end
		end
		if #rr.beams == 0 then return nil end
		return rr
	end
	local ringR = { collectRing("Ring1"), collectRing("Ring2"), collectRing("Ring3") }
	local orangeR = collectRing("OrangeRing")
	local tideAtt = rootPart:FindFirstChild("Tide")
	local surfAtt = rootPart:FindFirstChild("Surface")

	local emitterRate -- (defined below)
	local function setRing(rr, cf: CFrame, radius: number, wk: number, bright: number)
		if not rr then return end
		if wk <= 0.003 or radius < 0.05 then
			if rr.shown then
				rr.shown = false
				for _, b in ipairs(rr.beams) do b.b.Enabled = false end
			end
			emitterRate(rr.name .. "Bead", 0)
			return
		end
		rr.car.CFrame = cf
		if math.abs(rr.r - radius) > 0.003 then
			rr.r = radius
			for k = 1, 4 do
				local phi = (k - 1) * math.pi / 2
				local pos = Vector3.new(math.cos(phi) * radius, 0, math.sin(phi) * radius)
				rr.atts[k].CFrame = CFrame.fromMatrix(pos, Vector3.new(-math.sin(phi), 0, math.cos(phi)), Vector3.yAxis)
			end
			for _, b in ipairs(rr.beams) do
				b.b.CurveSize0 = KAPPA * radius
				b.b.CurveSize1 = KAPPA * radius
			end
			if rr.bead then rr.bead.Position = Vector3.new(0, 0, radius) end
		end
		for _, b in ipairs(rr.beams) do
			b.b.Width0 = b.w0 * wk
			b.b.Width1 = b.w1 * wk
			b.b.Brightness = b.br * bright
			if not rr.shown then b.b.Enabled = true end
		end
		rr.shown = true
		emitterRate(rr.name .. "Bead", 26 * wk)
	end

	-- state
	local ringOn = { 0, 0, 0 }
	local ringSpin = { 0, 0, 0 }
	local orangeOn, orangeSpin = 0, 0
	local tideA, poolA = 0, 0
	local boost, flare, clampK = 0, 0, 0
	local lash = nil
	local lashSide = 1
	local fullTimer = 2.4
	local shedTimer = 0
	local slosh = Vector3.zero
	local lastBase = h.cf.Position
	local vel = Vector3.zero
	local floorY = h.cf.Position.Y - 6
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local rng = Random.new()
	local conns = {}
	local done = false
	h.age = 0

	local function cleanup()
		if done then return end
		done = true
		for _, c in ipairs(conns) do c:Disconnect() end
		table.clear(conns)
		live[h] = nil
		if current == h then current = nil end
		inst:Destroy()
	end
	h.cleanup = cleanup

	function emitterRate(name, rate)
		local x = E[name]
		if not x or not x.on then return end
		rate *= Kit.tierScale[quality]
		local want = rate > 0.001 and not done
		if x.e.Enabled ~= want then x.e.Enabled = want end
		if want and math.abs(x.e.Rate - rate) > 0.03 * rate then x.e.Rate = rate end
	end
	local function emitterSize(name, k)
		local x = E[name]
		if not x or not x.on then return end
		if x.lastK and math.abs(x.lastK - k) < 0.02 * k then return end
		x.lastK = k
		local kps = {}
		for i, kp in ipairs(x.size.Keypoints) do kps[i] = NumberSequenceKeypoint.new(kp.Time, kp.Value * k, kp.Envelope * k) end
		x.e.Size = NumberSequence.new(kps)
	end
	local function emit(name, n)
		local x = E[name]
		if x and x.on and not h.manual then x.e:Emit(math.max(1, math.floor(n * Kit.tierScale[quality] + 0.5))) end
	end

	-- a random point on a sphere of radius r (local to O); bias: below the equator less often
	local function spherePoint(r)
		local y = rng:NextNumber(-0.75, 0.95)
		local th = rng:NextNumber(0, math.pi * 2)
		local s = math.sqrt(1 - y * y)
		return Vector3.new(math.cos(th) * s, y, math.sin(th) * s) * r
	end

	local function step(dt: number)
		if done then return end
		if not inst.Parent or not rootPart.Parent then cleanup() return end
		dt = math.min(dt, 0.1) * speed
		t += dt
		h.age = t
		local target = h.charge
		cs += (target - cs) * (1 - math.exp(-dt / 0.2))
		if math.abs(target - cs) < 1e-3 then cs = target end
		h.shown = cs

		-- base pivot, hover bob (two unrelated sines), slosh from the carried motion
		local base = h.cf
		local bv = (base.Position - lastBase) / math.max(dt, 1 / 240)
		lastBase = base.Position
		local newVel = vel:Lerp(bv, clamp01(dt * 8))
		local acc = (newVel - vel) / math.max(dt, 1 / 240)
		vel = newVel
		local want = Vector3.new(-acc.X, 0, -acc.Z) * 0.018 - Vector3.new(vel.X, 0, vel.Z) * 0.02
		if want.Magnitude > 0.35 then want = want.Unit * 0.35 end
		slosh = slosh:Lerp(want, clamp01(dt * 5))
		local bob = 0.14 * math.sin(t * 2.31) + 0.07 * math.sin(t * 1.37 + 1.1)
		local O = base * CFrame.new(0, bob, 0)
		rootPart.CFrame = O

		-- floor under the orb (re-found every frame)
		local ignore = { inst, Kit.container() }
		local st = stage()
		if st then
			for _, n in ipairs({ "Caster", "Target" }) do
				local r = st:FindFirstChild(n)
				if r then table.insert(ignore, r) end
			end
		end
		params.FilterDescendantsInstances = ignore
		local hit = workspace:Raycast(base.Position, Vector3.new(0, -60, 0), params)
		floorY = hit and hit.Position.Y or (base.Position.Y - 6)
		local floorCF = CFrame.new(base.Position.X, floorY, base.Position.Z)
		if floorPart then floorPart.CFrame = floorCF end
		if speckBox then speckBox.CFrame = O end
		if glassBall then glassBall.CFrame = O end

		-- phases: summon pop, dismiss (released: the dip, then the hit frame; cancelled: drain and fold)
		local dis = h.dismissing
		local td = dis and (t - dis.t0) or 0
		local pop = smooth((t - 0.46) / 0.05) * backOut((t - 0.46) / 0.3) -- 0 -> 1.08 -> 1 from 0.46 to 0.76 s
		if opts.summon == false then pop = 1 end
		local shellK, tideK = pop, 1
		tidePop = math.min(1, tidePop + dt / 0.45 * (t > 0.55 and 1 or 0))
		local fill = cs * smooth(tidePop)
		local ringK, ringH, ringDrop, ringSpinMul = 1, 1, 0, 1
		local coreOn = t > 0.4
		local thin, lightK, poolK = 1, 1, 1 -- sparkle rates, light, floor seal (the release dip pulls all three down)
		if dis then
			if dis.cancelled then
				local u = clamp01(td / 0.5)
				fill = fill * (1 - smooth(td / 0.35)) -- the tide drains out of the bottom
				shellK = shellK * (1 - smooth((td - 0.22) / 0.33))
				tideK = 1 - smooth((td - 0.25) / 0.3)
				ringK = 1 - 0.45 * smooth(u)
				ringH = 1 - u
				ringDrop = 2.0 * u * u
				ringSpinMul = 1 - u
				coreOn = td < 0.15
				thin = 1 - smooth(td / 0.2)
				poolK = 1 - smooth(td / 0.4)
				lightK = poolK
			else
				-- the dip: everything draws in toward the core for RELEASE_HIT seconds, then is gone on the hit frame
				local u = clamp01(td / RELEASE_HIT)
				local s = smooth(u)
				ringK = 1 - 0.42 * s
				ringSpinMul = 1 + 5 * u * u
				shellK = shellK * (1 - 0.4 * s)
				tideK = 1 - 0.4 * s
				thin = 1 - s
				lightK = 1 - 0.8 * s
				poolK = 1 - 0.7 * s
				if not dis.fired and td >= RELEASE_HIT then
					dis.fired = true
					-- the hit frame: the driver removes the orb and the one-shot starts in the same frame
					for _, x in pairs(E) do
						x.e.Enabled = false
						x.e:Clear()
					end
					for _, b in pairs(B) do b.b.Enabled = false end
					for _, l in pairs(L) do l.l.Brightness = 0 end
					local hh = spawnAt("-RELEASE", O, h, false)
					local fl = hh and hh.instance:FindFirstChild("Floor", true)
					if fl then fl.WorldPosition = Vector3.new(O.Position.X, floorY + 0.12, O.Position.Z) end
					cleanup()
					return
				end
			end
		end

		-- ring targets (by the shown charge), lock-on ease
		local n = band(cs)
		for i = 1, 3 do
			local wantOn = (t > 0.5 + 0.07 * i and i <= n) and 1 or 0
			if opts.summon == false and i <= n and t <= 2 then wantOn = 1 end
			ringOn[i] += (wantOn - ringOn[i]) * clamp01(dt / 0.3)
			if math.abs(wantOn - ringOn[i]) < 0.005 then ringOn[i] = wantOn end
		end
		local oWant = (cs >= 0.985 and target >= 0.98 and not (dis and dis.cancelled)) and 1 or 0
		orangeOn += (oWant - orangeOn) * clamp01(dt / 0.3)
		if math.abs(oWant - orangeOn) < 0.005 then orangeOn = oWant end

		boost *= math.exp(-dt / 0.55)
		flare *= math.exp(-dt / 0.3)
		clampK *= math.exp(-dt / 0.35)

		local sh = math.max(shellK * (1 + 0.035 * flare), 0.01)
		local glassOn = shellK > 0.05

		------------------------------------------------ the tide (tilted by the slosh, turning slowly)
		tideA += dt * math.rad(17 + 10 * cs)
		local tiltAxis = Vector3.new(slosh.Z, 0, -slosh.X)
		local tilt = CFrame.identity
		if tiltAxis.Magnitude > 1e-4 then tilt = CFrame.fromAxisAngle(tiltAxis.Unit, tiltAxis.Magnitude) end
		local Rt = R_TIDE * tideK * sh
		local level = -R_SHELL * sh -- the waterline's height above the centre (studs)
		if fill <= 0.002 or Rt < 0.05 or not tideAtt or not surfAtt or not glassOn then
			emitterRate("TideBody", 0) emitterRate("TideGlow", 0) emitterRate("SurfaceRing", 0) emitterRate("SurfaceRipple", 0)
			emitterRate("SurfaceLine", 0) emitterRate("Motes", 0)
		else
			local d = 2 * Rt * fill
			level = -Rt + d
			local a = math.sqrt(math.max(Rt * Rt - level * level, 0))
			local rb = math.max(d / 2, 0.72 * a)
			tideAtt.CFrame = tilt * CFrame.new(0, -Rt + math.min(rb, d / 2 + 0.25 * rb), 0)
			surfAtt.CFrame = tilt * CFrame.new(0, level, 0) * CFrame.Angles(0, tideA, 0)
			emitterRate("TideBody", 3) emitterRate("TideGlow", 3)
			emitterSize("TideBody", rb / R_TIDE) emitterSize("TideGlow", rb / R_TIDE)
			emitterRate("Motes", (14 + 30 * cs) * thin)
			local showSurf = a > 0.4 and fill < 0.96
			local ak = math.max(a, 0.1) / R_TIDE
			emitterRate("SurfaceRing", showSurf and 3 or 0) emitterRate("SurfaceRipple", showSurf and 3 * thin or 0)
			emitterRate("SurfaceLine", showSurf and 3 or 0)
			emitterSize("SurfaceLine", ak) emitterSize("SurfaceRing", ak) emitterSize("SurfaceRipple", ak)
		end

		------------------------------------------------ the glass: rim, latitude lines (lit under the waterline)
		emitterRate("Rim", glassOn and 2.2 or 0)
		emitterSize("Rim", sh)
		emitterRate("RimFine", glassOn and 2 or 0)
		emitterSize("RimFine", sh)
		for i, la in ipairs(lats) do
			local name = "Lat" .. i
			local x = E[name]
			if x and x.on then
				emitterRate(name, glassOn and 2 or 0)
				emitterSize(name, sh)
				if la.att and math.abs(la.k - sh) > 0.01 then
					la.k = sh
					la.att.Position = Vector3.new(0, la.y * sh, 0)
				end
				local lit = la.y * sh <= level + 0.2
				if lit ~= la.lit then
					la.lit = lit
					local look = lit and LIT or UNLIT
					x.e.Color = look.colour
					x.e.Brightness = look.bright
				end
			end
		end
		emitterRate("DarkHalo", glassOn and 3 or 0)
		emitterSize("DarkHalo", sh)
		emitterRate("DarkSmoke", glassOn and 3 or 0)
		emitterRate("GlassFill", glassOn and 2 or 0)
		emitterRate("Haze", glassOn and 2 or 0)
		emitterSize("Haze", sh)
		emitterSize("GlassFill", sh)
		emitterSize("DarkSmoke", sh)
		emitterRate("Twinkle", (glassOn and coreOn) and (22 + 34 * cs) * thin or 0)
		emitterRate("Glint", (glassOn and coreOn) and (4 + 6 * cs) * (1 + 2 * flare) * thin or 0)

		------------------------------------------------ gyro rings
		for i, rg in ipairs(RINGS) do
			local o = ringOn[i]
			if o <= 0.002 then
				setRing(ringR[i], O, 0, 0, 1)
			else
				local lock = (1 - o) ^ 2
				ringSpin[i] += dt * math.rad(rg.spin * (1 + boost * 2.2 + 5 * lock) * ringSpinMul)
				local prec = math.rad(rg.ph * 57.3 + rg.prec * t * (1 + boost * 0.6))
				local tl = math.rad(rg.tilt + rg.nut * math.sin(t * rg.nhz * 2 * math.pi + rg.ph))
				local r = rg.r * (1 + 0.4 * lock) * ringK
				local cf = O * CFrame.new(0, -ringDrop, 0) * CFrame.Angles(0, prec, 0) * CFrame.Angles(tl, 0, 0) * CFrame.Angles(0, ringSpin[i], 0)
				setRing(ringR[i], cf, r, o * ringH, 1 + 0.8 * boost)
			end
		end
		-- the orange release ring (full only): drops in from above, clamps and flares on each surge
		if orangeOn <= 0.002 then
			setRing(orangeR, O, 0, 0, 1)
		else
			orangeSpin += dt * math.rad(ORANGE.spin * (1 + boost) * ringSpinMul)
			local lock = (1 - orangeOn) ^ 2
			local r = ORANGE.r * (1 + 0.25 * lock) * (1 - 0.09 * clampK) * ringK
			-- tilted 13 degrees on a slow precession: a level ring seen from eye height is a bar through the core (rev 1 still)
			local cf = O * CFrame.new(0, 1.2 * lock, 0) * CFrame.Angles(0, t * 0.35, 0) * CFrame.Angles(math.rad(13), 0, 0) * CFrame.Angles(0, orangeSpin, 0)
			setRing(orangeR, cf, r, orangeOn * 1.2 * (1 + 0.6 * clampK), 1.0 + 1.4 * clampK)
		end

		------------------------------------------------ core: the same size at every charge (only the surge flares it)
		local breathe = 1 + 0.07 * math.sin(t * 2.7) + 0.04 * math.sin(t * 4.3 + 1.1)
		local coreEnd = 1
		if dis then coreEnd = dis.cancelled and (1 - 0.85 * smooth(td / 0.3)) or (1 - 0.35 * smooth(td / RELEASE_HIT)) end
		local coreK = (0.92 + 0.08 * cs) * breathe * (1 + 0.7 * flare) * coreEnd
		emitterRate("CoreDot", coreOn and 7 * (1 + flare) or 0)
		emitterSize("CoreDot", coreK)
		emitterRate("CoreStar", coreOn and 3 or 0)
		emitterSize("CoreStar", coreK)
		emitterRate("DotArcs", coreOn and (4 + 6 * cs) * (1 + flare) * thin or 0)
		emitterRate("DotRings", coreOn and (4 + 6 * cs) * (1 + flare) * thin or 0)
		emitterRate("Swirl", coreOn and (4 + 8 * cs) * (1 + boost) or 0)
		emitterSize("Swirl", sh)
		emitterRate("Glare", (coreOn and not dis) and (2 * orangeOn + 2.5 * flare) or 0)

		------------------------------------------------ floor: seal, light, ripples
		local alive = not dis and t > 0.45
		local pr = poolRadius(cs) * poolK * smooth((t - 0.45) / 0.5)
		poolA += dt * math.rad(16 + 14 * cs) * (1 + boost)
		local pk = math.max(pr, 0.05) / 6
		local poolOn = pr > 0.3
		emitterSize("FloorShade", pk) emitterSize("FloorRim", pk) emitterSize("FloorSwirl", pk)
		emitterRate("FloorShade", poolOn and 1.3 or 0)
		emitterRate("FloorRim", poolOn and 3 or 0)
		emitterRate("FloorSwirl", poolOn and (2.5 + 2.5 * cs) * (1 + boost) or 0)
		local light = L.PoolLight
		if light and light.on then
			light.l.Range = math.max(pr * 1.05 + 1, 0.1)
			light.l.Brightness = poolOn and (0.2 + 0.15 * cs + 0.5 * flare) * lightK or 0
		end
		emitterRate("FloorRipple", (alive or (dis and not dis.cancelled)) and (1.2 + 1.6 * cs) * (dis and 2.5 or 1) or 0)
		emitterSize("FloorRipple", poolRadius(cs) / 6)
		emitterRate("Specks", alive and (4 + 14 * cs) or ((dis and not dis.cancelled) and 40 or 0))

		------------------------------------------------ intake streams (2 / 4 / 6), swept round the seal
		local nS = ({ 2, 4, 6 })[n]
		for k, s in ipairs(streams) do
			local wantS = ((alive or (dis and not dis.cancelled)) and k <= nS) and 1 or 0
			s.k += (wantS - s.k) * clamp01(dt / 0.35)
			if s.k < 0.01 then
				if s.b.b.Enabled then s.b.b.Enabled = false end
			else
				if not s.b.b.Enabled then s.b.b.Enabled = true end
				local th = (s.i - 1) * math.pi / 3 + (s.i % 2 == 0 and 0.35 or 0) + t * math.rad(11 + 6 * cs)
				local rr = math.max(pr * 0.92, 1)
				local p0 = Vector3.new(math.cos(th) * rr, 0.08, math.sin(th) * rr)
				-- floor end: its X axis points up (the beam rises); orb end: X along the swirl
				s.a0.CFrame = CFrame.lookAt(p0, p0 + Vector3.new(-math.sin(th), 0, math.cos(th))) * CFrame.Angles(0, 0, math.pi / 2)
				local th1 = th + 0.9
				local p1 = Vector3.new(math.cos(th1) * 1.2, -R_SHELL * 0.93 * sh, math.sin(th1) * 1.2)
				s.a1.CFrame = CFrame.lookAt(p1, p1 + Vector3.new(-math.sin(th1), 0, math.cos(th1)))
				s.b.b.CurveSize0 = 0.35 * (base.Position.Y - floorY)
				s.b.b.CurveSize1 = 1.6
				s.b.b.Width0 = s.b.w0 * s.k
				s.b.b.Width1 = s.b.w1 * s.k
			end
		end

		------------------------------------------------ crawling arcs (1 / 2 / 3, faster when fuller)
		local nA = alive and n or 0
		for k, a in ipairs(arcs) do
			if a.live > 0 then
				a.live -= dt
				if a.live <= 0 or k > nA then
					a.b.b.Enabled = false
					a.live = 0
					a.next = t + rng:NextNumber(lerp(0.9, 0.12, cs), lerp(1.8, 0.45, cs))
				else
					-- crawl: the far end walks over the shell
					local p = a.a1.Position + a.dir * dt * 9
					a.a1.Position = p.Unit * 3.3
					if rng:NextNumber() < dt * 18 then a.b.b.CurveSize0 = rng:NextNumber(-1.2, 1.2) end
				end
			elseif k <= nA and t >= a.next then
				local p0 = spherePoint(3.25)
				local p1 = spherePoint(3.25)
				if (p1 - p0).Magnitude < 2.2 or (p1 - p0).Magnitude > 4.4 then p1 = (p0 + spherePoint(1.8)).Unit * 3.25 end
				a.a0.CFrame = CFrame.lookAt(p0, p0 * 2)
				a.a1.CFrame = CFrame.lookAt(p1, p1 * 2)
				a.dir = (p1 - p0).Unit:Cross(p1.Unit)
				a.b.b.CurveSize0 = rng:NextNumber(-1, 1)
				a.b.b.CurveSize1 = rng:NextNumber(-1, 1)
				a.b.b.Enabled = true
				a.live = rng:NextNumber(0.1, 0.24)
			end
		end

		------------------------------------------------ the surge lash: snaps out in 0.07 s, hits, thins over 0.38 s
		if lash then
			local tl = t - lash.t0
			local b, bc, bg = B.Lash, B.LashCore, B.LashGlow
			if tl >= 0.45 or not b or dis then
				if b then b.b.Enabled = false end
				if bc then bc.b.Enabled = false end
				if bg then bg.b.Enabled = false end
				lash = nil
			else
				local reach = clamp01(tl / 0.07)
				b.b.Attachment1.Position = lash.from:Lerp(lash.to, reach)
				local u = clamp01((tl - 0.07) / 0.38)
				for _, x in ipairs({ b, bc, bg }) do
					if x and x.on then
						x.b.Width0 = x.w0 * (1 - u * u)
						x.b.Width1 = x.w1 * (1 - u)
					end
				end
				if rng:NextNumber() < dt * 22 then
					local c0, c1 = rng:NextNumber(-2.2, 2.2), rng:NextNumber(-2.2, 2.2)
					b.b.CurveSize0, b.b.CurveSize1 = c0, c1
					if bc then bc.b.CurveSize0, bc.b.CurveSize1 = c0, c1 end
					if bg then bg.b.CurveSize0, bg.b.CurveSize1 = c0, c1 end
				end
				if not lash.hit and reach >= 1 then
					lash.hit = true
					spawnAt("-LASHHIT", O * CFrame.new(lash.to), h, false)
				end
			end
		end

		------------------------------------------------ at full: irregular surges, sparks shed off the orange ring
		if orangeOn > 0.9 and not dis and not h.stopped then
			fullTimer -= dt
			if fullTimer <= 0 then
				fullTimer = rng:NextNumber(2.0, 3.2)
				h:Surge()
			end
			shedTimer -= dt
			if shedTimer <= 0 then
				shedTimer = rng:NextNumber(0.08, 0.22)
				local att = rootPart:FindFirstChild("Shed")
				if att then
					local th = rng:NextNumber(0, math.pi * 2)
					att.Position = Vector3.new(math.cos(th) * ORANGE.r, 0, math.sin(th) * ORANGE.r)
					emit("OrangeShed", 2)
				end
			end
		end

		------------------------------------------------ summon spirals (0 .. 0.48 s)
		for _, s in ipairs(spirals) do
			local u = t / 0.48
			if u < 1 and not dis then
				local r = 7 * (1 - u) ^ 1.2 + 0.15
				local th = s.th0 + 2.6 * math.pi * u ^ 0.8
				s.part.CFrame = O * CFrame.new(math.cos(th) * r, s.y0 * (1 - u), math.sin(th) * r)
				if not s.trail.Enabled and u > 0.02 then s.trail.Enabled = true end
			elseif s.trail.Enabled then
				s.trail.Enabled = false
				s.part.CFrame = O
			end
		end

		------------------------------------------------ end of a cancelled dismiss
		if dis and dis.cancelled and td >= dis.len then
			for _, x in pairs(E) do x.e.Enabled = false end
			cleanup()
		end
	end
	h.Step = function(self, dt) step(dt) end

	function h.SetCharge(self, x: number)
		x = clamp01(x)
		local old = self.charge
		self.charge = x
		if self.dismissing or self.stopped then return end
		for _, thr in ipairs(THRESH) do
			if old < thr - 1e-6 and x >= thr - 1e-6 then
				self:Surge()
				break
			end
		end
	end
	-- opts.dir: a world direction for the lash (default: across the local camera's view, alternating sides, so the
	-- lash is seen side-on by whoever looks; every client picks its own)
	function h.Surge(self, o)
		if self.dismissing or self.stopped or done or t < 0.7 then return end
		boost = 1
		flare = 1
		clampK = orangeOn > 0.5 and 1 or 0
		spawnAt("-SURGE", rootPart.CFrame, self, true)
		local b = B.Lash
		if b and b.on then
			local dir = o and o.dir
			if not dir then
				local cam = workspace.CurrentCamera
				local flatV = Vector3.new(0, 0, 1)
				if cam then
					local v = cam.CFrame.Position - rootPart.Position
					v = Vector3.new(v.X, 0, v.Z)
					if v.Magnitude > 1 then flatV = v.Unit end
				end
				lashSide = -lashSide
				local side = flatV:Cross(Vector3.yAxis) * lashSide
				local dirH = (side + flatV * rng:NextNumber(-0.15, 0.3)).Unit
				local pitch = math.rad(rng:NextNumber(-6, 26))
				dir = dirH * math.cos(pitch) + Vector3.yAxis * math.sin(pitch)
			end
			dir = rootPart.CFrame:VectorToObjectSpace(dir.Unit)
			local len = rng:NextNumber(7, 8.5) -- inside the channel range (9)
			local endP = dir * len
			local minY = floorY + 0.6 - rootPart.Position.Y
			if endP.Y < minY then endP = Vector3.new(endP.X, minY, endP.Z) end
			local from = dir * R_SHELL
			b.b.Attachment0.CFrame = CFrame.lookAt(from, from * 2)
			b.b.Attachment1.CFrame = CFrame.new(from)
			for _, x in ipairs({ b, B.LashCore, B.LashGlow }) do
				if x and x.on then
					x.b.Width0, x.b.Width1 = x.w0, x.w1
					x.b.Enabled = true
				end
			end
			lash = { t0 = t, from = from, to = endP, hit = false }
		end
	end
	function h.MoveTo(self, cf: CFrame)
		self.cf = cf
	end
	-- the two ends: released (the default) and cancelled
	function h.Dismiss(self, o)
		if self.dismissing or done then return end
		o = o or {}
		local cancelled = o.cancelled == true
		self.dismissing = { t0 = t, cancelled = cancelled, len = cancelled and 0.62 or (RELEASE_HIT + 0.1) }
		self.stopped = true
		if current == self then current = nil end
		if cancelled then
			local hh = spawnAt("-CANCEL", rootPart.CFrame, self, false)
			-- the splash lands on the floor under the orb
			local sp = hh and hh.instance:FindFirstChild("Floor", true)
			if sp then sp.WorldPosition = Vector3.new(rootPart.Position.X, floorY + 0.15, rootPart.Position.Z) end
		else
			emit("DipRing", 1) -- the inhale; the release itself is spawned by the driver on the hit frame
		end
	end
	-- Stop(): the orb ends by itself (released at full charge, else cancelled); what it fired plays out.
	-- Stop(true): everything of this orb is gone when the call returns: the orb and (LIFECYCLE 2) every one-shot it has
	-- fired, also the release or cancel burst of an orb that has already left.
	function h.Stop(self, hard: boolean?)
		if hard then
			self.stopped = true
			clearShots(self)
			cleanup()
			return
		end
		self:Dismiss({ cancelled = self.charge < 0.999 })
	end

	-- destroyed from outside: everything goes at once
	table.insert(conns, inst.AncestryChanged:Connect(function()
		if not inst:IsDescendantOf(game) then
			h.stopped = true
			clearShots(h)
			cleanup()
		end
	end))
	live[h] = true
	current = h
	step(0) -- places the root first: the summon one-shot is welded to it where it stands
	if not h.manual then
		local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
		table.insert(conns, signal:Connect(step))
		if opts.summon ~= false then spawnAt("-SUMMON", h.cf, h, true) end
	end
	return h
end

function Demo.setCharge(x: number) if current then current:SetCharge(x) end end
function Demo.surge(o) if current then current:Surge(o) end end
function Demo.dismiss(o) if current then current:Dismiss(o) end end
function Demo.current() return current end

----------------------------------------------------------------------------------------------------
-- stage helpers (demo and review)
----------------------------------------------------------------------------------------------------

-- the stage's Target stands under Marks.Float: while an orb runs it stands beside it instead (runtime only)
local function target() local s = stage() return s and s:FindFirstChild("Target") end
function Demo.standBeside(offset: Vector3?)
	local r = target()
	if not r then return end
	if not r:GetAttribute("D4Home") then r:SetAttribute("D4Home", r:GetPivot()) end
	local home = r:GetAttribute("D4Home")
	r:PivotTo(home + (offset or Vector3.new(8.5, 0, 0)))
end
function Demo.restoreTarget()
	local r = target()
	if r and r:GetAttribute("D4Home") then
		r:PivotTo(r:GetAttribute("D4Home"))
		r:SetAttribute("D4Home", nil)
	end
end

-- carry the current orb: a line out and back or a circle; returns a stop function
local carrying = nil
function Demo.carry(opts)
	opts = opts or {}
	if carrying then carrying() end
	local h = opts.handle or current
	if not h then return function() end end
	local home = h.cf
	local tt = 0
	local conn
	conn = RunService.Heartbeat:Connect(function(dt)
		tt += dt
		local cf
		if opts.line then
			local a, b = opts.line.from, opts.line.to
			local len = (b - a).Magnitude
			local s = (tt * (opts.speed or 8)) % (2 * len)
			local p = s < len and a:Lerp(b, s / len) or b:Lerp(a, (s - len) / len)
			cf = CFrame.new(p)
		else
			local r = opts.radius or 7
			local ang = tt * (opts.speed or 8) / r
			cf = home * CFrame.new(math.cos(ang) * r - r, 0, math.sin(ang) * r)
		end
		h:MoveTo(cf)
	end)
	local function stop()
		if conn then conn:Disconnect() conn = nil end
		if h and not h.dismissing then h:MoveTo(home) end
		if carrying == stop then carrying = nil end
	end
	carrying = stop
	return stop
end

function Demo.play(opts)
	opts = opts or {}
	if current and not current.dismissing then
		local h = current
		h:Dismiss({ cancelled = opts.cancelled })
		return { duration = 1.9, Cancel = function(_, hard) if hard then h:Stop(true) end end }
	end
	Demo.standBeside()
	local h = Demo.start({ charge = opts.charge or 0.5, quality = opts.quality, speed = opts.speed })
	return { duration = math.huge, orb = h, Cancel = function(_, hard) h:Stop(hard) end }
end

function Demo.reset()
	if carrying then carrying() end
	local list = {}
	for h in pairs(live) do table.insert(list, h) end
	for _, h in ipairs(list) do pcall(h.Stop, h, true) end
	table.clear(live)
	clearShots(nil) -- (LIFECYCLE 2) also the one-shots of orbs that have already left (a release still playing)
	current = nil
	Demo.restoreTarget()
	Kit.resetFeel()
end

function Demo.liveCount()
	local n = 0
	for _ in pairs(live) do n += 1 end
	return n
end

--[[ Demo.estimate(quality?, charge?) -> table      (LIFECYCLE 2)  The steady-state cost of the main orb.
	Kit.estimate(the DEMO-ORB template) answers 0 with "skipped 94" at every quality: own() gives each of its 94 layers
	Tier 9, so that Kit.play / Kit.loop never fire them (the driver in Demo.start does), and Kit.estimate leaves out a
	layer whose Tier is above the quality.  The template also holds no steady numbers to count: the driver sets most
	rates and widths from the charge.  So this runs the driver: an orb started steady in manual mode (no one-shots, no
	frame connection), stepped 2 s, read and removed inside this call; nothing of it is rendered.
	Fields as Kit.estimate: emitters / beams / trails / lights = the layers that are on at this quality and charge,
	peakParticles = sum of Rate x Lifetime.Max over those emitters, screenArea = particles x peak size ^ 2, textures;
	`off` = layers that are switched off.  Not in it: the small bursts the driver emits (dip ring, orange sparks) and
	the surge's lash.  The one-shots (-SUMMON, -SURGE, -LASHHIT, -RELEASE, -CANCEL) are ordinary templates:
	Kit.estimate(template, quality) counts them. ]]
function Demo.estimate(quality: number?, charge: number?)
	local q = math.clamp(quality or 3, 1, 3)
	local hadLive = workspace:FindFirstChild("VFXKit_Live") ~= nil
	local keepCurrent = current
	local h = Demo.start({ manual = true, summon = false, quality = q, charge = charge or 1 })
	current = keepCurrent
	for _ = 1, 120 do h:Step(1 / 60) end
	local r = { emitters = 0, beams = 0, trails = 0, lights = 0, meshes = 0, decals = 0, textures = 0, peakParticles = 0,
		burstParticles = 0, screenArea = 0, maxLifetime = 0, off = 0, quality = q, charge = h.charge }
	local tex = {}
	for _, d in ipairs(h.instance:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			if d.Enabled and d.Rate > 0 then
				local n = d.Rate * d.Lifetime.Max
				local peak = 0
				for _, kp in ipairs(d.Size.Keypoints) do peak = math.max(peak, kp.Value + kp.Envelope) end
				r.emitters += 1
				r.peakParticles += n
				r.screenArea += n * peak * peak
				r.maxLifetime = math.max(r.maxLifetime, d.Lifetime.Max)
				tex[d.Texture] = true
			else
				r.off += 1
			end
		elseif d:IsA("Beam") or d:IsA("Trail") then
			if d.Enabled then
				if d:IsA("Beam") then r.beams += 1 else r.trails += 1 end
				tex[d.Texture] = true
			else
				r.off += 1
			end
		elseif d:IsA("Light") then
			if d.Brightness > 0 then r.lights += 1 else r.off += 1 end
		end
	end
	for _ in pairs(tex) do r.textures += 1 end
	r.peakParticles = math.floor(r.peakParticles + 0.5)
	r.screenArea = math.floor(r.screenArea + 0.5)
	h:Stop(true)
	current = keepCurrent
	if not hadLive and not RunService:IsRunning() then
		local f = workspace:FindFirstChild("VFXKit_Live")
		if f and #f:GetChildren() == 0 then f:Destroy() end
	end
	return r
end

Demo.capture = {
	centre = function() return floatCF().Position end,
	radius = 6,
	duration = 3,
}

return Demo
