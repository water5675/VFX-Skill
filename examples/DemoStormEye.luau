--!nonstrict
--[[
	StormEye: a big domain aura, a living cyclone round the wearer (no text anywhere in the picture).

	Brief (from the client, 2026-12-07): "create a great high quality big aura like the one in studio. ... I want it like that
	size, but be unique on how it will look" and "be creative and unique, it should look very cool".
	Size and quality bar: Carnage in the reference place (a second test place): fog about 50 x 73 studs and 27 tall round one R6
	figure, floor rings to about 40 studs, orbiters 40 studs out, a 60-stud red light. Its look is flat discs, fog
	curtains and falling sparks in one red.

	Ours (own composition, place textures, the skill's craft rules):
	  1. The wall really turns. Storm cloud, wind gusts, rocks and dust are emitted LOCKED to four ring carriers that
	     this module spins round the wearer every frame, so every particle orbits while it rises. Radius 17 at the foot
	     to 26 at the lip (a funnel), each level on its own period (4.1 / 4.8 / 5.8 / 6.8 s).
	  2. Twelve spiral wind ribbons: Beams drawn as rising arcs of the funnel (Bezier control = 4/3 tan(span/4) x
	     |dp/da|), each on its own spinning carrier, white heads shedding glints; four dark ink ribbons behind them.
	  3. Lightning crawls through the wall (drawn bolt strips, shape re-rolled every frame, a dark ink bolt behind)
	     and strikes the foot of the wall now and then: flash, floor ring, sparks, dust, the light jumps.
	  4. The eye: the wearer wrapped in wisps, arcs and sparks under a cyan rim; a light column from the crown into
	     the sky; rings climbing from the feet up the column.
	  5. The floor is a moving seal: a see-through storm shadow, spiral arms turning at three speeds with dark
	     partners, rings sucked inward from the wall to the eye, dust rolling round the foot of the wall, wind lines
	     spiralling in. Rocks float up and orbit.
	  6. Start: an inhale (dust and needles rush inward, a ring closes), the ignition flash at 0.55 s, the wall rises
	     level by level to 1.15 s, ribbons open one by one, the crown at 1.3 s. Stop: the wall collapses into the
	     eye, a last flash, a ring and dust blow out, the rocks fall.
	Palette: ice-white cores, cyan, azure, cobalt; deep indigo and ink as the dark partners (LE -1.6, 2-3 copies
	alive, never stacked into a hole).

	API (client):
		StormEye.start(character | BasePart, opts) -> handle { Stop(self, hard?) }
			opts: quality 1-3, speed (playback rate for review, 0.25 = quarter speed), levitate (studs, demo rigs only)
		StormEye.demo(opts)   clone of VFXDemoStage.Caster at DEMO_AT with the aura on it -> handle, rig
		StormEye.shot(name)   review cameras: "wide", "low", "high", "close", "side"
		StormEye.reset()
]]

local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local VS = RS:WaitForChild("VFXSkill")
local Kit = require(VS:WaitForChild("VFXKit"))
local A = require(VS:WaitForChild("VFXAssets"))

local M = {}
M.KEY = "StormEye"
M.VERSION = "se5d"
M.BOLT_SEGS = 5
-- the Tempest Heart (se4): heart height, chain segments, tendrils, and the hexagram links (hexagon, then the star)
M.CORE_H = 15
M.CON_SEGS = 3
M.TEND_SEGS = 6
M.TEND_N = 6
-- the storm's eye (se5): height (where the column ends), half width, lid heights, lid curve handles, lid bolt segments
M.EYE_H = 46
M.EYE_W = 14
M.EYE_UP = 6.2
M.EYE_LO = 5.2
M.EYE_C1 = 8.5
M.EYE_C2 = 6
M.LID_SEGS = 8
M.LINKS = {}
for i = 1, 6 do table.insert(M.LINKS, { i, i % 6 + 1 }) end
for i = 1, 6 do table.insert(M.LINKS, { i, (i + 1) % 6 + 1 }) end
M.DEMO_AT = Vector3.new(0, 0, 210)

----------------------------------------------------------------------------------------------------
-- textures: the reference place's catalogue first (references/reference-textures.md); own kit textures only for
-- shapes the catalogue lacks (drawn bolts, the ink bolt, lit rock chunks, crawling arcs)
----------------------------------------------------------------------------------------------------
local TX = {
	smoke = 7216852031, -- textured dark smoke puff (R6-AURA, ORB, CARNAGE)
	swirlSmoke = 7451746284, -- bright swirled smoke puff
	cloud = 8187308218, -- single white cloud puff
	swoosh = 13743483729, -- 4x4 white swoosh frames
	swooshSmall = 91804963265247, -- 4x4 small diagonal swooshes
	spindle = 106048361727685, -- thin pointed spindle with a bright core
	dot = 8030760338, -- small bright dot
	sparkle = 89272816038619, -- 4x4 four-point sparkles
	glint = 73245886600206, -- four-point glint
	glowSoft = 16879789169, -- round soft blob
	glowCore = 12386378844, -- small bright dot with soft halo
	crescent = 12104767407, -- large crescent streak (CARNAGE, Model)
	ringSwirl = 139071870446239, -- thin swirling ring
	ringArcs = 14850595833, -- broken thin ring arcs (line at 0.88 of the half-width)
	ringBeaded = 13463779259, -- beaded ring with four spikes
	ringFringe = 12402897209, -- soft ring with radial fringe
	ringCrisp = 133650067075481, -- crisp ring with ragged outer fringe
	starburst = 16892247104, -- spiky starburst ring
	dust = 15828867903, -- 4x4 faint dust puffs
	wisp = 13013256540, -- 4x4 white wispy puffs
	stripRibbon = 125283151882051, -- twisting white ribbon strip
	stripSmoke = 6045867277, -- vertical smoke strip
	stripStrands = 1246346065, -- bright braided strands
	stripRagged = 16892471050, -- tall ragged-edged band
	stripSoft = 16892512753, -- soft vertical band
	stripThin = 1849531275, -- thin vertical streak
	energyV = A.T.energy_strip_v, -- own: flowing energy streaks with a bright core line, along a beam
	rocks = A.T.debris_chunks_4x4, -- own: 16 lit angular rock chunks
	bolt = A.T.lightning_strip_v, -- own: tileable bolt along a beam
	inkBolt = A.T.ink_bolt_a, -- own: black ink bolt stroke
	arcs = A.T.energy_arc_4x4, -- own: 16 short crawling arcs
	swirlRing4 = 73249515680342, -- 4x4 swirling ring frames (Model)
	swirlRingSmall4 = 92158933214414, -- 4x4 small swirl ring frames (Model)
	dotRing4 = 110017652984281, -- 4x4 small dotted ring frames (Auras, Carnage, Love)
	ringThin = 15269685466, -- thin broken ring (Model)
}
M.TX = TX

local P = {
	white = "#f2fdff", ice = "#bdf6ff", cyan = "#4fe0ff", azure = "#2a95ff", cobalt = "#2f5fe8",
	indigo = "#3a2bb0", deep = "#211a6a", deeper = "#140f45", ink = "#0a0724",
	dust = "#c3cde8", dustDeep = "#6a78a8", rock = "#8b96c2",
}
M.P = P

-- geometry (studs, relative to the floor point under the wearer)
local R0, SLOPE = 17.2, 0.31
local function rAt(h) return R0 + SLOPE * h end
local COL_BASE, COL_TOP = 6.4, 44.5
local LEVELS = {
	{ h = 0.6, w = 1.55, at = 0.62 },
	{ h = 7.6, w = 1.31, at = 0.80 },
	{ h = 14.6, w = 1.09, at = 0.97 },
	{ h = 21.6, w = 0.92, at = 1.14 },
}
local CROWN_H = 27.2

----------------------------------------------------------------------------------------------------
-- build helpers
----------------------------------------------------------------------------------------------------
local function disc(parent, name, h, r, thick)
	return Kit.carrier(parent, name, CFrame.new(0, h, 0), Vector3.new(r * 2, thick or 0.4, r * 2))
end

local function spin(part, w, a0)
	part:SetAttribute("SpinW", w)
	part:SetAttribute("SpinA0", a0 or 0)
	return part
end

local function loopE(parent, s)
	s.Loop = true
	if s.Locked == nil then s.Locked = true end
	return Kit.emitter(parent, s)
end

local function flatS(s) -- a sprite lying on the floor plane of its carrier
	s.Orientation = "VelocityPerpendicular"
	s.Speed = s.Speed or 0.01
	s.Direction = s.Direction or "Top"
	if s.Locked == nil then s.Locked = true end
	return s
end

local function manual(s) -- fired by this module with :Emit, never by the cue player
	s.Tier = 9
	s.Locked = s.Locked == true
	return s
end

-- a point of the funnel at angle a (radians, measured the way CFrame.Angles(0, a, 0) turns +X) and height h
local function helixP(a, h, dr)
	local r = rAt(h) + (dr or 0)
	return Vector3.new(r * math.cos(a), h, -r * math.sin(a))
end
local function helixT(a, h, dhda, dr) -- d(point)/da along a rising arc
	local r = rAt(h) + (dr or 0)
	local drda = SLOPE * dhda
	return Vector3.new(drda * math.cos(a) - r * math.sin(a), dhda, -drda * math.sin(a) - r * math.cos(a))
end
local function axisCF(pos, xdir)
	local x = xdir.Unit
	local y = Vector3.yAxis - x * x.Y
	if y.Magnitude < 1e-3 then y = Vector3.zAxis end
	return CFrame.fromMatrix(pos, x, y.Unit)
end
-- an attachment whose +Y (emitter Direction "Top") points along dir
local function aimCF(pos, dir)
	local y = dir.Unit
	local x = y:Cross(Vector3.yAxis)
	if x.Magnitude < 1e-3 then x = Vector3.xAxis end
	return CFrame.fromMatrix(pos, x.Unit, y)
end

----------------------------------------------------------------------------------------------------
-- the template
----------------------------------------------------------------------------------------------------
function M.build()
	local fx = Kit.root(M.KEY, CFrame.identity)
	fx:SetAttribute("StormEyeVersion", M.VERSION)

	------------------------------------------------------------------ FLOOR (fixed)
	local floor = Kit.carrier(fx, "Floor", CFrame.new(0, 0.08, 0), Vector3.new(4, 0.2, 4))
	-- see-through storm shadow: 2-3 copies alive, never a hole
	loopE(floor, flatS({ Name = "Shade", Texture = TX.smoke, Delay = 0.0, Tier = 1, Rate = 1.1, Life = { 2.2, 2.6 },
		Rotation = { -180, 180 }, RotSpeed = { -12, 12 },
		Size = { { 0, 24 }, { 0.3, 29 }, { 1, 31 } }, Transparency = { { 0, 1 }, { 0.3, 0.42 }, { 0.7, 0.42 }, { 1, 1 } },
		Color = { { 0, "#1c1658" }, { 1, "#0e0a30" } }, LE = -1.6, Brightness = 2, ZOffset = -0.05 }))
	loopE(floor, flatS({ Name = "Pool", Texture = TX.glowSoft, Delay = 0.55, Tier = 1, Rate = 1, Life = { 2, 2.4 },
		Size = { { 0, 11 }, { 1, 12.5 } }, Transparency = { { 0, 1 }, { 0.3, 0.55 }, { 0.7, 0.55 }, { 1, 1 } },
		Color = P.cyan, LE = 1, Brightness = 1.4, ZOffset = -0.04 }))
	-- spiral arms: three speeds, three sizes; dark partners a step behind and a little larger
	local arms = {
		{ "ArmInner", 7, { 250, 310 }, 5, { 0.6, 0.8 }, 4.2, 1, 0.6 },
		{ "ArmMid", 13.5, { 135, 165 }, 4, { 0.9, 1.2 }, 3, 1, 0.65 },
		{ "ArmOuter", 21, { 68, 88 }, 3, { 1.3, 1.6 }, 2.2, 2, 0.7 },
	}
	for i, a in ipairs(arms) do
		loopE(floor, flatS({ Name = a[1], Texture = TX.crescent, Delay = a[8], Tier = a[7], Rate = a[4], Life = a[5],
			Rotation = { -180, 180 }, RotSpeed = a[3],
			Size = { { 0, a[2] * 0.82 }, { 0.5, a[2] }, { 1, a[2] * 1.06 } },
			Transparency = { { 0, 1 }, { 0.25, 0.22 }, { 0.7, 0.45 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.35, P.ice }, { 0.7, P.cyan }, { 1, P.azure } }, LE = 1, Brightness = a[6],
			ZOffset = 0.01 + i * 0.004 }))
		loopE(floor, flatS({ Name = a[1] .. "Ink", Texture = TX.crescent, Delay = a[8], Tier = a[7], Rate = a[4] * 0.6,
			Life = a[5], Rotation = { -180, 180 }, RotSpeed = a[3],
			Size = { { 0, a[2] * 0.88 }, { 0.5, a[2] * 1.07 }, { 1, a[2] * 1.12 } },
			Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.7, 0.55 }, { 1, 1 } },
			Color = P.deeper, LE = 0, Brightness = 0.7, ZOffset = -0.01 + i * 0.002 }))
	end
	-- rings sucked inward from the wall into the eye (the storm breathes in)
	loopE(floor, flatS({ Name = "InRing", Texture = TX.ringSwirl, Delay = 0.05, Tier = 1, Rate = 0.85, Life = 1.5,
		RotSpeed = { 50, 70 }, Size = { { 0, 21 }, { 1, 1.5 } },
		Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 0.85, 0.2 }, { 1, 1 } },
		Color = { { 0, P.azure }, { 0.6, P.cyan }, { 1, P.white } }, LE = 1, Brightness = 2.6, ZOffset = 0.03 }))
	-- the foot of the wall: broken ring arcs turning both ways
	loopE(floor, flatS({ Name = "FootRing", Texture = TX.ringArcs, Delay = 0.8, Tier = 1, Rate = 0.7, Life = { 2.3, 2.6 },
		RotSpeed = { 30, 40 }, Size = { { 0, R0 / 0.88 * 0.97 }, { 1, R0 / 0.88 * 1.03 } },
		Transparency = { { 0, 1 }, { 0.25, 0.25 }, { 0.75, 0.25 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2.2, ZOffset = 0.035 }))
	loopE(floor, flatS({ Name = "MidRing", Texture = TX.ringArcs, Delay = 0.9, Tier = 2, Rate = 0.6, Life = { 2.6, 3 },
		RotSpeed = { -55, -45 }, Size = { { 0, 11.5 / 0.88 }, { 1, 12 / 0.88 } },
		Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.75, 0.35 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 2.4, ZOffset = 0.04 }))
	loopE(floor, flatS({ Name = "EyeRing", Texture = TX.ringBeaded, Delay = 0.6, Tier = 1, Rate = 1.2, Life = { 1.4, 1.7 },
		RotSpeed = { 80, 100 }, Size = { { 0, 5.6 }, { 1, 6.4 } },
		Transparency = { { 0, 1 }, { 0.2, 0.15 }, { 0.8, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 3.4, ZOffset = 0.05 }))

	------------------------------------------------------------------ FLOOR (turning): rolling dust, wind lines
	local fspin = spin(disc(fx, "FloorSpin", 0.25, R0 + 0.8, 0.2), 1.6, 0.4)
	loopE(fspin, { Name = "FootDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot", Delay = 0.6, Tier = 1,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.3, Direction = "Top",
		Rate = 20, Life = { 1.1, 1.7 }, Speed = { 0.8, 2.6 }, Accel = Vector3.new(0, 0.8, 0), Drag = 0.6, Spread = 25,
		Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
		Size = { { 0, 2.2 }, { 0.5, 4.2 }, { 1, 5.4 } }, Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.7, 0.62 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1, ZOffset = -0.4 })
	for j = 0, 7 do
		local a = j * math.pi / 4 + 0.3
		local r = 10 + (j % 3) * 2.6
		local pos = Vector3.new(r * math.cos(a), 0.1, -r * math.sin(a))
		local tang = Vector3.new(-math.sin(a), 0, -math.cos(a))
		local radial = Vector3.new(math.cos(a), 0, -math.sin(a))
		local at = Kit.attachment(fspin, "Line" .. j, aimCF(pos, tang - radial * 0.45))
		Kit.emitter(at, { Name = "FloorLine", Texture = TX.spindle, Orientation = "VelocityParallel", Loop = true,
			Delay = 0.7, Tier = j % 2 == 0 and 1 or 2, Locked = true, Rate = 4, Life = { 0.2, 0.35 }, Speed = { 18, 28 },
			Drag = 2, Spread = 4, Size = { { 0, 0.12 }, { 0.3, 1.1 }, { 1, 0.15 } },
			Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } },
			LE = 1, Brightness = 6, ZOffset = 0.2 })
	end

	------------------------------------------------------------------ THE WALL (four turning levels)
	for i, L in ipairs(LEVELS) do
		local r = rAt(L.h)
		local k = 1 + 0.12 * (i - 1)
		local p = spin(disc(fx, "Wall" .. i, L.h, r), L.w, i * 1.7)
		-- dark storm body (mild, see-through: it frames the eye, it must not fill it)
		loopE(p, { Name = "Cloud", Texture = TX.smoke, Delay = L.at, Tier = 1,
			Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.14, Direction = "Top",
			Rate = i == 1 and 11 or 15, Life = { 1.8, 2.5 }, Speed = { 2.5, 6 }, Accel = Vector3.new(0, 2.5, 0),
			Drag = 0.4, Spread = 10, Rotation = { -180, 180 }, RotSpeed = { -22, 22 },
			Size = { { 0, 1.8 * k }, { 0.4, 3.6 * k }, { 1, 4.6 * k } },
			Transparency = { { 0, 1 }, { 0.2, 0.58 }, { 0.7, 0.7 }, { 1, 1 } },
			Color = { { 0, P.indigo }, { 0.5, P.deep }, { 1, P.deeper } }, LE = -1.3, Brightness = 2.4, ZOffset = -2 })
		-- the hue inside the storm: saturated cobalt at mild negative LE
		loopE(p, { Name = "Hue", Texture = TX.swirlSmoke, Delay = L.at + 0.05, Tier = 1,
			Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.16, Direction = "Top",
			Rate = 13, Life = { 0.9, 1.4 }, Speed = { 4, 8 }, Accel = Vector3.new(0, 3, 0), Drag = 0.5, Spread = 12,
			Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
			Size = { { 0, 1.4 * k }, { 0.4, 3 * k }, { 1, 3.6 * k } },
			Transparency = { { 0, 1 }, { 0.25, 0.5 }, { 0.7, 0.68 }, { 1, 1 } },
			Color = { { 0, P.azure }, { 0.5, P.cobalt }, { 1, P.indigo } }, LE = -1, Brightness = 6, ZOffset = -1.6 })
		-- wind gusts: white swoosh frames whipping round with the wall
		loopE(p, { Name = "Gust", Texture = TX.swoosh, Flipbook = "4x4", FlipMode = "OneShot", Delay = L.at + 0.04, Tier = 1,
			Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.08, Direction = "Top",
			Rate = 20, Life = { 0.28, 0.46 }, Speed = { 1, 4 }, Spread = 15, Rotation = { -25, 25 },
			Size = { { 0, 2.2 * k }, { 0.5, 3.9 * k }, { 1, 4.5 * k } },
			Transparency = { { 0, 0.25 }, { 0.6, 0.35 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.2 })
		loopE(p, { Name = "GustSmall", Texture = TX.swooshSmall, Flipbook = "4x4", FlipMode = "OneShot", Delay = L.at + 0.1,
			Tier = 2, Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.2, Direction = "Top",
			Rate = 18, Life = { 0.25, 0.4 }, Speed = { 2, 6 }, Spread = 20, Rotation = { -40, 40 },
			Size = { { 0, 1 }, { 0.5, 1.8 }, { 1, 2.1 } }, Transparency = { { 0, 0.2 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 5, ZOffset = 0.25 })
		-- rocks torn up and carried round (the foot and the first level only; they rise out of the funnel)
		if i <= 2 then
			loopE(p, { Name = "Rocks", Texture = TX.rocks, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 0, FlipRandomStart = true,
				Delay = L.at + 0.2, Tier = 1, Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.35, Direction = "Top",
				Rate = i == 1 and 9 or 5, Life = { 3, 4.4 }, Speed = { 2.5, 6 }, Accel = Vector3.new(0, 1.2, 0), Drag = 0.3,
				Spread = 14, Rotation = { -180, 180 }, RotSpeed = { -150, 150 },
				Size = { { 0, 0 }, { 0.08, 0.7, 0.35 }, { 0.85, 0.6, 0.3 }, { 1, 0 } }, Transparency = 0,
				Color = P.rock, LE = 0, Brightness = 1.3, ZOffset = 0.1 })
			loopE(p, { Name = "Grit", Texture = TX.dot, Delay = L.at + 0.15, Tier = 2,
				Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.35, Direction = "Top",
				Rate = 26, Life = { 1.4, 2.4 }, Speed = { 3, 8 }, Accel = Vector3.new(0, 1, 0), Spread = 18,
				Size = { { 0, 0.16 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 0.8, 0.2 }, { 1, 1 } },
				Color = P.ink, LE = 0, Brightness = 1, ZOffset = 0.1 })
		end
		-- wind needles leaving along the tangent (not locked: they fly straight off the turning wall)
		if i <= 3 then
			for j = 0, 5 do
				local a = j * math.pi / 3 + i * 0.5
				local pos = Vector3.new(r * math.cos(a), 1.5, -r * math.sin(a))
				local tang = Vector3.new(-math.sin(a), 0.22, -math.cos(a))
				local at = Kit.attachment(p, "Needle" .. j, aimCF(pos, tang))
				Kit.emitter(at, { Name = "Needle", Texture = TX.spindle, Orientation = "VelocityParallel", Loop = true,
					Delay = L.at + 0.1, Tier = i <= 2 and 1 or 2, Locked = true, Rate = 6, Life = { 0.18, 0.3 },
					Speed = { 20, 30 }, Drag = 2.5, Spread = 6, Size = { { 0, 0.15 }, { 0.3, 1.5 }, { 1, 0.2 } },
					Transparency = { { 0, 0.1 }, { 0.7, 0.25 }, { 1, 1 } },
					Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 7, ZOffset = 0.3 })
			end
		end
	end

	------------------------------------------------------------------ CROWN (the lip of the funnel)
	local crown = spin(disc(fx, "Crown", CROWN_H, rAt(CROWN_H) + 0.5, 0.4), 0.62, 2.2)
	loopE(crown, { Name = "CrownCloud", Texture = TX.smoke, Delay = 1.3, Tier = 1,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.1, Direction = "Top",
		Rate = 12, Life = { 2.2, 3 }, Speed = { 0.4, 1.6 }, Spread = 30, Rotation = { -180, 180 }, RotSpeed = { -15, 15 },
		Size = { { 0, 3 }, { 0.4, 5 }, { 1, 6 } }, Transparency = { { 0, 1 }, { 0.25, 0.58 }, { 0.7, 0.7 }, { 1, 1 } },
		Color = { { 0, P.indigo }, { 0.5, P.deep }, { 1, P.deeper } }, LE = -1.3, Brightness = 2.2, ZOffset = -2.2 })
	loopE(crown, { Name = "CrownHue", Texture = TX.swirlSmoke, Delay = 1.35, Tier = 1,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.12, Direction = "Top",
		Rate = 9, Life = { 1.2, 1.7 }, Speed = { 0.5, 2 }, Spread = 30, Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
		Size = { { 0, 2.2 }, { 0.4, 4 }, { 1, 4.8 } }, Transparency = { { 0, 1 }, { 0.25, 0.55 }, { 0.7, 0.7 }, { 1, 1 } },
		Color = { { 0, P.azure }, { 1, P.indigo } }, LE = -1, Brightness = 6, ZOffset = -1.8 })
	local crownC = Kit.attachment(crown, "CrownC", CFrame.new())
	loopE(crownC, flatS({ Name = "CrownRing", Texture = TX.ringSwirl, Delay = 1.3, Tier = 1, Rate = 0.5, Life = { 3, 3.4 },
		RotSpeed = { 18, 24 }, Size = { { 0, rAt(CROWN_H) / 0.85 * 0.97 }, { 1, rAt(CROWN_H) / 0.85 * 1.03 } },
		Transparency = { { 0, 1 }, { 0.25, 0.3 }, { 0.75, 0.3 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 1.8, ZOffset = 0.05 }))
	loopE(crown, { Name = "CrownGlint", Texture = TX.glint, Delay = 1.4, Tier = 2,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.05, Direction = "Top",
		Rate = 6, Life = { 0.18, 0.3 }, RotSpeed = { -200, 200 }, Size = { { 0, 1.6 }, { 1, 0.1 } },
		Transparency = 0, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 7, ZOffset = 0.3 })

	------------------------------------------------------------------ RIBBONS (spiral wind, Beams)
	local rnd = Random.new(20261207)
	local stripCycle = { TX.stripRibbon, TX.stripStrands, TX.stripRibbon, TX.stripRagged }
	for i = 1, 12 do
		local dark = i % 3 == 0
		local h0 = 1 + rnd:NextNumber() * 21
		local rise = 4 + rnd:NextNumber() * 5
		local span = math.rad(95 + rnd:NextNumber() * 65)
		local a0 = rnd:NextNumber() * math.pi * 2
		local dr = (rnd:NextNumber() - 0.5) * 3 + (dark and 0.8 or 0)
		local h1 = h0 + rise
		local a1 = a0 + span
		local dhda = rise / span
		local w = (dark and 1.3 or 1.75) + rnd:NextNumber() * 0.9
		local car = spin(Kit.carrier(fx, "Rib" .. i, CFrame.new(), Vector3.new(0.2, 0.2, 0.2)), w, 0)
		local t0 = helixT(a0, h0, dhda, dr)
		local t1 = helixT(a1, h1, dhda, dr)
		local att0 = Kit.attachment(car, "Tail", axisCF(helixP(a0, h0, dr), t0))
		local att1 = Kit.attachment(car, "Head", axisCF(helixP(a1, h1, dr), t1))
		local c = 4 / 3 * math.tan(span / 4)
		local at = 0.7 + (i - 1) * 0.06
		if dark then
			Kit.beam(car, att0, att1, { Name = "InkRibbon", Texture = TX.stripSmoke, TextureMode = "Wrap", TextureLength = 9,
				TextureSpeed = 2.2, Width0 = 2.8, Width1 = 4.2, Curve0 = c * t0.Magnitude, Curve1 = c * t1.Magnitude,
				Segments = 28, FaceCamera = true, Color = P.deeper,
				Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.6, 0.38 }, { 0.9, 0.45 }, { 1, 1 } },
				LE = 0, Brightness = 0.9, ZOffset = -0.8, Loop = true, Delay = at, WidthIn = 0.35, WidthOut = 0.3, Tier = 1 })
		else
			local tex = stripCycle[(i % #stripCycle) + 1]
			Kit.beam(car, att0, att1, { Name = "Ribbon", Texture = tex, TextureMode = "Wrap", TextureLength = 10,
				TextureSpeed = 3.5, Width0 = 0.35, Width1 = 2.4, Curve0 = c * t0.Magnitude, Curve1 = c * t1.Magnitude,
				Segments = 28, FaceCamera = true,
				Color = { { 0, P.azure }, { 0.5, P.cyan }, { 0.85, P.ice }, { 1, P.white } },
				Transparency = { { 0, 1 }, { 0.18, 0.55 }, { 0.6, 0.18 }, { 0.94, 0 }, { 1, 0.7 } },
				LE = 1, Brightness = 3.6, ZOffset = 0, Loop = true, Delay = at, WidthIn = 0.35, WidthOut = 0.3, Tier = 1 })
			Kit.beam(car, att0, att1, { Name = "RibbonCore", TextureMode = "Stretch", Width0 = 0.04, Width1 = 0.5,
				Curve0 = c * t0.Magnitude, Curve1 = c * t1.Magnitude, Segments = 28, FaceCamera = true,
				Color = { { 0, P.cyan }, { 0.6, P.ice }, { 1, P.white } },
				Transparency = { { 0, 1 }, { 0.4, 0.7 }, { 0.88, 0.05 }, { 1, 0.3 } },
				LE = 1, Brightness = 6, ZOffset = 0.05, Loop = true, Delay = at + 0.05, WidthIn = 0.3, WidthOut = 0.25, Tier = 2 })
			loopE(att1, { Name = "HeadGlint", Texture = TX.glint, Delay = at + 0.2, Tier = 1, Rate = 9, Life = { 0.15, 0.25 },
				RotSpeed = { -200, 200 }, Size = { { 0, 1.2 }, { 1, 0.1 } }, Transparency = 0,
				Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 7, ZOffset = 0.3 })
			loopE(att1, { Name = "HeadDust", Texture = TX.dot, Delay = at + 0.2, Tier = 2, Locked = false, Rate = 16,
				Life = { 0.5, 0.9 }, Speed = { 0.5, 2 }, Spread = 180, Drag = 1, Accel = Vector3.new(0, 2, 0),
				Size = { { 0, 0.15 }, { 0.5, 0.1 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
				Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 14, ZOffset = 0.3 })
		end
	end

	------------------------------------------------------------------ THE EYE: column, climbing rings, motes, rocks
	local col = Kit.carrier(fx, "Column", CFrame.new(), Vector3.new(0.2, 0.2, 0.2))
	local cb = Kit.attachment(col, "ColBase", CFrame.new(0, COL_BASE, 0))
	local ct = Kit.attachment(col, "ColTop", CFrame.new(0, COL_TOP, 0))
	local colT = { { 0, 1 }, { 0.04, 0.15 }, { 0.85, 0.2 }, { 1, 0.45 } }
	Kit.beam(col, cb, ct, { Name = "ColGlow", Texture = TX.stripSoft, TextureMode = "Stretch", Width = 8, Segments = 2,
		FaceCamera = true, Color = P.cyan, Transparency = { { 0, 1 }, { 0.05, 0.5 }, { 0.85, 0.55 }, { 1, 0.8 } },
		LE = 1, Brightness = 1.3, ZOffset = -0.5, Loop = true, Delay = 0.55, WidthIn = 0.12, WidthOut = 0.35, Tier = 1 })
	Kit.beam(col, cb, ct, { Name = "ColInk", Texture = TX.stripRagged, TextureMode = "Wrap", TextureLength = 18,
		TextureSpeed = 4, Width = 6.5, Segments = 2, FaceCamera = true, Color = P.deeper,
		Transparency = { { 0, 1 }, { 0.05, 0.55 }, { 0.85, 0.6 }, { 1, 0.85 } },
		LE = 0, Brightness = 0.8, ZOffset = -0.7, Loop = true, Delay = 0.58, WidthIn = 0.15, WidthOut = 0.35, Tier = 2 })
	Kit.beam(col, cb, ct, { Name = "ColBand", Texture = TX.stripRagged, TextureMode = "Wrap", TextureLength = 14,
		TextureSpeed = 7, Width = 4.2, Segments = 2, FaceCamera = true,
		Color = { { 0, P.ice }, { 0.3, P.cyan }, { 1, P.azure } }, Transparency = colT,
		LE = 1, Brightness = 2.2, ZOffset = -0.2, Loop = true, Delay = 0.55, WidthIn = 0.08, WidthOut = 0.3, Tier = 1 })
	Kit.beam(col, cb, ct, { Name = "ColCore", Texture = TX.stripThin, TextureMode = "Wrap", TextureLength = 22,
		TextureSpeed = 9, Width = 1.5, Segments = 2, FaceCamera = true,
		Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, Transparency = colT,
		LE = 1, Brightness = 4, ZOffset = 0, Loop = true, Delay = 0.55, WidthIn = 0.06, WidthOut = 0.25, Tier = 1 })
	local crownAt = Kit.attachment(col, "CrownAt", CFrame.new(0, COL_BASE + 0.4, 0))
	loopE(crownAt, { Name = "ColRoot", Texture = TX.glowCore, Delay = 0.6, Tier = 1, Rate = 8, Life = { 0.22, 0.32 },
		Size = { { 0, 2 }, { 0.5, 2.6 }, { 1, 2.2 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 5, ZOffset = 0.4 })
	loopE(crownAt, { Name = "ColStreak", Texture = TX.spindle, Orientation = "VelocityParallel", Delay = 0.6, Tier = 1,
		Locked = false, Shape = "Disc", ShapeStyle = "Volume", Direction = "Top", Rate = 34, Life = { 0.35, 0.6 },
		Speed = { 30, 52 }, Spread = 4, Size = { { 0, 0.2 }, { 0.25, 1.3 }, { 1, 0.3 } },
		Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } },
		LE = 1, Brightness = 9, ZOffset = 0.2 })
	-- rings that climb from the feet past the body into the sky
	local feet = Kit.attachment(col, "Feet", CFrame.new(0, 0.3, 0))
	loopE(feet, { Name = "Climb", Texture = TX.ringBeaded, Orientation = "VelocityPerpendicular", Delay = 0.65, Tier = 1,
		Locked = false, Direction = "Top", Rate = 1.5, Life = { 1.7, 2.1 }, Speed = { 24, 30 }, Drag = 0.25,
		RotSpeed = { 80, 120 }, Size = { { 0, 2.4 }, { 0.15, 3.4 }, { 1, 5.5 } },
		Transparency = { { 0, 1 }, { 0.08, 0.1 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 3.6, ZOffset = 0.3 })
	-- motes and floating rocks in the eye, on their own slow turn
	local motes = spin(disc(fx, "Motes", 0.4, 15, 0.4), 0.72, 0)
	loopE(motes, { Name = "Mote", Texture = TX.dot, Delay = 0.7, Tier = 1, Shape = "Disc", ShapeStyle = "Volume",
		Direction = "Top", Rate = 40, Life = { 2.2, 3.4 }, Speed = { 3, 7 }, Accel = Vector3.new(0, 1, 0), Spread = 10,
		Size = { { 0, 0.18 }, { 0.5, 0.13 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.2 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 16 })
	loopE(motes, { Name = "Twinkle", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "OneShot", Delay = 0.8, Tier = 2,
		Shape = "Disc", ShapeStyle = "Volume", Direction = "Top", Rate = 12, Life = { 0.5, 0.9 }, Speed = { 2, 9 },
		Spread = 10, Size = { { 0, 0 }, { 0.5, 0.6, 0.2 }, { 1, 0 } }, Transparency = 0,
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 11 })
	local inner = spin(disc(fx, "InnerRocks", 0.3, 11, 0.4), 0.55, 1.1)
	loopE(inner, { Name = "FloatRock", Texture = TX.rocks, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 0,
		FlipRandomStart = true, Delay = 0.9, Tier = 1, Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.55,
		Direction = "Top", Rate = 3, Life = { 4.5, 6 }, Speed = { 1.2, 2.6 }, Drag = 0.1, Spread = 6,
		Rotation = { -180, 180 }, RotSpeed = { -50, 50 },
		Size = { { 0, 0 }, { 0.1, 1.2, 0.5 }, { 0.85, 1.1, 0.4 }, { 1, 0 } }, Transparency = 0,
		Color = P.rock, LE = 0, Brightness = 1.3, ZOffset = 0.1 })
	loopE(inner, { Name = "RockGlow", Texture = TX.glowSoft, Delay = 0.95, Tier = 2, Shape = "Disc", ShapeStyle = "Surface",
		ShapePartial = 0.55, Direction = "Top", Rate = 2, Life = { 1.2, 1.6 }, Speed = { 1.2, 2.6 }, Spread = 6,
		Size = { { 0, 1 }, { 0.5, 2.4 }, { 1, 2.8 } }, Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 1, 1 } },
		Color = P.cyan, LE = 1, Brightness = 1.2, ZOffset = -0.3 })

	------------------------------------------------------------------ THE GYRE: four giant tilted rings round the storm
	-- each ring is a tilted carrier that precesses about the vertical (place() turns it, like a gyroscope); its sprites
	-- lie in its plane (VelocityPerpendicular, locked) and turn in that plane; the two inner rings also get a crisp Beam
	-- circle with light running round it. Centres high enough that the lowest point of every ring clears the floor.
	local GYRO = {
		{ r = 31, h = 21, tilt = 38, w = 0.85, a0 = 0.3, rot = { 70, 95 }, at = 1.0, beam = true, swirl = true },
		{ r = 26, h = 19, tilt = -42, w = -1.25, a0 = 2.1, rot = { -130, -100 }, at = 1.08, beam = true },
		{ r = 36, h = 22, tilt = 30, w = 0.55, a0 = 4.0, rot = { 40, 55 }, at = 1.16, swirl = true },
		{ r = 22, h = 17, tilt = 46, w = -1.7, a0 = 5.2, rot = { -190, -160 }, at = 1.22 },
	}
	for i, g in ipairs(GYRO) do
		local car = spin(Kit.carrier(fx, "Gyro" .. i, CFrame.new(0, g.h, 0) * CFrame.Angles(math.rad(g.tilt), 0, 0),
			Vector3.new(0.2, 0.2, 0.2)), g.w, g.a0)
		car:SetAttribute("GyroR", g.r)
		local s = g.r / 0.86
		-- the animated swirl only on the two widest rings (four of them washed the storm out to white)
		if g.swirl then
			loopE(car, flatS({ Name = "GyroSwirl", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 14,
				FlipRandomStart = true, Delay = g.at, Tier = 1, Rate = 2.5, Life = { 0.7, 0.9 }, Rotation = { -180, 180 },
				RotSpeed = g.rot, Size = { { 0, s * 0.96 }, { 1, s * 1.02 } },
				Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.7, 0.5 }, { 1, 1 } },
				Color = { { 0, P.ice }, { 0.4, P.cyan }, { 1, P.azure } }, LE = 1, Brightness = 2.2, ZOffset = 0.4 }))
		end
		loopE(car, flatS({ Name = "GyroLine", Texture = TX.ringThin, Delay = g.at + 0.05, Tier = 1, Rate = 3, Life = { 0.8, 1 },
			Rotation = { -180, 180 }, RotSpeed = { -g.rot[2] * 0.6, -g.rot[1] * 0.6 },
			Size = { { 0, s * 0.99 }, { 1, s * 1.01 } }, Transparency = { { 0, 1 }, { 0.2, 0.15 }, { 0.75, 0.25 }, { 1, 1 } },
			Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.45 }))
		loopE(car, flatS({ Name = "GyroInk", Texture = TX.ringSwirl, Delay = g.at, Tier = 1, Rate = 2, Life = { 0.9, 1.2 },
			Rotation = { -180, 180 }, RotSpeed = g.rot, Size = { { 0, s * 1.03 }, { 1, s * 1.07 } },
			Transparency = { { 0, 1 }, { 0.3, 0.28 }, { 0.7, 0.36 }, { 1, 1 } }, Color = P.deeper, LE = 0, Brightness = 1,
			ZOffset = 0.3 }))
		Kit.emitter(car, manual(flatS({ Name = "GyroFlare", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop",
			FlipFps = 20, Life = 0.35, Rotation = { -180, 180 }, RotSpeed = g.rot, Size = { { 0, s * 0.92 }, { 1, s * 1.08 } },
			Transparency = { { 0, 0.1 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.ice }, { 1, P.cyan } }, LE = 1,
			Brightness = 2.8, ZOffset = 0.5 })))
		if g.beam then
			local atts = {}
			for k = 0, 3 do
				local th = k * math.pi / 2
				atts[k] = Kit.attachment(car, "GyroA" .. k, axisCF(Vector3.new(g.r * math.cos(th), 0, -g.r * math.sin(th)),
					Vector3.new(-math.sin(th), 0, -math.cos(th))))
			end
			local c = 4 / 3 * math.tan(math.pi / 8) * g.r
			for k = 0, 3 do
				local b0, b1 = atts[k], atts[(k + 1) % 4]
				Kit.beam(car, b0, b1, { Name = "GyroBeam", Texture = TX.stripStrands, TextureMode = "Wrap", TextureLength = 12,
					TextureSpeed = g.w > 0 and 3 or -3, Width = 1.6, Curve0 = c, Curve1 = c, Segments = 18, FaceCamera = true,
					Color = { { 0, P.cyan }, { 1, P.azure } }, Transparency = 0.3, LE = 1, Brightness = 2.3, ZOffset = 0.35,
					Loop = true, Delay = g.at + 0.05 * k, WidthIn = 0.25, WidthOut = 0.3, Tier = 1 })
				Kit.beam(car, b0, b1, { Name = "GyroBeamCore", Texture = TX.stripThin, TextureMode = "Wrap", TextureLength = 11,
					TextureSpeed = g.w > 0 and 6 or -6, Width = 0.35, Curve0 = c, Curve1 = c, Segments = 18, FaceCamera = true,
					Color = P.white, Transparency = 0, LE = 1, Brightness = 4.5, ZOffset = 0.4,
					Loop = true, Delay = g.at + 0.05 * k, WidthIn = 0.25, WidthOut = 0.3, Tier = 2 })
			end
		end
	end

	------------------------------------------------------------------ THE SKY EYE: a vortex where the column meets the sky
	local SKY_H = 46
	local sky = spin(disc(fx, "SkyEye", SKY_H, 2, 0.2), 0.45, 0.8)
	local skyC = Kit.attachment(sky, "SkyC", CFrame.new())
	loopE(skyC, flatS({ Name = "SkyInk", Texture = TX.ringSwirl, Delay = 1.25, Tier = 1, Rate = 1.2, Life = { 2.2, 2.6 },
		RotSpeed = { 25, 35 }, Size = { { 0, 30 }, { 1, 34 } }, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = P.deep, LE = 0, Brightness = 1, ZOffset = -0.2 }))
	loopE(skyC, flatS({ Name = "SkySwirl", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10,
		FlipRandomStart = true, Delay = 1.3, Tier = 1, Rate = 2.5, Life = { 1.2, 1.5 }, Rotation = { -180, 180 },
		RotSpeed = { 40, 60 }, Size = { { 0, 26 }, { 1, 29 } }, Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.7, 0.5 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 0.5, P.cyan }, { 1, P.azure } }, LE = 1, Brightness = 2.4, ZOffset = 0.1 }))
	loopE(skyC, flatS({ Name = "SkyInner", Texture = TX.swirlRingSmall4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 14,
		FlipRandomStart = true, Delay = 1.35, Tier = 1, Rate = 3, Life = { 0.8, 1 }, Rotation = { -180, 180 },
		RotSpeed = { -120, -90 }, Size = { { 0, 14 }, { 1, 12 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 5, ZOffset = 0.15 }))
	loopE(skyC, flatS({ Name = "SkyDots", Texture = TX.dotRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12,
		FlipRandomStart = true, Delay = 1.4, Tier = 2, Rate = 1.5, Life = { 1.4, 1.8 }, RotSpeed = { 60, 80 },
		Size = { { 0, 36 }, { 1, 40 } }, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2.5, ZOffset = 0.05 }))
	loopE(skyC, { Name = "SkyGlow", Texture = TX.glowSoft, Delay = 1.3, Tier = 1, Rate = 2, Life = { 0.8, 1 },
		Size = { { 0, 10 }, { 1, 12 } }, Transparency = { { 0, 1 }, { 0.3, 0.4 }, { 1, 1 } }, Color = P.cyan, LE = 1,
		Brightness = 2, ZOffset = 0 })
	do
		local R = 24
		local atts = {}
		for k = 0, 3 do
			local th = k * math.pi / 2
			atts[k] = Kit.attachment(sky, "SkyA" .. k, axisCF(Vector3.new(R * math.cos(th), 0, -R * math.sin(th)),
				Vector3.new(-math.sin(th), 0, -math.cos(th))))
		end
		local c = 4 / 3 * math.tan(math.pi / 8) * R
		for k = 0, 3 do
			Kit.beam(sky, atts[k], atts[(k + 1) % 4], { Name = "SkyBeam", Texture = TX.stripStrands, TextureMode = "Wrap",
				TextureLength = 12, TextureSpeed = 4, Width = 1.8, Curve0 = c, Curve1 = c, Segments = 18, FaceCamera = true,
				Color = { { 0, P.ice }, { 1, P.cyan } }, Transparency = 0.2, LE = 1, Brightness = 3, ZOffset = 0.3,
				Loop = true, Delay = 1.3 + 0.04 * k, WidthIn = 0.25, WidthOut = 0.3, Tier = 1 })
		end
	end
	Kit.emitter(skyC, manual(flatS({ Name = "SkyPulse", Texture = TX.ringFringe, Life = 0.6, Size = { { 0, 12 }, { 1, 50 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 4, ZOffset = 0.2 })))

	------------------------------------------------------------------ THE STORM'S EYE (se5): an eye of light at the top of the beam
	-- a rig that the module turns toward the viewer every frame (yaw, and half the pitch): a dark storm cloud round the
	-- socket, two eyelids of light (Beam curves, pointed at the corners) with lightning crawling along them, a turning
	-- iris with a catchlight, a slit pupil with a glowing rim. The beam of the column feeds up into it. It squints on
	-- the inhale and opens wide on the surge (pupil flared); every beat throws lightning lashes off the upper lid.
	local EYE_H, EW, EA, C1, C2 = M.EYE_H, M.EYE_W, math.rad(40), M.EYE_C1, M.EYE_C2
	local eye = Kit.carrier(fx, "EyeRig", CFrame.new(0, EYE_H, 0), Vector3.new(EW * 2 + 2, 12, 1))
	eye:SetAttribute("Facing", true)
	-- the socket: dark storm cloud with lit edges
	loopE(eye, { Name = "EyeCloud", Texture = TX.smoke, Delay = 1.2, Tier = 1, Shape = "Box", ShapeStyle = "Volume",
		Rate = 14, Life = { 1.4, 1.9 }, Speed = { 0.5, 1.5 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -15, 15 },
		Size = { { 0, 6 }, { 0.5, 10 }, { 1, 11 } }, Transparency = { { 0, 1 }, { 0.25, 0.12 }, { 0.75, 0.22 }, { 1, 1 } },
		Color = { { 0, P.deeper }, { 1, P.ink } }, LE = -1.2, Brightness = 1, ZOffset = -4 })
	loopE(eye, { Name = "EyeCloudLit", Texture = TX.swirlSmoke, Delay = 1.25, Tier = 2, Shape = "Box", ShapeStyle = "Volume",
		Rate = 6, Life = { 1.2, 1.6 }, Speed = { 0.5, 1.5 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -20, 20 },
		Size = { { 0, 5 }, { 0.5, 8 }, { 1, 9 } }, Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 0.75, 0.7 }, { 1, 1 } },
		Color = { { 0, P.azure }, { 1, P.cobalt } }, LE = 0.5, Brightness = 1.6, ZOffset = -3.8 })
	-- the eyelids: each lid is two Beam halves meeting at a middle point the module moves (open / squint)
	local function lidAtt(name, pos, dir) return Kit.attachment(eye, name, axisCF(pos, dir)) end
	local ca, sa = math.cos(EA), math.sin(EA)
	local lids = {
		U = { lidAtt("LidUL", Vector3.new(-EW, 0, 0), Vector3.new(ca, sa, 0)), lidAtt("LidUM", Vector3.new(0, M.EYE_UP, 0), Vector3.xAxis),
			lidAtt("LidUR", Vector3.new(EW, 0, 0), Vector3.new(ca, -sa, 0)) },
		L = { lidAtt("LidLL", Vector3.new(-EW, 0, 0), Vector3.new(ca, -sa, 0)), lidAtt("LidLM", Vector3.new(0, -M.EYE_LO, 0), Vector3.xAxis),
			lidAtt("LidLR", Vector3.new(EW, 0, 0), Vector3.new(ca, sa, 0)) },
	}
	for lid, a in pairs(lids) do
		for half = 1, 2 do
			local a0, a1 = a[half], a[half + 1]
			local cv0, cv1 = half == 1 and C1 or C2, half == 1 and C2 or C1
			local function wd(full, tip) if half == 1 then return tip, full end return full, tip end
			-- stripSoft and stripThin light only the middle of a Beam's width (image X runs across it): se5c's lids, drawn
			-- at 3.8 / 1.9 / 0.75, showed as hairlines, so the widths are four times the look they give
			local g0, g1 = wd(15, 1.6)
			local s0, s1 = wd(3, 0.3)
			local k0, k1 = wd(4, 0.4)
			local tag = lid .. half
			local b1 = Kit.beam(eye, a0, a1, { Name = "LidGlow" .. tag, Texture = TX.stripSoft, TextureMode = "Stretch", Width0 = g0,
				Width1 = g1, Curve0 = cv0, Curve1 = cv1, Segments = 20, FaceCamera = true, Color = { { 0, P.cyan }, { 1, P.azure } },
				Transparency = 0.3, LE = 1, Brightness = 2.2, ZOffset = 0.2, Loop = true, Delay = 1.3, WidthIn = 0.3, WidthOut = 0.3, Tier = 1 })
			local b2 = Kit.beam(eye, a0, a1, { Name = "LidStrand" .. tag, Texture = TX.energyV, TextureMode = "Wrap",
				TextureLength = 8, TextureSpeed = half == 1 and 6 or -6, Width0 = s0, Width1 = s1, Curve0 = cv0, Curve1 = cv1,
				Segments = 20, FaceCamera = true, Color = { { 0, P.ice }, { 1, P.cyan } }, Transparency = 0.15, LE = 1,
				Brightness = 2.8, ZOffset = 0.25, Loop = true, Delay = 1.3, WidthIn = 0.3, WidthOut = 0.3, Tier = 1 })
			local b3 = Kit.beam(eye, a0, a1, { Name = "LidCore" .. tag, Texture = TX.stripThin, TextureMode = "Stretch", Width0 = k0,
				Width1 = k1, Curve0 = cv0, Curve1 = cv1, Segments = 20, FaceCamera = true, Color = P.white, Transparency = 0,
				LE = 1, Brightness = 6, ZOffset = 0.3, Loop = true, Delay = 1.3, WidthIn = 0.3, WidthOut = 0.3, Tier = 1 })
			for _, b in ipairs({ b1, b2, b3 }) do b:SetAttribute("Half", half) end
		end
	end
	-- the white of the eye: a soft lens of four Beams across the eye (widths set by the module with the lids)
	do
		local xs = { -EW, -EW / 2, 0, EW / 2, EW }
		local wf = { 0, 0.82, 1, 0.82, 0 }
		local sc = {}
		for k = 1, 5 do sc[k] = Kit.attachment(eye, "Sclera" .. k, CFrame.new(xs[k], 0, 0)) end
		for k = 1, 4 do
			local b = Kit.beam(eye, sc[k], sc[k + 1], { Name = "Sclera" .. k, Texture = TX.stripSoft, TextureMode = "Stretch",
				Width0 = wf[k] * 27, Width1 = wf[k + 1] * 27, Segments = 2, FaceCamera = true, Color = { { 0, P.ice }, { 1, P.azure } },
				Transparency = 0.5, LE = 1, Brightness = 1.1, ZOffset = -0.4, Loop = true, Delay = 1.4, WidthIn = 0.3, WidthOut = 0.3,
				Tier = 1 })
			b:SetAttribute("W0", wf[k])
			b:SetAttribute("W1", wf[k + 1])
		end
	end
	-- lightning crawling along each lid (module driven chains)
	for _, lid in ipairs({ "U", "L" }) do
		local pts = {}
		for k = 0, M.LID_SEGS do pts[k] = Kit.attachment(eye, "LidBolt" .. lid .. k, CFrame.new()) end
		for k = 1, M.LID_SEGS do
			Kit.beam(eye, pts[k - 1], pts[k], manual({ Name = "LidBoltGlow" .. lid .. k, Texture = TX.stripSoft, TextureMode = "Stretch",
				Width = 1.2, Segments = 2, FaceCamera = true, Color = P.cyan, Transparency = 0.45, LE = 1, Brightness = 2, ZOffset = 0.35 }))
			Kit.beam(eye, pts[k - 1], pts[k], manual({ Name = "LidBoltCore" .. lid .. k, Texture = TX.bolt, TextureMode = "Wrap",
				TextureLength = 3, Width = 0.3, Segments = 2, FaceCamera = true, Color = { { 0, P.ice }, { 0.5, P.white }, { 1, P.ice } },
				Transparency = 0, LE = 1, Brightness = 5, ZOffset = 0.4 }))
		end
	end
	-- the iris (billboards on a point the module moves a little: the eye glances about)
	local eyeC = Kit.attachment(eye, "EyeC", CFrame.new())
	loopE(eyeC, { Name = "IrisGlow", Texture = TX.glowSoft, Delay = 1.5, Tier = 1, Rate = 3, Life = { 0.7, 0.9 },
		Size = { { 0, 13 }, { 1, 14 } }, Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 1, 1 } }, Color = P.azure, LE = 1,
		Brightness = 1.2, ZOffset = -0.5 })
	loopE(eyeC, { Name = "IrisSwirl", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12,
		FlipRandomStart = true, Delay = 1.5, Tier = 1, Rate = 3, Life = { 0.8, 1 }, Rotation = { -180, 180 },
		RotSpeed = { 60, 90 }, Size = { { 0, 9.5 }, { 1, 10.3 } }, Transparency = { { 0, 1 }, { 0.25, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 0.45, P.cyan }, { 1, P.cobalt } }, LE = 1, Brightness = 2.6, ZOffset = 0 })
	loopE(eyeC, { Name = "IrisFiber", Texture = TX.starburst, Delay = 1.5, Tier = 1, Rate = 3, Life = { 0.6, 0.8 },
		Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Size = { { 0, 8.6 }, { 1, 9 } },
		Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1,
		Brightness = 2, ZOffset = 0.05 })
	loopE(eyeC, { Name = "IrisInner", Texture = TX.swirlRingSmall4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 16,
		FlipRandomStart = true, Delay = 1.55, Tier = 1, Rate = 4, Life = { 0.5, 0.7 }, Rotation = { -180, 180 },
		RotSpeed = { -170, -130 }, Size = { { 0, 6.5 }, { 1, 5.5 } }, Transparency = { { 0, 1 }, { 0.25, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 3.4, ZOffset = 0.1 })
	loopE(eyeC, { Name = "IrisRim", Texture = TX.ringCrisp, Delay = 1.55, Tier = 1, Rate = 3, Life = { 0.5, 0.7 },
		Rotation = { -180, 180 }, RotSpeed = { 40, 70 }, Size = { { 0, 10.6 }, { 1, 11 } },
		Transparency = { { 0, 1 }, { 0.25, 0.2 }, { 0.75, 0.3 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1,
		Brightness = 3, ZOffset = 0.15 })
	loopE(eyeC, { Name = "IrisDots", Texture = TX.dotRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12,
		FlipRandomStart = true, Delay = 1.6, Tier = 2, Rate = 1.5, Life = { 1, 1.3 }, RotSpeed = { -60, -40 },
		Size = { { 0, 12.5 }, { 1, 13 } }, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2, ZOffset = 0.12 })
	Kit.emitter(eyeC, manual({ Name = "IrisPulse", Texture = TX.ringFringe, Life = 0.4, Size = { { 0, 9 }, { 1, 22 } },
		Transparency = { { 0, 0.1 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.5 }))
	Kit.emitter(eyeC, manual({ Name = "EyeFlash", Texture = TX.glint, Life = 0.2, Rotation = { -10, 10 },
		Size = { { 0, 4 }, { 0.25, 36 }, { 1, 2 } }, Transparency = 0, Color = P.white, LE = 1, Brightness = 6, ZOffset = 1 }))
	Kit.emitter(eyeC, manual({ Name = "EyeShock", Texture = TX.ringFringe, Life = 0.5, Size = { { 0, 10 }, { 1, 64 } },
		Transparency = { { 0, 0 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3,
		ZOffset = 0.8 }))
	-- the slit pupil (dark, with a glowing rim) and a catchlight
	local pT = Kit.attachment(eye, "PupilT", CFrame.new(0, 3.9, 0))
	local pC = Kit.attachment(eye, "PupilC", CFrame.new())
	local pB = Kit.attachment(eye, "PupilB", CFrame.new(0, -3.9, 0))
	for half, pair in ipairs({ { pT, pC }, { pC, pB } }) do
		local w0r, w1r = 0.4, 3.4
		local w0d, w1d = 0.12, 2.1
		if half == 2 then
			w0r, w1r = w1r, w0r
			w0d, w1d = w1d, w0d
		end
		local r = Kit.beam(eye, pair[1], pair[2], { Name = "PupilRim" .. half, Texture = TX.stripSoft, TextureMode = "Stretch",
			Width0 = w0r, Width1 = w1r, Segments = 2, FaceCamera = true, Color = { { 0, P.ice }, { 1, P.cyan } }, Transparency = 0.1,
			LE = 1, Brightness = 3, ZOffset = 0.6, Loop = true, Delay = 1.6, WidthIn = 0.2, WidthOut = 0.2, Tier = 1 })
		local d = Kit.beam(eye, pair[1], pair[2], { Name = "PupilDark" .. half, Texture = TX.stripSoft, TextureMode = "Stretch",
			Width0 = w0d, Width1 = w1d, Segments = 2, FaceCamera = true, Color = P.ink, Transparency = 0, LE = 0, Brightness = 1,
			ZOffset = 0.7, Loop = true, Delay = 1.6, WidthIn = 0.2, WidthOut = 0.2, Tier = 1 })
		r:SetAttribute("Half", half)
		d:SetAttribute("Half", half)
	end
	local catch = Kit.attachment(eye, "Catch", CFrame.new(-1.7, 1.7, 0))
	loopE(catch, { Name = "Catchlight", Texture = TX.glowCore, Delay = 1.7, Tier = 1, Rate = 10, Life = { 0.15, 0.2 },
		Size = { { 0, 1.1 }, { 1, 1.3 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white, LE = 1, Brightness = 7, ZOffset = 0.9 })
	loopE(catch, { Name = "CatchGlint", Texture = TX.glint, Delay = 1.7, Tier = 2, Rate = 4, Life = { 0.3, 0.4 },
		Rotation = { -180, 180 }, Size = { { 0, 1.8 }, { 0.5, 2.6 }, { 1, 1.8 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 1 } },
		Color = P.white, LE = 1, Brightness = 4, ZOffset = 0.85 })

	------------------------------------------------------------------ THE WHIRLPOOL: ring waves sucked into the eye
	local vc = Kit.attachment(floor, "VortexC", CFrame.new(0, 0.05, 0))
	local VORTEX = { -- name, texture, flipbook, start size, end size, life, rate, rotspeed, brightness, zoffset
		{ "VortexSwirl", TX.swirlRing4, true, 42, 3, 1.7, 1.5, { 130, 170 }, 3.2, 0.06 },
		{ "VortexSmall", TX.swirlRingSmall4, true, 30, 2, 1.2, 2, { 220, 280 }, 3.6, 0.065 },
		{ "VortexDots", TX.dotRing4, true, 46, 5, 1.9, 1.2, { -95, -70 }, 2.4, 0.055 },
		{ "VortexThin", TX.ringThin, false, 40, 2.5, 1.5, 1.4, { 60, 90 }, 4, 0.07 },
	}
	for _, v in ipairs(VORTEX) do
		local e = { Name = v[1], Texture = v[2], Delay = 0.75, Tier = 1, Rate = v[7], Life = v[6], Rotation = { -180, 180 },
			RotSpeed = v[8], Size = { { 0, v[4] }, { 0.55, v[4] * 0.62 }, { 1, v[5] } },
			Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.8, 0.2 }, { 1, 1 } },
			Color = { { 0, P.azure }, { 0.5, P.cyan }, { 1, P.white } }, LE = 1, Brightness = v[9], ZOffset = v[10] }
		if v[3] then
			e.Flipbook = "4x4"
			e.FlipMode = "Loop"
			e.FlipFps = 14
			e.FlipRandomStart = true
		end
		loopE(vc, flatS(e))
	end
	loopE(vc, flatS({ Name = "VortexInk", Texture = TX.ringSwirl, Delay = 0.75, Tier = 2, Rate = 1.1, Life = 1.7,
		RotSpeed = { 100, 140 }, Size = { { 0, 44 }, { 0.55, 27 }, { 1, 3 } },
		Transparency = { { 0, 1 }, { 0.25, 0.5 }, { 0.8, 0.45 }, { 1, 1 } }, Color = P.deeper, LE = 0, Brightness = 0.8,
		ZOffset = 0.045 }))
	-- the heartbeat (module, every beat): a shock ring out, a crisp ring, a spinning swirl wave
	Kit.emitter(vc, manual(flatS({ Name = "PulseRing", Texture = TX.ringFringe, Life = 0.55, Size = { { 0, 3 }, { 1, 50 } },
		Transparency = { { 0, 0 }, { 0.5, 0.25 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1,
		Brightness = 4.5, ZOffset = 0.09 })))
	Kit.emitter(vc, manual(flatS({ Name = "PulseCrisp", Texture = TX.ringCrisp, Life = 0.4, Size = { { 0, 2 }, { 1, 40 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 4,
		ZOffset = 0.095 })))
	Kit.emitter(vc, manual(flatS({ Name = "PulseSwirl", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop",
		FlipFps = 24, Life = 0.5, RotSpeed = 300, Size = { { 0, 4 }, { 1, 34 } }, Transparency = { { 0, 0.1 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 5, ZOffset = 0.1 })))
	------------------------------------------------------------------ THE WEARER (a box that follows the root)
	local body = Kit.carrier(fx, "Body", CFrame.new(), Vector3.new(2.6, 5, 1.6))
	body:SetAttribute("Body", true)
	loopE(body, { Name = "BodyWisp", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Delay = 0.1, Tier = 1,
		Locked = false, Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Rate = 22, Life = { 0.4, 0.7 },
		Speed = { 3, 6 }, Accel = Vector3.new(0, 8, 0), Spread = 18, Rotation = { -25, 25 },
		Size = { { 0, 0.5 }, { 0.5, 1.5 }, { 1, 2 } }, Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.4, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2, ZOffset = 0.4 })
	loopE(body, { Name = "BodyArc", Texture = TX.arcs, Flipbook = "4x4", FlipMode = "Random", Delay = 0.3, Tier = 1,
		Shape = "Box", ShapeStyle = "Surface", Direction = "Top", Rate = 10, Life = { 0.08, 0.16 }, Rotation = { -180, 180 },
		Size = { { 0, 0.8 }, { 1, 1.3 } }, Transparency = 0, Color = { { 0, P.white }, { 1, P.ice } },
		LE = 1, Brightness = 7, ZOffset = 0.6 })
	loopE(body, { Name = "BodySpark", Texture = TX.spindle, Orientation = "VelocityParallel", Delay = 0.35, Tier = 2,
		Locked = false, Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Rate = 14, Life = { 0.3, 0.55 },
		Speed = { 8, 16 }, Accel = Vector3.new(0, -20, 0), Spread = 55, Size = { { 0, 0.1 }, { 0.2, 0.42 }, { 1, 0.08 } },
		Transparency = { { 0, 0 }, { 0.8, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } },
		LE = 1, Brightness = 12, ZOffset = 0.6 })

	------------------------------------------------------------------ THE GALE: a hurricane rolling round the outside
	local gale = spin(disc(fx, "Gale", 0.3, 42, 0.2), 2.4, 0)
	loopE(gale, { Name = "GaleDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot", Delay = 0.9, Tier = 1,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.12, Direction = "Top", Rate = 14, Life = { 1.2, 1.8 },
		Speed = { 0.6, 2 }, Accel = Vector3.new(0, 0.6, 0), Spread = 20, Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
		Size = { { 0, 2.6 }, { 0.5, 5.2 }, { 1, 6.4 } }, Transparency = { { 0, 1 }, { 0.25, 0.6 }, { 0.7, 0.7 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1, ZOffset = -0.5 })
	local grnd = Random.new(7)
	for i = 1, 8 do
		local R = 39 + grnd:NextNumber() * 6
		local h = 0.8 + grnd:NextNumber() * 4.5
		local span = math.rad(50 + grnd:NextNumber() * 35)
		local a0 = (i - 1) * math.pi / 4 + grnd:NextNumber() * 0.4
		local a1 = a0 + span
		local b0 = Kit.attachment(gale, "GaleA" .. i, axisCF(Vector3.new(R * math.cos(a0), h, -R * math.sin(a0)),
			Vector3.new(-math.sin(a0), 0, -math.cos(a0))))
		local b1 = Kit.attachment(gale, "GaleB" .. i, axisCF(Vector3.new(R * math.cos(a1), h + grnd:NextNumber(-1, 1.5),
			-R * math.sin(a1)), Vector3.new(-math.sin(a1), 0, -math.cos(a1))))
		local c = 4 / 3 * math.tan(span / 4) * R
		Kit.beam(gale, b0, b1, { Name = "GaleLine", Texture = TX.stripThin, TextureMode = "Stretch", Width0 = 0.1,
			Width1 = 0.7, Curve0 = c, Curve1 = c, Segments = 20, FaceCamera = true, Color = { { 0, P.cyan }, { 1, P.white } },
			Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 0.9, 0.1 }, { 1, 1 } }, LE = 1, Brightness = 3,
			Loop = true, Delay = 0.9 + i * 0.03, WidthIn = 0.3, WidthOut = 0.3, Tier = i % 2 == 0 and 2 or 1 })
	end

	------------------------------------------------------------------ THE HEART: a bright core round the wearer
	local bodyC = Kit.attachment(body, "BodyC", CFrame.new())
	loopE(bodyC, { Name = "HeartGlow", Texture = TX.glowSoft, Delay = 0.6, Tier = 1, Rate = 5, Life = { 0.5, 0.7 },
		Size = { { 0, 4.5 }, { 0.5, 5.5 }, { 1, 5 } }, Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.azure } }, LE = 1, Brightness = 1.4, ZOffset = -1.5 })
	loopE(bodyC, { Name = "HeartRing", Texture = TX.ringFringe, Delay = 0.65, Tier = 1, Rate = 2.5, Life = { 0.6, 0.8 },
		Rotation = { -180, 180 }, RotSpeed = { 80, 120 }, Size = { { 0, 3.6 }, { 1, 5.2 } },
		Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1,
		Brightness = 2.4, ZOffset = 0.5 })
	------------------------------------------------------------------ THE TEMPEST HEART (se4): the storm's core fills the eye
	-- a plasma heart hangs over the wearer at mid-funnel height. Round it: three small gyroscope rings with comet
	-- electrons, six thunder orbs linked into a turning hexagram by chain lightning, plasma tendrils crawling out to the
	-- wall and down to the wearer, a double helix of wind climbing from the floor into it, streaks and lifted shards
	-- rising through the eye in front of a dark haze. The module moves the electrons, orbs, tendrils and links.
	local CORE_H = M.CORE_H
	local core = Kit.carrier(fx, "Core", CFrame.new(0, CORE_H, 0), Vector3.new(6, 6, 6))
	local coreC = Kit.attachment(core, "CoreC", CFrame.new())
	loopE(coreC, { Name = "CoreGlow", Texture = TX.glowSoft, Delay = 0.75, Tier = 1, Rate = 4, Life = { 0.6, 0.8 },
		Size = { { 0, 7 }, { 0.5, 8 }, { 1, 7.5 } }, Transparency = { { 0, 1 }, { 0.3, 0.55 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.azure } }, LE = 1, Brightness = 1, ZOffset = -1 })
	loopE(coreC, { Name = "CoreInk", Texture = TX.ringSwirl, Delay = 0.75, Tier = 1, Rate = 2.2, Life = { 0.9, 1.1 },
		Rotation = { -180, 180 }, RotSpeed = { -150, -110 }, Size = { { 0, 9.5 }, { 1, 10.5 } },
		Transparency = { { 0, 1 }, { 0.3, 0.25 }, { 0.7, 0.35 }, { 1, 1 } }, Color = P.deeper, LE = 0, Brightness = 1,
		ZOffset = -0.6 })
	loopE(coreC, { Name = "CoreSwirl", Texture = TX.swirlRingSmall4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 16,
		FlipRandomStart = true, Delay = 0.78, Tier = 1, Rate = 4, Life = { 0.5, 0.7 }, Rotation = { -180, 180 },
		RotSpeed = { 220, 300 }, Size = { { 0, 8.5 }, { 1, 6.5 } },
		Transparency = { { 0, 1 }, { 0.25, 0.15 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 4.5, ZOffset = 0 })
	loopE(coreC, { Name = "CoreHot", Texture = TX.glowCore, Delay = 0.78, Tier = 1, Rate = 9, Life = { 0.2, 0.3 },
		Size = { { 0, 5 }, { 0.5, 6 }, { 1, 5.4 } }, Transparency = { { 0, 0.05 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 8, ZOffset = 0.3 })
	loopE(coreC, { Name = "CoreStar", Texture = TX.glint, Delay = 0.8, Tier = 1, Rate = 6, Life = { 0.3, 0.4 },
		Rotation = { -180, 180 }, RotSpeed = { -60, 60 }, Size = { { 0, 9 }, { 0.5, 12 }, { 1, 10 } },
		Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1,
		Brightness = 4, ZOffset = 0.35 })
	loopE(core, { Name = "CoreArc", Texture = TX.arcs, Flipbook = "4x4", FlipMode = "Random", Delay = 0.8, Tier = 1,
		Shape = "Sphere", ShapeStyle = "Surface", Rate = 22, Life = { 0.08, 0.14 }, Rotation = { -180, 180 },
		Size = { { 0, 1.4 }, { 1, 2.2 } }, Transparency = 0, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1,
		Brightness = 7, ZOffset = 0.5 })
	loopE(coreC, { Name = "CoreMote", Texture = TX.dot, Locked = false, Delay = 0.8, Tier = 2, Rate = 24, Life = { 0.6, 1 },
		Speed = { 4, 9 }, Spread = 180, Drag = 1.5, Size = { { 0, 0.2 }, { 1, 0 } }, Transparency = 0,
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 12 })
	Kit.emitter(coreC, manual({ Name = "CorePulse", Texture = TX.ringFringe, Life = 0.45, Rotation = { -180, 180 },
		Size = { { 0, 3 }, { 1, 22 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } },
		LE = 1, Brightness = 3.5, ZOffset = 0.6 }))
	Kit.emitter(coreC, manual({ Name = "CoreFlash", Texture = TX.glowCore, Life = 0.16, Size = { { 0, 5 }, { 1, 11 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white, LE = 1, Brightness = 5, ZOffset = 0.8 }))

	-- the hurricane halo: the storm seen from space, hung behind the heart and always facing the viewer. A dark eye
	-- disc gives the bright lines of the eye a backdrop; crescent arms spin round it like a cyclone's bands.
	loopE(coreC, { Name = "HaloDark", Texture = TX.smoke, Delay = 0.8, Tier = 1, Rate = 11, Life = { 1, 1.3 },
		Rotation = { -180, 180 }, RotSpeed = { -30, 30 }, Size = { { 0, 14 }, { 0.5, 17 }, { 1, 18.5 } },
		Transparency = { { 0, 1 }, { 0.25, 0.06 }, { 0.75, 0.15 }, { 1, 1 } },
		Color = { { 0, P.deeper }, { 1, P.ink } }, LE = -1.2, Brightness = 1, ZOffset = -5 })
	loopE(coreC, { Name = "HaloInk", Texture = TX.ringSwirl, Delay = 0.8, Tier = 1, Rate = 2, Life = { 1.1, 1.4 },
		Rotation = { -180, 180 }, RotSpeed = { 70, 90 }, Size = { { 0, 24 }, { 1, 26 } },
		Transparency = { { 0, 1 }, { 0.3, 0.3 }, { 0.7, 0.4 }, { 1, 1 } }, Color = P.deep, LE = -0.8, Brightness = 1, ZOffset = -4.6 })
	loopE(coreC, { Name = "HaloArm", Texture = TX.crescent, Delay = 0.82, Tier = 1, Rate = 7, Life = { 0.9, 1.1 },
		Rotation = { -180, 180 }, RotSpeed = { 120, 150 }, Size = { { 0, 15 }, { 0.5, 19 }, { 1, 21 } },
		Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.75, 0.45 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 0.5, P.cyan }, { 1, P.azure } }, LE = 1, Brightness = 2.4, ZOffset = -4.2 })
	loopE(coreC, { Name = "HaloSwirl", Texture = TX.swirlRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12,
		FlipRandomStart = true, Delay = 0.84, Tier = 1, Rate = 3, Life = { 0.8, 1 }, Rotation = { -180, 180 },
		RotSpeed = { 80, 110 }, Size = { { 0, 16 }, { 1, 17.5 } }, Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 0.5, P.cyan }, { 1, P.cobalt } }, LE = 1, Brightness = 2.2, ZOffset = -4 })
	loopE(coreC, { Name = "HaloRim", Texture = TX.ringFringe, Delay = 0.86, Tier = 1, Rate = 2.5, Life = { 0.7, 0.9 },
		Rotation = { -180, 180 }, RotSpeed = { -40, -20 }, Size = { { 0, 22 }, { 1, 23.5 } },
		Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } },
		LE = 1, Brightness = 2, ZOffset = -3.8 })
	loopE(coreC, { Name = "HaloDots", Texture = TX.dotRing4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12,
		FlipRandomStart = true, Delay = 0.9, Tier = 2, Rate = 1.5, Life = { 1.2, 1.5 }, RotSpeed = { -70, -50 },
		Size = { { 0, 27 }, { 1, 29 } }, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } },
		Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2.2, ZOffset = -3.6 })

	-- the gyroscope: three small rings at steep tilts, precessing fast, each with a Beam circle and comet electrons
	local CORE_RINGS = {
		{ r = 5.6, tilt = 58, w = 3.0, a0 = 0.4, rot = { 200, 260 }, at = 0.85, ew = 6.5, n = 1 },
		{ r = 7.6, tilt = -64, w = -2.3, a0 = 2.2, rot = { -170, -130 }, at = 0.9, ew = -5.2, n = 1 },
		{ r = 9.6, tilt = 66, w = 1.7, a0 = 4.4, rot = { 110, 150 }, at = 0.95, ew = 4.2, n = 2 },
	}
	for i, g in ipairs(CORE_RINGS) do
		local car = spin(Kit.carrier(fx, "CoreRing" .. i, CFrame.new(0, CORE_H, 0) * CFrame.Angles(math.rad(g.tilt), 0, 0),
			Vector3.new(0.2, 0.2, 0.2)), g.w, g.a0)
		car:SetAttribute("RingR", g.r)
		car:SetAttribute("ElecW", g.ew)
		local s = g.r / 0.86
		loopE(car, flatS({ Name = "CoreRingLine", Texture = TX.ringThin, Delay = g.at, Tier = 1, Rate = 3, Life = { 0.6, 0.8 },
			Rotation = { -180, 180 }, RotSpeed = g.rot, Size = { { 0, s * 0.99 }, { 1, s * 1.01 } },
			Transparency = { { 0, 1 }, { 0.2, 0.2 }, { 0.75, 0.3 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } },
			LE = 1, Brightness = 3, ZOffset = 0.5 }))
		loopE(car, flatS({ Name = "CoreRingInk", Texture = TX.ringSwirl, Delay = g.at, Tier = 2, Rate = 2, Life = { 0.8, 1 },
			Rotation = { -180, 180 }, RotSpeed = g.rot, Size = { { 0, s * 1.05 }, { 1, s * 1.09 } },
			Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.45 }, { 1, 1 } }, Color = P.deeper, LE = 0, Brightness = 1,
			ZOffset = 0.3 }))
		local atts = {}
		for k = 0, 3 do
			local th = k * math.pi / 2
			atts[k] = Kit.attachment(car, "CoreRingA" .. k, axisCF(Vector3.new(g.r * math.cos(th), 0, -g.r * math.sin(th)),
				Vector3.new(-math.sin(th), 0, -math.cos(th))))
		end
		local c = 4 / 3 * math.tan(math.pi / 8) * g.r
		for k = 0, 3 do
			local b0, b1 = atts[k], atts[(k + 1) % 4]
			Kit.beam(car, b0, b1, { Name = "CoreRingBeam", Texture = TX.stripStrands, TextureMode = "Wrap", TextureLength = 6,
				TextureSpeed = g.w > 0 and 5 or -5, Width = 1.25, Curve0 = c, Curve1 = c, Segments = 14, FaceCamera = true,
				Color = { { 0, P.ice }, { 1, P.cyan } }, Transparency = 0.2, LE = 1, Brightness = 2.6, ZOffset = 0.55,
				Loop = true, Delay = g.at + 0.04 * k, WidthIn = 0.2, WidthOut = 0.3, Tier = 1 })
			Kit.beam(car, b0, b1, { Name = "CoreRingCore", Texture = TX.stripThin, TextureMode = "Wrap", TextureLength = 5,
				TextureSpeed = g.w > 0 and 9 or -9, Width = 0.32, Curve0 = c, Curve1 = c, Segments = 14, FaceCamera = true,
				Color = P.white, Transparency = 0, LE = 1, Brightness = 6, ZOffset = 0.6,
				Loop = true, Delay = g.at + 0.04 * k, WidthIn = 0.2, WidthOut = 0.3, Tier = 1 })
		end
		for e = 1, g.n do
			local ea = Kit.attachment(car, "Electron" .. e, CFrame.new(g.r, 0, 0))
			loopE(ea, { Name = "ElecTail", Texture = TX.glowCore, Locked = false, Delay = g.at + 0.1, Tier = 1, Rate = 80,
				Life = { 0.26, 0.34 }, Speed = { 0, 0.5 }, Size = { { 0, 1.2 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.35, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 5, ZOffset = 0.7 })
			loopE(ea, { Name = "ElecHead", Texture = TX.glint, Delay = g.at + 0.1, Tier = 1, Rate = 24, Life = { 0.07, 0.11 },
				Rotation = { -180, 180 }, Size = { { 0, 2.2 }, { 1, 3 } }, Transparency = { { 0, 0 }, { 1, 1 } },
				Color = P.white, LE = 1, Brightness = 8, ZOffset = 0.8 })
		end
	end

	-- the constellation: six thunder orbs, linked into a hexagram by chain lightning (each link a jagged chain)
	for i = 1, 6 do
		local o = Kit.attachment(col, "ConOrb" .. i, CFrame.new(0, CORE_H, 0))
		local d = 1.0 + 0.05 * i
		loopE(o, { Name = "OrbGlow", Texture = TX.glowSoft, Delay = d, Tier = 1, Rate = 5, Life = { 0.35, 0.5 },
			Size = { { 0, 5.5 }, { 1, 7 } }, Transparency = { { 0, 0.4 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } },
			LE = 1, Brightness = 2, ZOffset = 0.2 })
		loopE(o, { Name = "OrbCore", Texture = TX.glowCore, Delay = d, Tier = 1, Rate = 10, Life = { 0.12, 0.18 },
			Size = { { 0, 2.6 }, { 1, 3.2 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white, LE = 1, Brightness = 7,
			ZOffset = 0.4 })
		loopE(o, { Name = "OrbSwirl", Texture = TX.swirlRingSmall4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 18,
			FlipRandomStart = true, Delay = d, Tier = 1, Rate = 4, Life = { 0.35, 0.45 }, Rotation = { -180, 180 },
			RotSpeed = { 260, 340 }, Size = { { 0, 4 }, { 1, 3 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.3 })
		loopE(o, { Name = "OrbTrail", Texture = TX.glowCore, Locked = false, Delay = d + 0.05, Tier = 2, Rate = 40,
			Life = { 0.3, 0.4 }, Speed = { 0, 0.5 }, Size = { { 0, 0.6 }, { 1, 0 } }, Transparency = { { 0, 0.2 }, { 1, 1 } },
			Color = { { 0, P.ice }, { 1, P.azure } }, LE = 1, Brightness = 3, ZOffset = 0.25 })
	end
	local CSEG = M.CON_SEGS
	for l, pair in ipairs(M.LINKS) do
		local pts = {}
		pts[0] = col:FindFirstChild("ConOrb" .. pair[1])
		pts[CSEG] = col:FindFirstChild("ConOrb" .. pair[2])
		for k = 1, CSEG - 1 do pts[k] = Kit.attachment(col, "ConP" .. l .. "_" .. k, CFrame.new(0, CORE_H, 0)) end
		local star = l > 6
		for k = 1, CSEG do
			Kit.beam(col, pts[k - 1], pts[k], manual({ Name = "ConGlow" .. l .. "_" .. k, Texture = TX.stripSoft,
				TextureMode = "Stretch", Width = star and 1.1 or 1.4, Segments = 2, FaceCamera = true,
				Color = star and P.azure or P.cyan, Transparency = star and 0.55 or 0.45, LE = 1, Brightness = 2, ZOffset = 0.1 }))
			Kit.beam(col, pts[k - 1], pts[k], manual({ Name = "ConCore" .. l .. "_" .. k, Texture = TX.bolt, TextureMode = "Wrap",
				TextureLength = 4, Width = star and 0.28 or 0.42, Segments = 2, FaceCamera = true,
				Color = { { 0, P.ice }, { 0.5, P.white }, { 1, P.ice } }, Transparency = star and 0.15 or 0,
				LE = 1, Brightness = star and 4 or 5.5, ZOffset = 0.2 }))
		end
	end

	-- plasma tendrils: tendril 1 runs down to the wearer, the others crawl out to the wall of the funnel
	local TSEG = M.TEND_SEGS
	local TCOL = { P.white, P.ice, P.ice, P.cyan, P.cyan, P.azure, P.azure }
	for i = 1, M.TEND_N do
		local pts = {}
		for k = 0, TSEG do pts[k] = Kit.attachment(col, "TendP" .. i .. "_" .. k, CFrame.new(0, CORE_H, 0)) end
		for k = 1, TSEG do
			local f = (k - 1) / TSEG
			Kit.beam(col, pts[k - 1], pts[k], manual({ Name = "TendGlow" .. i .. "_" .. k, Texture = TX.stripSoft,
				TextureMode = "Stretch", Width = 1.6, Segments = 2, FaceCamera = true,
				Color = { { 0, TCOL[k] }, { 1, TCOL[k + 1] } }, Transparency = 0.4 + 0.3 * f, LE = 1, Brightness = 2, ZOffset = 0 }))
			Kit.beam(col, pts[k - 1], pts[k], manual({ Name = "TendCore" .. i .. "_" .. k, Texture = TX.bolt, TextureMode = "Wrap",
				TextureLength = 4, Width = 0.35, Segments = 2, FaceCamera = true, Color = { { 0, P.white }, { 1, P.ice } },
				Transparency = 0.1 * f, LE = 1, Brightness = 5, ZOffset = 0.1 }))
		end
		loopE(pts[TSEG], { Name = "TendTip", Texture = TX.arcs, Flipbook = "4x4", FlipMode = "Random", Delay = 1.0, Tier = 1,
			Rate = 12, Life = { 0.08, 0.14 }, Rotation = { -180, 180 }, Size = { { 0, 1.2 }, { 1, 2 } }, Transparency = 0,
			Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 6, ZOffset = 0.4 })
		loopE(pts[TSEG], { Name = "TendTipGlow", Texture = TX.glowCore, Delay = 1.0, Tier = 1, Rate = 8, Life = { 0.15, 0.22 },
			Size = { { 0, 1.6 }, { 1, 2.2 } }, Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } },
			LE = 1, Brightness = 4, ZOffset = 0.3 })
	end

	-- the spine: a double helix of wind from the floor into the heart, narrowing as it climbs, turning fast
	local spine = spin(Kit.carrier(fx, "Spine", CFrame.new(), Vector3.new(0.2, 0.2, 0.2)), 2.1, 0)
	local SP_N, SP_H0, SP_H1 = 9, 0.6, CORE_H - 2.2
	local function spineP(sIdx, u)
		local h = SP_H0 + (SP_H1 - SP_H0) * u / SP_N
		local r = 4.4 - 2.6 * math.clamp(u / SP_N, 0, 1) ^ 1.3
		local th = sIdx * math.pi + u * math.pi / 2
		return Vector3.new(r * math.cos(th), h, -r * math.sin(th))
	end
	for sIdx = 0, 1 do
		local atts, du = {}, {}
		for k = 0, SP_N do
			local d = (spineP(sIdx, k + 0.01) - spineP(sIdx, k - 0.01)) / 0.02
			atts[k] = Kit.attachment(spine, "SpineA" .. sIdx .. "_" .. k, axisCF(spineP(sIdx, k), d))
			du[k] = d.Magnitude
		end
		for k = 1, SP_N do
			local c0, c1 = 0.3515 * du[k - 1], 0.3515 * du[k]
			local f0, f1 = (k - 1) / SP_N, k / SP_N
			Kit.beam(spine, atts[k - 1], atts[k], { Name = "SpineBeam", Texture = TX.stripStrands, TextureMode = "Wrap",
				TextureLength = 7, TextureSpeed = 5, Width0 = 1.3 - 0.6 * f0, Width1 = 1.3 - 0.6 * f1, Curve0 = c0, Curve1 = c1,
				Segments = 12, FaceCamera = true, Color = { { 0, P.cyan }, { 1, P.ice } }, Transparency = 0.25, LE = 1,
				Brightness = 2.4, ZOffset = 0.2, Loop = true, Delay = 0.7 + 0.035 * k, WidthIn = 0.15, WidthOut = 0.3, Tier = 1 })
			Kit.beam(spine, atts[k - 1], atts[k], { Name = "SpineCore", Texture = TX.stripThin, TextureMode = "Wrap",
				TextureLength = 6, TextureSpeed = 9, Width = 0.22, Curve0 = c0, Curve1 = c1, Segments = 12, FaceCamera = true,
				Color = P.white, Transparency = 0.05, LE = 1, Brightness = 5, ZOffset = 0.25,
				Loop = true, Delay = 0.7 + 0.035 * k, WidthIn = 0.15, WidthOut = 0.3, Tier = 1 })
		end
	end

	-- the updraft: streaks and lifted shards spiral up through the eye; a dark haze behind them gives the eye depth
	local up = spin(disc(fx, "Updraft", 0.5, 12, 0.4), 1.3, 0.6)
	loopE(up, { Name = "UpStreak", Texture = TX.spindle, Orientation = "VelocityParallel", Delay = 0.85, Tier = 1,
		Shape = "Disc", ShapeStyle = "Volume", Direction = "Top", Rate = 26, Life = { 0.55, 0.85 }, Speed = { 20, 34 },
		Spread = 2, Size = { { 0, 0.1 }, { 0.3, 0.75 }, { 1, 0.12 } }, Transparency = { { 0, 0.3 }, { 0.7, 0.4 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 4.5, ZOffset = 0.2 })
	loopE(up, { Name = "LiftShard", Texture = TX.rocks, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 0, FlipRandomStart = true,
		Delay = 1.0, Tier = 1, Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.5, Direction = "Top", Rate = 3,
		Life = { 2.6, 3.4 }, Speed = { 4.5, 7 }, Drag = 0.15, Spread = 4, Rotation = { -180, 180 }, RotSpeed = { -160, 160 },
		Size = { { 0, 0 }, { 0.1, 0.7, 0.3 }, { 0.8, 0.6, 0.2 }, { 1, 0 } }, Transparency = 0,
		Color = P.rock, LE = 0, Brightness = 1.3, ZOffset = 0.1 })
	local haze = spin(disc(fx, "Haze", 4, 7, 0.4), 0.8, 0)
	loopE(haze, { Name = "EyeHaze", Texture = TX.smoke, Delay = 0.9, Tier = 1, Shape = "Disc", ShapeStyle = "Volume",
		Direction = "Top", Rate = 5, Life = { 2.6, 3.4 }, Speed = { 2.5, 4 }, Spread = 10, Rotation = { -180, 180 },
		RotSpeed = { -20, 20 }, Size = { { 0, 4.5 }, { 0.5, 7.5 }, { 1, 9 } },
		Transparency = { { 0, 1 }, { 0.25, 0.74 }, { 0.75, 0.8 }, { 1, 1 } },
		Color = { { 0, P.deep }, { 1, P.deeper } }, LE = 0, Brightness = 1, ZOffset = -3 })

	-- the wearer's own gyroscope: two small rings that follow the body, each with a comet electron
	for i, g in ipairs({ { r = 2.5, tilt = 64, w = 4.2, a0 = 0.5, ew = 9 }, { r = 3.2, tilt = -58, w = -3.4, a0 = 2.4, ew = -7.5 } }) do
		local car = spin(Kit.carrier(fx, "BodyRing" .. i, CFrame.Angles(math.rad(g.tilt), 0, 0), Vector3.new(0.2, 0.2, 0.2)), g.w, g.a0)
		car:SetAttribute("OnBody", true)
		car:SetAttribute("RingR", g.r)
		car:SetAttribute("ElecW", g.ew)
		local atts = {}
		for k = 0, 3 do
			local th = k * math.pi / 2
			atts[k] = Kit.attachment(car, "BodyRingA" .. k, axisCF(Vector3.new(g.r * math.cos(th), 0, -g.r * math.sin(th)),
				Vector3.new(-math.sin(th), 0, -math.cos(th))))
		end
		local c = 4 / 3 * math.tan(math.pi / 8) * g.r
		for k = 0, 3 do
			Kit.beam(car, atts[k], atts[(k + 1) % 4], { Name = "BodyRingBeam", Texture = TX.stripStrands, TextureMode = "Wrap",
				TextureLength = 3, TextureSpeed = g.w > 0 and 6 or -6, Width = 0.4, Curve0 = c, Curve1 = c, Segments = 12,
				FaceCamera = true, Color = { { 0, P.ice }, { 1, P.cyan } }, Transparency = 0.15, LE = 1, Brightness = 2.6,
				ZOffset = 0.5, Loop = true, Delay = 0.7 + 0.03 * k, WidthIn = 0.2, WidthOut = 0.3, Tier = 1 })
			Kit.beam(car, atts[k], atts[(k + 1) % 4], { Name = "BodyRingCore", Texture = TX.stripThin, TextureMode = "Wrap",
				TextureLength = 3, TextureSpeed = g.w > 0 and 9 or -9, Width = 0.1, Curve0 = c, Curve1 = c, Segments = 12,
				FaceCamera = true, Color = P.white, Transparency = 0, LE = 1, Brightness = 5, ZOffset = 0.55, Loop = true,
				Delay = 0.7 + 0.03 * k, WidthIn = 0.2, WidthOut = 0.3, Tier = 1 })
		end
		local ea = Kit.attachment(car, "Electron1", CFrame.new(g.r, 0, 0))
		loopE(ea, { Name = "ElecTail", Texture = TX.glowCore, Locked = false, Delay = 0.8, Tier = 1, Rate = 90, Life = { 0.18, 0.24 },
			Speed = { 0, 0.3 }, Size = { { 0, 0.45 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.35, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 5, ZOffset = 0.7 })
		loopE(ea, { Name = "ElecHead", Texture = TX.glint, Delay = 0.8, Tier = 1, Rate = 24, Life = { 0.07, 0.11 },
			Rotation = { -180, 180 }, Size = { { 0, 0.9 }, { 1, 1.2 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white,
			LE = 1, Brightness = 7, ZOffset = 0.8 })
	end
	------------------------------------------------------------------ START-UP one-shots
	local inhale = Kit.carrier(fx, "Inhale", CFrame.new(0, 0.4, 0), Vector3.new(50, 0.1, 50))
	Kit.emitter(inhale, { Name = "InhaleNeedle", Texture = TX.spindle, Orientation = "VelocityParallel",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward", Delay = 0, Duration = 0.45, Rate = 160,
		Life = { 0.35, 0.5 }, Speed = { 38, 52 }, Drag = 1.5, Size = { { 0, 0.15 }, { 0.3, 1.6 }, { 1, 0.2 } },
		Transparency = { { 0, 0.2 }, { 0.8, 0.3 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } },
		LE = 1, Brightness = 6, Tier = 1 })
	Kit.emitter(inhale, { Name = "InhaleDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward", Delay = 0, Duration = 0.45, Rate = 50,
		Life = { 0.5, 0.75 }, Speed = { 26, 36 }, Drag = 1.2, Rotation = { -180, 180 },
		Size = { { 0, 2.5 }, { 1, 1.2 } }, Transparency = { { 0, 1 }, { 0.2, 0.45 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1, Tier = 1 })
	local center = Kit.attachment(floor, "Center", CFrame.new(0, 0.1, 0))
	Kit.emitter(center, flatS({ Name = "InhaleRing", Texture = TX.ringSwirl, Count = 1, Delay = 0.05, Life = 0.5,
		RotSpeed = 120, Size = { { 0, 26 }, { 1, 0.6 } }, Transparency = { { 0, 0.6 }, { 0.3, 0.1 }, { 1, 0.4 } },
		Color = { { 0, P.azure }, { 1, P.white } }, LE = 1, Brightness = 3, ZOffset = 0.06, Tier = 1 }))
	local heart = Kit.attachment(col, "Heart", CFrame.new(0, 3, 0))
	Kit.emitter(heart, { Name = "IgniteFlash", Texture = TX.glint, Count = 1, Delay = 0.55, Life = 0.12,
		Size = { { 0, 1 }, { 0.25, 20 }, { 1, 0.5 } }, Transparency = 0, Color = P.white, LE = 1, Brightness = 10,
		ZOffset = 2, Tier = 1 })
	Kit.emitter(heart, { Name = "IgniteCore", Texture = TX.glowCore, Count = 1, Delay = 0.55, Life = 0.07,
		Size = { { 0, 6 }, { 1, 10 } }, Transparency = { { 0, 0 }, { 1, 0.6 } }, Color = P.white, LE = 1, Brightness = 6,
		ZOffset = 2, Tier = 1 })
	Kit.emitter(heart, { Name = "IgniteStar", Texture = TX.starburst, Count = 1, Delay = 0.56, Life = 0.22,
		Rotation = { -180, 180 }, Size = { { 0, 3 }, { 1, 30 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 4, ZOffset = 1.5, Tier = 1 })
	Kit.emitter(center, flatS({ Name = "Shock", Texture = TX.ringFringe, Count = 1, Delay = 0.57, Life = 0.42,
		Size = { { 0, 2 }, { 1, 44 } }, Transparency = { { 0, 0 }, { 0.6, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 4, ZOffset = 0.07, Tier = 1 }))
	Kit.emitter(center, flatS({ Name = "ShockCrisp", Texture = TX.ringCrisp, Count = 1, Delay = 0.57, Life = 0.3,
		Size = { { 0, 2 }, { 1, 28 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 3, ZOffset = 0.08, Tier = 2 }))
	local blast = Kit.carrier(fx, "Blast", CFrame.new(0, 0.5, 0), Vector3.new(3, 0.1, 3))
	Kit.emitter(blast, manual({ Name = "PulseNeedle", Texture = TX.spindle, Orientation = "VelocityParallel",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Life = { 0.3, 0.45 }, Speed = { 60, 90 }, Drag = 3,
		Size = { { 0, 0.2 }, { 0.3, 1.8 }, { 1, 0.2 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 8 }))
	-- the SURGE (module, every third beat): a flash, a shock dome with a dark partner, a dust storm rolling out, rocks
	-- thrown up, the sky eye flashing
	Kit.emitter(heart, manual({ Name = "SurgeFlash", Texture = TX.glint, Life = 0.16, Size = { { 0, 2 }, { 0.2, 26 }, { 1, 1 } },
		Transparency = 0, Color = P.white, LE = 1, Brightness = 10, ZOffset = 3 }))
	Kit.emitter(heart, manual({ Name = "SurgeStar", Texture = TX.starburst, Life = 0.32, Rotation = { -180, 180 },
		Size = { { 0, 4 }, { 1, 56 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } },
		LE = 1, Brightness = 4, ZOffset = 2 }))
	Kit.emitter(heart, manual({ Name = "SurgeDome", Texture = TX.ringFringe, Life = 0.5, Size = { { 0, 6 }, { 1, 72 } },
		Transparency = { { 0, 0 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.cyan } },
		LE = 1, Brightness = 3, ZOffset = 1 }))
	Kit.emitter(heart, manual({ Name = "SurgeDomeInk", Texture = TX.ringSwirl, Life = 0.6, Rotation = { -180, 180 },
		RotSpeed = 160, Size = { { 0, 8 }, { 1, 78 } }, Transparency = { { 0, 0.3 }, { 1, 1 } }, Color = P.deeper, LE = 0,
		Brightness = 1, ZOffset = 0.8 }))
	Kit.emitter(blast, manual({ Name = "SurgeDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Life = { 1.1, 1.6 }, Speed = { 40, 62 }, Drag = 2.2,
		Rotation = { -180, 180 }, RotSpeed = { -60, 60 }, Size = { { 0, 3 }, { 1, 10 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1 }))
	Kit.emitter(vc, manual({ Name = "SurgeRocks", Texture = TX.rocks, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 0,
		FlipRandomStart = true, Direction = "Top", Spread = 55, Life = { 1.2, 1.7 }, Speed = { 30, 50 },
		Accel = Vector3.new(0, -60, 0), Rotation = { -180, 180 }, RotSpeed = { -300, 300 },
		Size = { { 0, 0.9 }, { 0.9, 0.8 }, { 1, 0 } }, Transparency = 0, Color = P.rock, LE = 0, Brightness = 1.3 }))
	Kit.emitter(skyC, manual({ Name = "SkyFlash", Texture = TX.glowCore, Life = 0.22, Size = { { 0, 10 }, { 1, 24 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white, LE = 1, Brightness = 4 }))
	Kit.emitter(blast, { Name = "IgniteNeedle", Texture = TX.spindle, Orientation = "VelocityParallel",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Count = 40, Delay = 0.57,
		Life = { 0.25, 0.4 }, Speed = { 50, 80 }, Drag = 3, Size = { { 0, 0.2 }, { 0.3, 1.8 }, { 1, 0.2 } },
		Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 8, Tier = 1 })
	Kit.emitter(blast, { Name = "IgniteDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot",
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Count = 24, Delay = 0.58,
		Life = { 0.8, 1.3 }, Speed = { 22, 36 }, Drag = 4, Rotation = { -180, 180 },
		Size = { { 0, 2.5 }, { 1, 6 } }, Transparency = { { 0, 0.4 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1, Tier = 1 })
	Kit.emitter(crownAt, { Name = "ColBurst", Texture = TX.spindle, Orientation = "VelocityParallel", Count = 30,
		Delay = 0.56, Shape = "Disc", ShapeStyle = "Volume", Direction = "Top", Life = { 0.3, 0.5 }, Speed = { 80, 120 },
		Spread = 5, Size = { { 0, 0.3 }, { 0.25, 2 }, { 1, 0.4 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 9, Tier = 1 })

	------------------------------------------------------------------ STOP one-shots (Outro)
	Kit.emitter(center, flatS({ Name = "Collapse", Texture = TX.ringSwirl, Outro = true, Count = 1, Delay = 0, Life = 0.45,
		RotSpeed = 200, Size = { { 0, 28 }, { 1, 0.5 } }, Transparency = { { 0, 0.4 }, { 0.4, 0.05 }, { 1, 0.3 } },
		Color = { { 0, P.azure }, { 1, P.white } }, LE = 1, Brightness = 4, ZOffset = 0.06, Tier = 1 }))
	Kit.emitter(inhale, { Name = "CollapseNeedle", Texture = TX.spindle, Orientation = "VelocityParallel", Outro = true,
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward", Count = 60, Delay = 0, Life = { 0.3, 0.45 },
		Speed = { 45, 60 }, Drag = 1.5, Size = { { 0, 0.15 }, { 0.3, 1.8 }, { 1, 0.2 } },
		Transparency = { { 0, 0.1 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.white } }, LE = 1, Brightness = 7, Tier = 1 })
	Kit.emitter(heart, { Name = "EndFlash", Texture = TX.glint, Outro = true, Count = 1, Delay = 0.44, Life = 0.14,
		Size = { { 0, 1 }, { 0.25, 10 }, { 1, 0.5 } }, Transparency = 0, Color = P.white, LE = 1, Brightness = 10,
		ZOffset = 2, Tier = 1 })
	Kit.emitter(center, flatS({ Name = "EndShock", Texture = TX.ringFringe, Outro = true, Count = 1, Delay = 0.46,
		Life = 0.5, Size = { { 0, 2 }, { 1, 30 } }, Transparency = { { 0, 0.1 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.07, Tier = 1 }))
	Kit.emitter(blast, { Name = "EndDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot", Outro = true,
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward", Count = 26, Delay = 0.46,
		Life = { 0.9, 1.4 }, Speed = { 20, 34 }, Drag = 4, Rotation = { -180, 180 },
		Size = { { 0, 3 }, { 1, 6.5 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
		Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1, Tier = 1 })
	local drop = Kit.carrier(fx, "RockDrop", CFrame.new(0, 12, 0), Vector3.new(30, 14, 30))
	Kit.emitter(drop, { Name = "FallingRock", Texture = TX.rocks, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 0,
		FlipRandomStart = true, Outro = true, Count = 22, Delay = 0.05, Shape = "Box", ShapeStyle = "Volume",
		Direction = "Top", Life = { 1, 1.4 }, Speed = { 2, 6 }, Spread = 40, Accel = Vector3.new(0, -60, 0),
		Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Size = { { 0, 0.8 }, { 0.9, 0.7 }, { 1, 0 } },
		Transparency = 0, Color = P.rock, LE = 0, Brightness = 1.3, Tier = 1 })

	------------------------------------------------------------------ LIGHTNING (module driven, Tier 9)
	-- ten bolt sets on the column carrier (it never turns): bolts are placed in the storm's own frame, so they can
	-- also jump between the rings of the gyre; a surge needs eight at once
	local wall2 = fx:FindFirstChild("Column")
	local NSEG = M.BOLT_SEGS
	for b = 1, 10 do
		-- a jagged chain: NSEG straight segments between NSEG + 1 points the module re-rolls 30 times a second
		local a0 = Kit.attachment(wall2, "BoltA" .. b, CFrame.new(0, 0, 0))
		local a1 = Kit.attachment(wall2, "BoltB" .. b, CFrame.new(0, 0, 0))
		local pts = { a0 }
		for k = 1, NSEG - 1 do table.insert(pts, Kit.attachment(wall2, "BoltM" .. b .. "_" .. k, CFrame.new())) end
		table.insert(pts, a1)
		for k = 1, NSEG do
			local p, q = pts[k], pts[k + 1]
			Kit.beam(wall2, p, q, manual({ Name = "BoltInk" .. b .. "_" .. k, Texture = TX.inkBolt, TextureMode = "Stretch",
				TextureLength = 1, Width = 1.2, Segments = 2, FaceCamera = true, Color = P.ink, Transparency = 0.15,
				LE = 0, Brightness = 1, ZOffset = -0.3 }))
			Kit.beam(wall2, p, q, manual({ Name = "BoltGlow" .. b .. "_" .. k, Texture = TX.stripSoft, TextureMode = "Stretch",
				Width = 1.8, Segments = 2, FaceCamera = true, Color = P.cyan, Transparency = 0.5,
				LE = 1, Brightness = 2, ZOffset = 0.1 }))
			Kit.beam(wall2, p, q, manual({ Name = "BoltCore" .. b .. "_" .. k, Texture = TX.bolt, TextureMode = "Wrap",
				TextureLength = 5, TextureSpeed = 0, Width = 0.75, Segments = 2, FaceCamera = true,
				Color = { { 0, P.ice }, { 0.5, P.white }, { 1, P.ice } }, Transparency = 0,
				LE = 1, Brightness = 6, ZOffset = 0.2 }))
		end
		Kit.emitter(a1, manual({ Name = "BoltSpark", Texture = TX.spindle, Orientation = "VelocityParallel",
			Life = { 0.2, 0.4 }, Speed = { 16, 32 }, Spread = 70, Accel = Vector3.new(0, -40, 0), Drag = 1,
			Size = { { 0, 0.15 }, { 0.2, 0.7 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 12, ZOffset = 0.5 }))
		Kit.emitter(a1, manual({ Name = "BoltFlash", Texture = TX.glowCore, Life = 0.1, Size = { { 0, 3 }, { 1, 4.5 } },
			Transparency = { { 0, 0 }, { 1, 1 } }, Color = P.white, LE = 1, Brightness = 6, ZOffset = 0.6 }))
		Kit.emitter(a1, manual({ Name = "BoltRing", Texture = TX.ringCrisp, Orientation = "VelocityPerpendicular",
			Speed = 0.01, Direction = "Top", Life = 0.3, Size = { { 0, 0.5 }, { 1, 6 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.2 }))
		-- the cloud lights up round the top of the bolt
		Kit.emitter(a0, manual({ Name = "BoltCloud", Texture = TX.glowSoft, Life = 0.2, Size = { { 0, 7 }, { 1, 11 } },
			Transparency = { { 0, 0.15 }, { 1, 1 } }, Color = { { 0, P.ice }, { 1, P.cyan } }, LE = 1, Brightness = 2.2 }))
		Kit.emitter(a1, manual({ Name = "BoltDust", Texture = TX.dust, Flipbook = "4x4", FlipMode = "OneShot",
			Life = { 0.6, 0.9 }, Speed = { 4, 9 }, Spread = 80, Drag = 2, Rotation = { -180, 180 },
			Size = { { 0, 1.2 }, { 1, 3.4 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
			Color = { { 0, P.dust }, { 1, P.dustDeep } }, LE = 0, Brightness = 1.1 }))
	end
	fx:SetAttribute("BoltHostH", 0)

	return fx
end

----------------------------------------------------------------------------------------------------
-- runtime
----------------------------------------------------------------------------------------------------
local template
local function getTemplate()
	if not template or template:GetAttribute("StormEyeVersion") ~= M.VERSION then
		template = M.build()
	end
	return template
end

local active = {}

local function floorUnder(rootPart, ignore)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = ignore
	local hit = workspace:Raycast(rootPart.Position, Vector3.new(0, -30, 0), params)
	return hit and hit.Position.Y or (rootPart.Position.Y - 3)
end

function M.start(target: Instance, opts)
	opts = opts or {}
	local speed = math.max(opts.speed or 1, 0.01)
	local rig = target:IsA("Model") and target or nil
	local hrp = rig and (rig:FindFirstChild("HumanoidRootPart") or rig.PrimaryPart) or target
	assert(hrp and hrp:IsA("BasePart"), "StormEye.start needs a character or a BasePart")
	if active[target] then active[target]:Stop(true) end

	local floorY = floorUnder(hrp, { rig or hrp })
	local origin = CFrame.new(hrp.Position.X, floorY, hrp.Position.Z)
	local fx = getTemplate():Clone()
	local carriers = {}
	local bodyPart
	for _, d in ipairs(fx:GetDescendants()) do
		if d:IsA("BasePart") and d ~= fx.PrimaryPart then
			local c = { part = d, off = d.CFrame, w = d:GetAttribute("SpinW") or 0, a0 = d:GetAttribute("SpinA0") or 0,
				facing = d:GetAttribute("Facing"), onBody = d:GetAttribute("OnBody") }
			if d:GetAttribute("Body") then
				bodyPart = d
				c.body = true
			end
			table.insert(carriers, c)
		end
	end
	-- the body box: sized and centred on the wearer
	local bodyOff = CFrame.new()
	if rig and bodyPart then
		local cf, size = rig:GetBoundingBox()
		bodyPart.Size = Vector3.new(math.max(size.X * 0.8, 1.5), size.Y * 0.95, math.max(size.Z * 0.8, 1))
		bodyOff = hrp.CFrame:ToObjectSpace(CFrame.new(cf.Position))
		bodyOff = CFrame.new(bodyOff.Position)
	end
	fx:PivotTo(origin)

	local t = 0
	local spinT = 0
	local levHome = rig and rig:GetPivot()
	local lev = opts.levitate or 0
	local function place(tt)
		for _, c in ipairs(carriers) do
			if c.body then
				c.part.CFrame = hrp.CFrame * bodyOff
			elseif c.onBody then
				c.part.CFrame = CFrame.new((hrp.CFrame * bodyOff).Position) * CFrame.Angles(0, c.a0 + c.w * tt, 0) * c.off
			elseif c.facing then
				-- turned toward the viewer: full yaw, half the pitch (upright on the server)
				local pos = (origin * c.off).Position
				local cf = CFrame.new(pos)
				local cam = RunService:IsClient() and workspace.CurrentCamera
				if cam then
					local d = cam.CFrame.Position - pos
					local flat = Vector3.new(d.X, 0, d.Z)
					if flat.Magnitude > 1e-3 then
						cf = CFrame.lookAt(pos, pos + flat) * CFrame.Angles(math.atan2(d.Y, flat.Magnitude) * 0.5, 0, 0)
					end
				end
				c.part.CFrame = cf
			else
				c.part.CFrame = origin * CFrame.Angles(0, c.a0 + c.w * tt, 0) * c.off
			end
		end
	end
	place(0)
	fx.Parent = Kit.container()

	-- rim light on the wearer: the outline only. A Highlight fill is drawn over every particle on the body (se5b: the
	-- flames, arcs and eyes all vanished under it), so the body's colour comes from the energy shell below instead.
	local HL_C = Kit.hex(P.ice)
	local hl
	if rig then
		hl = Instance.new("Highlight")
		hl.Name = "StormEyeRim"
		hl.DepthMode = Enum.HighlightDepthMode.Occluded
		hl.FillColor = Kit.hex(P.azure)
		hl.OutlineColor = Kit.hex(P.ice)
		hl.FillTransparency = 1
		hl.OutlineTransparency = 1
		hl.Parent = rig
		TweenService:Create(hl, TweenInfo.new(0.3 / speed), { OutlineTransparency = 0 }):Play()
	end

	-- THE WEARER'S POWER (se5): the storm's light on the wearer's own body (rigs only): energy flames and crawling
	-- arcs on every limb, glowing eyes, orbs in the hands. Made here on the rig's parts, switched on after the ignition,
	-- switched off on Stop, destroyed with the effect.
	local bodyFx, bodyInst, bodyOn, bodyShells = {}, {}, false, {}
	local SHELL_C, SHELL_HOT = Color3.fromRGB(70, 190, 255), Color3.fromRGB(200, 245, 255)
	if rig then
		local function add(parent, s)
			local e = Kit.emitter(parent, manual(s))
			e.Enabled = false
			table.insert(bodyFx, e)
			table.insert(bodyInst, e)
			return e
		end
		local function att(part, name, cf)
			local a = Instance.new("Attachment")
			a.Name = name
			a.CFrame = cf
			a.Parent = part
			table.insert(bodyInst, a)
			return a
		end
		for _, p in ipairs(rig:GetChildren()) do
			if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 1 then
				local head = p.Name == "Head"
				add(p, { Name = "SE_Flame", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top",
					Rate = head and 4 or 14, Life = { 0.35, 0.6 }, Speed = { 2, 4.5 }, Accel = Vector3.new(0, 14, 0), Spread = 25,
					Rotation = { -30, 30 }, Size = { { 0, 0.4 }, { 0.4, head and 0.75 or 1.3 }, { 1, 0.25 } },
					Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.ice }, { 1, P.cyan } },
					LE = 1, Brightness = 2.8, ZOffset = 0.3 })
				add(p, { Name = "SE_Arc", Texture = TX.arcs, Flipbook = "4x4", FlipMode = "Random", Locked = true,
					ShapeStyle = "Surface", Rate = head and 5 or 9, Life = { 0.07, 0.13 }, Rotation = { -180, 180 },
					Size = { { 0, 0.8 }, { 1, 1.3 } }, Transparency = 0, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1,
					Brightness = 7, ZOffset = 0.5 })
			end
		end
		-- the energy shell: a ForceField-material copy of every limb, a tenth bigger, welded on; it turns the wearer into
		-- storm-blue moving energy (readable from the orbit camera, where flames are a few pixels) and flashes on the beat
		local shellF = Instance.new("Folder")
		shellF.Name = "SE_Shells"
		for _, p in ipairs(rig:GetChildren()) do
			if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 1 and p.Archivable
				and (p.Name == "Head" or p.Name:find("Torso") or p.Name:find("Arm") or p.Name:find("Leg") or p.Name:find("Hand")
					or p.Name:find("Foot")) then
				local sh = p:Clone()
				for _, c in ipairs(sh:GetChildren()) do c:Destroy() end
				sh.Name = "SE_Shell"
				sh.Anchored, sh.CanCollide, sh.CanQuery, sh.CanTouch, sh.Massless, sh.CastShadow = false, false, false, false, true, false
				sh.Size = p.Size * 1.1
				sh.Material = Enum.Material.ForceField
				sh.Color = SHELL_C
				sh.Transparency = 1
				sh.CFrame = p.CFrame
				if sh:IsA("MeshPart") then sh.TextureID = "" end
				local w = Instance.new("WeldConstraint")
				w.Part0, w.Part1 = p, sh
				w.Parent = sh
				sh.Parent = shellF
				table.insert(bodyShells, sh)
			end
		end
		shellF.Parent = rig
		table.insert(bodyInst, shellF)
		local headP = rig:FindFirstChild("Head")
		if headP and headP:IsA("BasePart") then
			local sz = headP.Size
			for _, sx in ipairs({ -1, 1 }) do
				local a = att(headP, "SE_Eye", CFrame.new(sx * sz.X * 0.105, sz.Y * 0.13, -sz.Z * 0.6))
				add(a, { Name = "SE_EyeGlow", Texture = TX.glowCore, Locked = true, Rate = 30, Life = { 0.06, 0.1 },
					Size = { { 0, 0.24 }, { 1, 0.3 } }, Transparency = 0, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1,
					Brightness = 12, ZOffset = 1.5 })
				add(a, { Name = "SE_EyeFlare", Texture = TX.glint, Locked = true, Rate = 10, Life = { 0.2, 0.3 },
					Rotation = { -15, 15 }, Size = { { 0, 0.5 }, { 0.5, 0.85 }, { 1, 0.5 } }, Transparency = { { 0, 0.2 }, { 1, 1 } },
					Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 6, ZOffset = 1.4 })
				-- light streaming back off the eyes, past the sides of the head
				add(a, { Name = "SE_EyeTrail", Texture = TX.glowCore, Direction = "Back", Rate = 55, Life = { 0.3, 0.45 },
					Speed = { 1.4, 2.2 }, Spread = 6, Accel = Vector3.new(0, 1.2, 0), Size = { { 0, 0.16 }, { 1, 0.02 } },
					Transparency = { { 0, 0.1 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.3, P.ice }, { 1, P.cyan } },
					LE = 1, Brightness = 6, ZOffset = 1.3 })
			end
		end
		for _, n in ipairs({ "Left Arm", "Right Arm", "LeftHand", "RightHand" }) do
			local arm = rig:FindFirstChild(n)
			if arm and arm:IsA("BasePart") then
				local y = n:find("Arm") and (-arm.Size.Y * 0.5 - 0.15) or 0
				local a = att(arm, "SE_Hand", CFrame.new(0, y, 0))
				add(a, { Name = "SE_HandOrb", Texture = TX.glowCore, Locked = true, Rate = 14, Life = { 0.1, 0.15 },
					Size = { { 0, 0.9 }, { 1, 1.1 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.ice } },
					LE = 1, Brightness = 6, ZOffset = 0.6 })
				add(a, { Name = "SE_HandSwirl", Texture = TX.swirlRingSmall4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 18,
					FlipRandomStart = true, Locked = true, Rate = 6, Life = { 0.25, 0.35 }, Rotation = { -180, 180 },
					RotSpeed = { 280, 360 }, Size = { { 0, 1.7 }, { 1, 1.3 } }, Transparency = { { 0, 1 }, { 0.3, 0.15 }, { 1, 1 } },
					Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 3, ZOffset = 0.55 })
				add(a, { Name = "SE_HandSpark", Texture = TX.spindle, Orientation = "VelocityParallel", Rate = 9,
					Life = { 0.2, 0.32 }, Speed = { 5, 11 }, Spread = 180, Drag = 2, Size = { { 0, 0.08 }, { 0.2, 0.3 }, { 1, 0.05 } },
					Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.cyan } }, LE = 1, Brightness = 10,
					ZOffset = 0.6 })
			end
		end
	end

	-- the light: module driven (base glow + lightning jumps)
	local light = Instance.new("PointLight")
	light.Name = "StormLight"
	light.Color = Kit.hex("#6fd8ff")
	light.Range = 40
	light.Brightness = 0
	light.Shadows = false
	light.Parent = fx:FindFirstChild("Column"):FindFirstChild("CrownAt")
	local lightKick = 0

	-- lightning sets
	local wall2 = fx:FindFirstChild("Column")
	local hostH = fx:GetAttribute("BoltHostH") or 0
	local bolts = {}
	for b = 1, 10 do
		local set = { a0 = wall2:FindFirstChild("BoltA" .. b), a1 = wall2:FindFirstChild("BoltB" .. b), endT = -1, segs = {} }
		set.pts = { set.a0 }
		for k = 1, M.BOLT_SEGS - 1 do table.insert(set.pts, wall2:FindFirstChild("BoltM" .. b .. "_" .. k)) end
		table.insert(set.pts, set.a1)
		for k = 1, M.BOLT_SEGS do
			table.insert(set.segs, { ink = wall2:FindFirstChild("BoltInk" .. b .. "_" .. k),
				glow = wall2:FindFirstChild("BoltGlow" .. b .. "_" .. k), core = wall2:FindFirstChild("BoltCore" .. b .. "_" .. k) })
		end
		set.spark = set.a1:FindFirstChild("BoltSpark")
		set.flash = set.a1:FindFirstChild("BoltFlash")
		set.ring = set.a1:FindFirstChild("BoltRing")
		set.dust = set.a1:FindFirstChild("BoltDust")
		set.cloud = set.a0:FindFirstChild("BoltCloud")
		bolts[b] = set
	end
	local rng = Random.new()
	local nextArc = 1.25
	-- the heartbeat: every beat a shock ring, a swirl wave, needles, every gyre ring flares, the column surges, a ground
	-- strike, and 0.12 s later the sky eye answers
	local BEAT = 1.6
	local nextBeat, beatT, skyAt = 1.6, nil, nil
	local gyroAt = {}
	local beatN, inhaleAt = 0, nil
	local function find(path)
		local o = fx
		for _, n in ipairs(path) do o = o and o:FindFirstChild(n) end
		return o
	end
	local pulse = {
		ring = find({ "Floor", "VortexC", "PulseRing" }), crisp = find({ "Floor", "VortexC", "PulseCrisp" }),
		swirl = find({ "Floor", "VortexC", "PulseSwirl" }), needle = find({ "Blast", "PulseNeedle" }),
		sky = find({ "SkyEye", "SkyC", "SkyPulse" }), gyro = {},
	}
	for i = 1, 4 do
		local e = find({ "Gyro" .. i, "GyroFlare" })
		if e then table.insert(pulse.gyro, e) end
	end
	local colW = {}
	for name, w in pairs({ ColCore = 1.5, ColBand = 4.2, ColGlow = 8 }) do
		local b = find({ "Column", name })
		if b then colW[b] = w end
	end
	local hostV = Vector3.new(0, hostH, 0)
	-- one bolt on a free set: kind "ground" (crown to floor), "branch" (off a ground bolt), "arc" (inside the wall)
	local function fire(p0, p1, dur, kind)
		local set
		for _, s in ipairs(bolts) do if s.endT < t then set = s break end end
		if not set then return end
		local dir = p1 - p0
		set.p0, set.p1 = p0, p1
		set.len = dir.Magnitude
		set.t0 = t
		set.dur = dur
		set.endT = t + dur
		set.ground = kind ~= "arc"
		set.wk = kind == "ground" and 1.7 or (kind == "branch" and 0.85 or 1.15)
		set.lastRoll = -1
		-- the end points stay put (the emitters sit on them); boltFrame moves the inner points
		set.a0.CFrame = axisCF(p0, dir)
		set.a1.CFrame = axisCF(p1, dir)
		for k = 1, #set.segs - 1 do set.pts[k + 1].CFrame = CFrame.new(p0 + dir * (k / #set.segs)) end
		for _, sg in ipairs(set.segs) do
			sg.ink.Enabled = true
			sg.glow.Enabled = true
			sg.core.Enabled = true
		end
		local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
		set.spark:Emit(kind == "ground" and 18 or (q >= 2 and 6 or 3))
		set.flash:Emit(1)
		if kind ~= "branch" then set.cloud:Emit(1) end
		if kind ~= "arc" then
			set.ring:Emit(1)
			set.dust:Emit(q >= 2 and 8 or 4)
		end
		lightKick = math.max(lightKick, kind == "ground" and 4 or 1.8)
	end
	local function strike(ground, aFix)
		local a = aFix or rng:NextNumber() * math.pi * 2
		if ground then
			-- from the lip of the funnel down the outside of the wall to the floor, with one fork
			local p0 = helixP(a, 20 + rng:NextNumber() * 7, 0.5) - hostV
			local p1 = helixP(a + rng:NextNumber(0.1, 0.3), 0.15, 1.5) - hostV
			fire(p0, p1, 0.32, "ground")
			local m = p0:Lerp(p1, rng:NextNumber(0.4, 0.6))
			local p2 = helixP(a + rng:NextNumber(-0.45, 0.45), 0.15, rng:NextNumber(-2, 4)) - hostV
			fire(m, p2, 0.24, "branch")
		else
			local h0 = 3 + rng:NextNumber() * 20
			local h1 = math.clamp(h0 + rng:NextNumber(-9, 9), 1, 27)
			local p0 = helixP(a, h0, rng:NextNumber(-1, 1.5)) - hostV
			local p1 = helixP(a + rng:NextNumber(0.5, 1), h1, rng:NextNumber(-1, 1.5)) - hostV
			fire(p0, p1, rng:NextNumber(0.14, 0.22), "arc")
		end
	end
	-- gyre arcs: lightning jumping between two rings of the gyre (points taken where the rings are this frame)
	local colPart = fx:FindFirstChild("Column")
	local gyros = {}
	for i = 1, 4 do
		local g = fx:FindFirstChild("Gyro" .. i)
		if g then table.insert(gyros, { part = g, r = g:GetAttribute("GyroR") or 25 }) end
	end
	local function ringPoint(g, th)
		local w = g.part.CFrame * Vector3.new(g.r * math.cos(th), 0, -g.r * math.sin(th))
		return colPart.CFrame:PointToObjectSpace(w)
	end
	local function gyroArc()
		if #gyros < 2 then return false end
		local i = rng:NextInteger(1, #gyros)
		local j = (i % #gyros) + 1
		local p0 = ringPoint(gyros[i], rng:NextNumber() * math.pi * 2)
		local best, bd
		for _ = 1, 10 do
			local p = ringPoint(gyros[j], rng:NextNumber() * math.pi * 2)
			local d = (p - p0).Magnitude
			if d > 4 and (not bd or d < bd) then best, bd = p, d end
		end
		if best and bd < 26 then
			fire(p0, best, rng:NextNumber(0.12, 0.2), "arc")
			return true
		end
		return false
	end
	-- the SURGE, every third beat: anticipation (the storm breathes in 0.42 s before), then everything at once, and
	-- the whole storm whirls faster for a moment
	local surgeT
	local surgeFx = {
		flash = find({ "Column", "Heart", "SurgeFlash" }), star = find({ "Column", "Heart", "SurgeStar" }),
		dome = find({ "Column", "Heart", "SurgeDome" }), domeInk = find({ "Column", "Heart", "SurgeDomeInk" }),
		dust = find({ "Blast", "SurgeDust" }), rocks = find({ "Floor", "VortexC", "SurgeRocks" }),
		sky = find({ "SkyEye", "SkyC", "SkyFlash" }), colBurst = find({ "Column", "CrownAt", "ColBurst" }),
		inNeedle = find({ "Inhale", "InhaleNeedle" }), inDust = find({ "Inhale", "InhaleDust" }),
		inRing = find({ "Floor", "Center", "InhaleRing" }),
		corePulse = find({ "Core", "CoreC", "CorePulse" }), coreFlash = find({ "Core", "CoreC", "CoreFlash" }),
	}
	local function emit(e, n)
		if e then e:Emit(n) end
	end
	local function surge()
		surgeT = t
		local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
		emit(surgeFx.flash, 1)
		emit(surgeFx.star, 1)
		emit(surgeFx.dome, 1)
		emit(surgeFx.domeInk, 1)
		emit(surgeFx.dust, q >= 2 and 36 or 18)
		emit(surgeFx.rocks, q >= 2 and 18 or 9)
		emit(surgeFx.sky, 1)
		emit(surgeFx.colBurst, 30)
		emit(surgeFx.coreFlash, 2)
		local a = rng:NextNumber() * math.pi * 2
		for k = 0, 3 do strike(true, a + k * math.pi / 2) end
		gyroArc()
		gyroArc()
		lightKick = math.max(lightKick, 9)
	end
	local inT
	local function inhale()
		inT = t
		local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
		emit(surgeFx.inNeedle, q >= 2 and 70 or 35)
		emit(surgeFx.inDust, q >= 2 and 20 or 10)
		emit(surgeFx.inRing, 1)
	end
	local function boltFrame(set)
		if set.endT < 0 then return end
		if t >= set.endT then
			for _, sg in ipairs(set.segs) do
				sg.ink.Enabled = false
				sg.glow.Enabled = false
				sg.core.Enabled = false
			end
			set.endT = -1
			return
		end
		local u = (t - set.t0) / set.dur
		-- a new jagged shape about 30 times a second (in effect time): inner points pushed off the line at random
		local slot = math.floor((t - set.t0) * 30)
		if slot ~= set.lastRoll then
			set.lastRoll = slot
			local n = #set.segs
			local d = set.p1 - set.p0
			local du = d.Unit
			local amp = set.len * 0.12
			for k = 1, n - 1 do
				local r = Vector3.new(rng:NextNumber(-1, 1), rng:NextNumber(-1, 1), rng:NextNumber(-1, 1))
				r -= du * r:Dot(du)
				set.pts[k + 1].CFrame = CFrame.new(set.p0 + d * (k / n) + r * amp)
			end
		end
		local first = u < 0.22
		local wk = set.wk or 1
		local fade = u > 0.7 and (u - 0.7) / 0.3 or 0
		local cw, gw, iw = (first and 2.2 or 1.1) * wk, (first and 5 or 3) * wk, 1.9 * wk
		local ct = NumberSequence.new(fade)
		local gt = NumberSequence.new(0.35 + 0.65 * fade)
		local it = NumberSequence.new(0.1 + 0.9 * fade)
		for k, sg in ipairs(set.segs) do
			local taper = set.ground and (1 - 0.3 * (k - 1) / #set.segs) or 1
			sg.core.Width0, sg.core.Width1 = cw * taper, cw * taper
			sg.core.Brightness = first and 9 or 6
			sg.core.Transparency = ct
			sg.glow.Width0, sg.glow.Width1 = gw * taper, gw * taper
			sg.glow.Transparency = gt
			sg.ink.Width0, sg.ink.Width1 = iw * taper, iw * taper
			sg.ink.Transparency = it
		end
	end
	local h = { stopped = false, fx = fx, target = target }
	local conn
	local finished = false
	local function finish()
		if finished then return end
		finished = true
		if conn then conn:Disconnect() conn = nil end
		if hl then
			local th = hl
			TweenService:Create(th, TweenInfo.new(0.4 / speed), { FillTransparency = 1, OutlineTransparency = 1 }):Play()
			task.delay(0.45 / speed, function() th:Destroy() end)
		end
		if rig and lev > 0 and levHome then rig:PivotTo(levHome) end
		fx:Destroy()
		for _, i in ipairs(bodyInst) do i:Destroy() end
		if active[target] == h then active[target] = nil end
	end
	local loop = Kit.loop(fx, { quality = opts.quality, speed = speed, onDone = finish })
	local stopT
	-- THE TEMPEST HEART (se4): the module moves the electrons, the constellation orbs and every tendril and link point
	local corePos = Vector3.new(0, M.CORE_H, 0) -- column space (the column never turns)
	local elecs, ringBeams = {}, {}
	for i, nm in ipairs({ "CoreRing1", "CoreRing2", "CoreRing3", "BodyRing1", "BodyRing2" }) do
		local car = fx:FindFirstChild(nm)
		if car then
			local r, ew = car:GetAttribute("RingR") or 5, car:GetAttribute("ElecW") or 5
			for e = 1, 2 do
				local ea = car:FindFirstChild("Electron" .. e)
				if ea then table.insert(elecs, { a = ea, r = r, w = ew, p0 = i * 1.3 + (e - 1) * math.pi }) end
			end
			for _, b in ipairs(car:GetChildren()) do
				if b:IsA("Beam") and i <= 3 then table.insert(ringBeams, { b = b, w = b.Name == "CoreRingBeam" and 1.25 or 0.32 }) end
			end
		end
	end
	local orbs = {}
	for i = 1, 6 do orbs[i] = colPart:FindFirstChild("ConOrb" .. i) end
	local links = {}
	for l, pair in ipairs(M.LINKS) do
		local L = { a = pair[1], b = pair[2], star = l > 6, pts = {}, segs = {}, jag = {} }
		for k = 1, M.CON_SEGS - 1 do
			L.pts[k] = colPart:FindFirstChild("ConP" .. l .. "_" .. k)
			L.jag[k] = Vector3.zero
		end
		for k = 1, M.CON_SEGS do
			table.insert(L.segs, { glow = colPart:FindFirstChild("ConGlow" .. l .. "_" .. k),
				core = colPart:FindFirstChild("ConCore" .. l .. "_" .. k) })
		end
		links[l] = L
	end
	local tends = {}
	for i = 1, M.TEND_N do
		local T = { pts = {}, segs = {}, jag = {}, ph = i * 1.93, a0 = (i - 2) * math.pi * 2 / (M.TEND_N - 1) }
		for k = 0, M.TEND_SEGS do
			T.pts[k] = colPart:FindFirstChild("TendP" .. i .. "_" .. k)
			T.jag[k] = Vector3.zero
		end
		for k = 1, M.TEND_SEGS do
			table.insert(T.segs, { glow = colPart:FindFirstChild("TendGlow" .. i .. "_" .. k),
				core = colPart:FindFirstChild("TendCore" .. i .. "_" .. k) })
		end
		tends[i] = T
	end
	local lastJag, centreOn = -1, false
	local function perp(d)
		local u = d.Unit
		local a = math.abs(u.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
		local p1 = u:Cross(a).Unit
		return p1, u:Cross(p1)
	end
	-- points of a chain from p0 to p1: a slow bend (two sine waves, zero at the ends) plus a jag re-rolled 22 times a
	-- second; pts[0] and pts[n] are set only when the chain owns them (the hexagram links end on the orbs)
	local function chain(pts, jag, p0, p1, n, bend, ph, roll, jamp)
		local d = p1 - p0
		local len = d.Magnitude
		if len < 1e-3 then return end
		local u1, u2 = perp(d)
		if pts[0] then pts[0].Position = p0 end
		if pts[n] then pts[n].Position = p1 end
		for k = 1, n - 1 do
			local f = k / n
			if roll then jag[k] = (u1 * rng:NextNumber(-1, 1) + u2 * rng:NextNumber(-1, 1)) * len * jamp end
			local env = math.sin(math.pi * f)
			local b = (u1 * math.sin(t * 2.3 + ph + k * 1.1) + u2 * math.cos(t * 1.7 + ph * 1.3 + k * 0.7)) * bend * env
			pts[k].Position = p0 + d * f + b + jag[k]
		end
	end
	local function chainLook(segs, gw, cw, bright, taper)
		for k, sg in ipairs(segs) do
			local tp = 1 - taper * (k - 1) / #segs
			sg.glow.Width0, sg.glow.Width1 = gw * tp, gw * tp
			sg.core.Width0, sg.core.Width1 = cw * tp, cw * tp
			sg.core.Brightness = bright
		end
	end
	local function chainEnable(segs, on)
		for _, sg in ipairs(segs) do
			sg.glow.Enabled = on
			sg.core.Enabled = on
		end
	end
	local function centreFrame()
		for _, e in ipairs(elecs) do
			local ph = e.p0 + e.w * spinT
			e.a.Position = Vector3.new(e.r * math.cos(ph), 0, -e.r * math.sin(ph))
		end
		local k0 = math.clamp((t - 0.9) / 0.5, 0, 1)
		if stopT then k0 *= math.clamp(1 - (t - stopT) / 0.4, 0, 1) end
		local on = k0 > 0.01
		if on ~= centreOn then
			centreOn = on
			for _, L in ipairs(links) do chainEnable(L.segs, on) end
			for _, T in ipairs(tends) do chainEnable(T.segs, on) end
		end
		if not on then return end
		local env = beatT and math.exp(-(t - beatT) * 6) or 0
		local se = surgeT and math.exp(-(t - surgeT) * 3) or 0
		-- the inhale pulls the constellation and the tendrils into the heart; the surge throws them out again
		local pull = 0
		if inT and (not surgeT or surgeT < inT) then
			pull = math.clamp((t - inT) / 0.38, 0, 1)
			pull *= pull
		end
		local slot = math.floor(t * 22)
		local roll = slot ~= lastJag
		lastJag = slot
		-- the constellation: a hexagram of six orbs that faces the viewer (a sigil hung just behind the heart), turning
		-- in its own plane and breathing; on the server it stands in a fixed upright plane
		local R = (13 + 0.7 * math.sin(t * 1.3)) * (1 - 0.45 * pull) * (1 + 0.35 * se) * k0
		local right, upv, look = Vector3.xAxis, Vector3.yAxis, Vector3.zAxis
		local cam = RunService:IsClient() and workspace.CurrentCamera
		if cam then
			local lk = corePos - colPart.CFrame:PointToObjectSpace(cam.CFrame.Position)
			local rt = lk:Cross(Vector3.yAxis)
			if lk.Magnitude > 1e-3 and rt.Magnitude > 1e-3 then
				look = lk.Unit
				right = rt.Unit
				upv = right:Cross(look).Unit
			end
		end
		local opos = {}
		for i = 1, 6 do
			local ph = (i - 1) * math.pi / 3 + spinT * 0.55
			local p = corePos + look * (2.5 + 1.2 * math.sin(ph * 2 + t)) + (right * math.cos(ph) + upv * math.sin(ph)) * R
			opos[i] = p
			orbs[i].Position = p
		end
		local lw = k0 * (1 + 1.2 * env + 1.6 * se)
		for _, L in ipairs(links) do
			chain(L.pts, L.jag, opos[L.a], opos[L.b], M.CON_SEGS, L.star and 0.8 or 0.5, L.a * 0.9, roll, 0.07)
			chainLook(L.segs, (L.star and 2.4 or 3) * lw, (L.star and 0.65 or 0.9) * lw, (L.star and 4 or 5.5) * (1 + env), 0)
		end
		-- the tendrils
		local bodyTop = bodyPart and (colPart.CFrame:PointToObjectSpace(bodyPart.Position) + Vector3.new(0, bodyPart.Size.Y * 0.42, 0))
		local tw = k0 * (1 + 1.3 * env + 2.2 * se)
		for i, T in ipairs(tends) do
			local p0, p1
			if i == 1 then
				p0 = corePos - Vector3.new(0, 1.8, 0)
				p1 = bodyTop or (corePos - Vector3.new(0, 8, 0))
			else
				local a = T.a0 + 0.42 * t + 0.5 * math.sin(t * 0.7 + T.ph)
				local hEnd = 13 + 10 * math.sin(t * 0.41 + T.ph * 1.3)
				local pw = helixP(a, hEnd, -1.5)
				local dir = (pw - corePos).Unit
				p0 = corePos + dir * 1.9
				p1 = p0:Lerp(pw, (1 - 0.62 * pull) * (0.85 + 0.15 * math.sin(t * 3.1 + T.ph)) * k0)
			end
			chain(T.pts, T.jag, p0, p1, M.TEND_SEGS, i == 1 and 0.6 or 2.2, T.ph, roll, i == 1 and 0.06 or 0.055)
			local flick = 0.8 + 0.4 * rng:NextNumber()
			chainLook(T.segs, 2.2 * tw, 0.5 * tw * flick, 5 * flick * (1 + env), 0.45)
		end
		-- the gyroscope rings swell on every beat and on a surge
		if t > 1.4 and not stopT then
			for _, rb in ipairs(ringBeams) do
				local w = rb.w * (1 + 1.6 * env + 2 * se)
				rb.b.Width0, rb.b.Width1 = w, w
			end
		end
	end
	-- THE STORM'S EYE (se5): lids open and squint, the iris glances about, lightning crawls along the lids
	local eyeRig = fx:FindFirstChild("EyeRig")
	local eyeP, lidBeams, pupilBeams, lidChains, scleraBeams = {}, {}, {}, {}, {}
	local eyeFx = {}
	local eyeOpen, eyeK = 0, 0
	local gaze, gazeT, gazeNext = Vector3.zero, Vector3.zero, 2
	if eyeRig then
		for _, n in ipairs({ "LidUM", "LidLM", "EyeC", "PupilT", "PupilC", "PupilB", "Catch" }) do eyeP[n] = eyeRig:FindFirstChild(n) end
		for _, b in ipairs(eyeRig:GetChildren()) do
			if b:IsA("Beam") then
				if b.Name:match("^Lid[GSC]") then table.insert(lidBeams, { b = b, half = b:GetAttribute("Half") }) end
				if b.Name:match("^Sclera") then table.insert(scleraBeams, { b = b, w0 = b:GetAttribute("W0"), w1 = b:GetAttribute("W1") }) end
				if b.Name:match("^Pupil") then
					table.insert(pupilBeams, { b = b, half = b:GetAttribute("Half"), dark = b.Name:match("Dark") ~= nil })
				end
			end
		end
		for _, lid in ipairs({ "U", "L" }) do
			local C = { upper = lid == "U", pts = {}, segs = {}, jag = {} }
			for k = 0, M.LID_SEGS do
				C.pts[k] = eyeRig:FindFirstChild("LidBolt" .. lid .. k)
				C.jag[k] = Vector3.zero
			end
			for k = 1, M.LID_SEGS do
				table.insert(C.segs, { glow = eyeRig:FindFirstChild("LidBoltGlow" .. lid .. k),
					core = eyeRig:FindFirstChild("LidBoltCore" .. lid .. k) })
			end
			table.insert(lidChains, C)
		end
		eyeFx = { pulse = find({ "EyeRig", "EyeC", "IrisPulse" }), flash = find({ "EyeRig", "EyeC", "EyeFlash" }),
			shock = find({ "EyeRig", "EyeC", "EyeShock" }) }
	end
	local EA = math.rad(40)
	local function bez(p0, p1, p2, p3, s)
		local u = 1 - s
		return p0 * (u * u * u) + p1 * (3 * u * u * s) + p2 * (3 * u * s * s) + p3 * (s * s * s)
	end
	-- a point on a lid (u from the left corner 0 to the right corner 1), in the eye rig's space
	local function lidPoint(upper, u, open)
		local sgn = upper and 1 or -1
		local mirror = u > 0.5
		local s = mirror and (1 - u) * 2 or u * 2
		local P0 = Vector3.new(-M.EYE_W, 0, 0)
		local P1 = P0 + Vector3.new(math.cos(EA), math.sin(EA) * sgn, 0) * (M.EYE_C1 * open)
		local P3 = Vector3.new(0, (upper and M.EYE_UP or -M.EYE_LO) * open, 0)
		local P2 = P3 - Vector3.new(M.EYE_C2, 0, 0)
		local p = bez(P0, P1, P2, P3, s)
		if mirror then p = Vector3.new(-p.X, p.Y, p.Z) end
		return p
	end
	local eyeJag = -1
	local function eyeFrame(dt)
		if not eyeRig then return end
		eyeK = math.clamp((t - 1.3) / 0.45, 0, 1)
		eyeK = 1 - (1 - eyeK) ^ 3
		if stopT then eyeK *= math.clamp(1 - (t - stopT) / 0.35, 0, 1) end
		local env = beatT and math.exp(-(t - beatT) * 6) or 0
		local se = surgeT and math.exp(-(t - surgeT) * 2.5) or 0
		local pull = 0
		if inT and (not surgeT or surgeT < inT) then
			pull = math.clamp((t - inT) / 0.38, 0, 1)
			pull *= pull
		end
		eyeOpen = math.max((1 + 0.04 * math.sin(t * 1.7) - 0.15 * pull + 0.3 * se) * eyeK, 0.02)
		-- the lids
		eyeP.LidUM.Position = Vector3.new(0, M.EYE_UP * eyeOpen, 0)
		eyeP.LidLM.Position = Vector3.new(0, -M.EYE_LO * eyeOpen, 0)
		local c1 = M.EYE_C1 * eyeOpen
		for _, lb in ipairs(lidBeams) do
			if lb.half == 1 then lb.b.CurveSize0 = c1 else lb.b.CurveSize1 = c1 end
		end
		if t > 1.8 and not stopT then
			for _, sb in ipairs(scleraBeams) do
				sb.b.Width0, sb.b.Width1 = sb.w0 * 27 * eyeOpen, sb.w1 * 27 * eyeOpen
			end
		end
		-- the glance: a quick saccade to a new point every 0.7-1.8 s; a surge makes it stare straight out
		if t >= gazeNext then
			gazeT = Vector3.new(rng:NextNumber(-1.8, 1.8), rng:NextNumber(-0.7, 0.7), 0)
			gazeNext = t + rng:NextNumber(0.7, 1.8)
		end
		if se > 0.3 then gazeT = Vector3.zero end
		gaze = gaze:Lerp(gazeT, math.min(1, dt * speed * 14))
		eyeP.EyeC.Position = gaze
		eyeP.PupilT.Position = gaze + Vector3.new(0, 3.9, 0)
		eyeP.PupilC.Position = gaze
		eyeP.PupilB.Position = gaze - Vector3.new(0, 3.9, 0)
		eyeP.Catch.Position = gaze + Vector3.new(-1.7, 1.7, 0)
		-- the pupil narrows on the inhale and flares on a beat and a surge
		local dil = math.max(0.35, 1 + 0.35 * env + 0.9 * se - 0.45 * pull)
		for _, pb in ipairs(pupilBeams) do
			local full = (pb.dark and 2.1 or 3.4) * dil
			local tip = pb.dark and 0.12 or 0.4
			if pb.half == 1 then
				pb.b.Width0, pb.b.Width1 = tip, full
			else
				pb.b.Width0, pb.b.Width1 = full, tip
			end
		end
		-- lightning along the lids
		local on = eyeK > 0.05
		local slot = math.floor(t * 20)
		local roll = slot ~= eyeJag
		eyeJag = slot
		for _, C in ipairs(lidChains) do
			for _, sg in ipairs(C.segs) do
				if sg.glow.Enabled ~= on then
					sg.glow.Enabled = on
					sg.core.Enabled = on
				end
			end
			if on then
				local n = M.LID_SEGS
				local out = C.upper and 0.6 or -0.5
				for k = 0, n do
					if roll and k > 0 and k < n then
						C.jag[k] = Vector3.new(rng:NextNumber(-0.5, 0.5), rng:NextNumber(-0.6, 0.6), 0)
					end
					local p = lidPoint(C.upper, k / n, eyeOpen)
					C.pts[k].Position = p + Vector3.new(0, out * math.sin(math.pi * k / n), 0) + C.jag[k]
				end
				local flick = 0.75 + 0.5 * rng:NextNumber()
				for _, sg in ipairs(C.segs) do
					local gw, cw = 1.2 * (1 + env + se), 0.3 * flick * (1 + 0.6 * env)
					sg.glow.Width0, sg.glow.Width1 = gw, gw
					sg.core.Width0, sg.core.Width1 = cw, cw
				end
			end
		end
	end
	-- lightning lashes off the upper lid (bolts from the column's sets, placed in the column's space)
	local function lash(u, len)
		local lp = lidPoint(true, u, eyeOpen)
		local w0 = eyeRig.CFrame:PointToWorldSpace(lp + Vector3.new(0, 0.4, 0))
		local w1 = eyeRig.CFrame:PointToWorldSpace(Vector3.new(lp.X * 1.3, lp.Y + len, rng:NextNumber(-1, 1)))
		fire(colPart.CFrame:PointToObjectSpace(w0), colPart.CFrame:PointToObjectSpace(w1), 0.22, "arc")
	end
	local function eyeBeat()
		if not eyeRig or eyeK < 0.5 then return end
		emit(eyeFx.pulse, 1)
		lash(0.2 + rng:NextNumber() * 0.12, 5 + rng:NextNumber() * 3)
		lash(0.68 + rng:NextNumber() * 0.12, 5 + rng:NextNumber() * 3)
	end
	local function eyeSurge()
		if not eyeRig or eyeK < 0.5 then return end
		emit(eyeFx.flash, 1)
		emit(eyeFx.shock, 1)
		for _, u in ipairs({ 0.15, 0.35, 0.65, 0.85 }) do lash(u, 7 + rng:NextNumber() * 4) end
	end
	local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
	conn = signal:Connect(function(dt)
		t += dt * speed
		if rig and lev > 0 and levHome then
			local up = math.clamp((t - 0.5) / 0.9, 0, 1)
			up = 1 - (1 - up) ^ 3
			if stopT then up *= math.clamp(1 - (t - stopT) / 0.45, 0, 1) end
			rig:PivotTo(levHome * CFrame.new(0, lev * up + 0.22 * up * math.sin(t * 1.9), 0))
		end
		local sEnv = surgeT and math.exp(-(t - surgeT) * 2.2) or 0
		spinT += dt * speed * (1 + 1.8 * sEnv)
		place(spinT)
		local wantBody = t > 0.6 and not stopT
		if wantBody ~= bodyOn then
			bodyOn = wantBody
			for _, e in ipairs(bodyFx) do e.Enabled = wantBody end
		end
		if #bodyShells > 0 then
			local k = math.clamp((t - 0.6) / 0.5, 0, 1)
			if stopT then k *= math.clamp(1 - (t - stopT) / 0.4, 0, 1) end
			local hot = math.min(1, (beatT and math.exp(-(t - beatT) * 6) or 0) + (surgeT and math.exp(-(t - surgeT) * 3) or 0))
			local col = SHELL_C:Lerp(SHELL_HOT, hot)
			for _, sh in ipairs(bodyShells) do
				sh.Transparency = 1 - 0.92 * k
				sh.Color = col
			end
		end
		-- light: in with the ignition, out with the collapse, jumps on every bolt
		local base = 1.3 * math.clamp((t - 0.5) / 0.4, 0, 1)
		if stopT then base *= math.clamp(1 - (t - stopT) / 0.5, 0, 1) end
		lightKick = math.max(0, lightKick - dt * speed * 14)
		light.Brightness = base + lightKick + 0.12 * math.sin(t * 7.3) + 0.08 * math.sin(t * 13.1 + 1)
		-- lightning
		if not stopT then
			if t >= nextArc then
				if rng:NextNumber() > 0.5 or not gyroArc() then strike(false) end
				nextArc = t + rng:NextNumber(0.18, 0.55)
			end
			if t >= nextBeat then
				beatT = t
				beatN += 1
				nextBeat = t + BEAT + rng:NextNumber(-0.08, 0.08)
				if beatN % 3 == 0 then
						surge()
						eyeSurge()
					end
				if (beatN + 1) % 3 == 0 then inhaleAt = nextBeat - 0.42 end
				local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
				pulse.ring:Emit(1)
				pulse.crisp:Emit(1)
				pulse.swirl:Emit(1)
				pulse.needle:Emit(q >= 2 and 36 or 18)
				emit(surgeFx.corePulse, 1)
				emit(surgeFx.coreFlash, 1)
				eyeBeat()
				for gi, e in ipairs(pulse.gyro) do gyroAt[gi] = t + 0.05 + 0.07 * gi end
				skyAt = t + 0.12
				strike(true)
				lightKick = math.max(lightKick, 4.5)
			end
			for gi, at in pairs(gyroAt) do
				if t >= at then
					gyroAt[gi] = nil
					pulse.gyro[gi]:Emit(1)
				end
			end
			if inhaleAt and t >= inhaleAt then
				inhaleAt = nil
				inhale()
			end
			if skyAt and t >= skyAt then
				skyAt = nil
				pulse.sky:Emit(1)
			end
			local env = beatT and math.exp(-(t - beatT) * 7) or 0
			if t > 1.2 then
				for b, w in pairs(colW) do
					local se = surgeT and math.exp(-(t - surgeT) * 4) or 0
					b.Width0 = w * (1 + 1.4 * env + 2.6 * se)
					b.Width1 = w * (1 + 1.4 * env + 2.6 * se)
				end
			end
			if hl and t > 0.9 then hl.OutlineColor = HL_C:Lerp(Color3.new(1, 1, 1), env) end
		end
		for _, set in ipairs(bolts) do boltFrame(set) end
		centreFrame()
		eyeFrame(dt)
	end)

	function h.Stop(self, hard: boolean?)
		if finished then return end
		if hard then
			loop:Stop(true)
			finish()
			return
		end
		if self.stopped then return end
		self.stopped = true
		stopT = t
		loop:Stop()
	end
	active[target] = h
	return h
end

function M.stop(target, hard)
	local h = active[target]
	if h then h:Stop(hard) end
end

----------------------------------------------------------------------------------------------------
-- demo and review helpers (client)
----------------------------------------------------------------------------------------------------
local demoRig
function M.demo(opts)
	opts = opts or {}
	M.reset()
	local stage = workspace:FindFirstChild("VFXDemoStage")
	local src = stage and stage:FindFirstChild("Caster")
	assert(src, "StormEye.demo needs workspace.VFXDemoStage.Caster (DemoStage.build)")
	local rig = src:Clone()
	rig.Name = "StormEyeDummy"
	local pivot = src:GetPivot()
	local cf, size = src:GetBoundingBox()
	local lift = pivot.Position.Y - (cf.Position.Y - size.Y / 2)
	rig:PivotTo(CFrame.new(M.DEMO_AT + Vector3.new(0, lift, 0)) * CFrame.Angles(0, math.rad(opts.yaw or 0), 0))
	rig.Parent = workspace
	demoRig = rig
	local h = M.start(rig, opts)
	return h, rig
end

local SHOTS = {
	wide = { Vector3.new(0, 15, 66), Vector3.new(0, 11, 0), 70 },
	low = { Vector3.new(0, 5, 52), Vector3.new(0, 12, 0), 70 },
	high = { Vector3.new(0, 44, 62), Vector3.new(0, 6, 0), 70 },
	close = { Vector3.new(0, 6, 24), Vector3.new(0, 6, 0), 70 },
	side = { Vector3.new(58, 12, 30), Vector3.new(0, 11, 0), 70 },
	far = { Vector3.new(0, 20, 110), Vector3.new(0, 14, 0), 70 },
}
function M.shot(name, at)
	local s = SHOTS[name or "wide"] or SHOTS.wide
	at = at or M.DEMO_AT
	local cam = workspace.CurrentCamera
	cam.CameraType = Enum.CameraType.Scriptable
	cam.FieldOfView = s[3]
	cam.CFrame = CFrame.lookAt(at + s[1], at + s[2])
	return cam.CFrame
end

-- a slow orbit for filming: seconds for a full turn, radius, height, look height
function M.orbit(opts)
	opts = opts or {}
	local at = opts.at or M.DEMO_AT
	local cam = workspace.CurrentCamera
	cam.CameraType = Enum.CameraType.Scriptable
	cam.FieldOfView = opts.fov or 70
	local t = 0
	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		t += dt * (opts.speed or 1)
		local a = (opts.a0 or math.pi / 2) + t / (opts.period or 24) * math.pi * 2
		local r = opts.radius or 64
		local pos = at + Vector3.new(r * math.cos(a), opts.height or 14, r * math.sin(a))
		cam.CFrame = CFrame.lookAt(pos, at + Vector3.new(0, opts.look or 11, 0))
	end)
	M._orbit = conn
	return function() if conn then conn:Disconnect() end end
end

function M.reset()
	if M._orbit then M._orbit:Disconnect() M._orbit = nil end
	local list = {}
	for _, h in pairs(active) do table.insert(list, h) end
	for _, h in ipairs(list) do pcall(h.Stop, h, true) end
	table.clear(active)
	if demoRig then demoRig:Destroy() demoRig = nil end
end

function M.estimate(q)
	return Kit.estimate(getTemplate(), q or 3)
end

return M
