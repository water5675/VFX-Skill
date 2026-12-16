--!nonstrict
--[[
	DemoAura ("Jadefire"): the awakened form of a third-person combat game, worn by a character.
	Part of the roblox-high-end-vfx-creator skill (examples/).  Key DEMO-AURA.  Documentation: DemoAura.md.
	Source marker (checked after every push): DEMOAURA-B20 (rebuild from zero, 2026-12-05; the rejected "Verdant
	Crown" is kept in demos/rejected/)
	Sizes: a ParticleEmitter's Size is the HALF-width of its quad.  Every size here was tuned on film beside the
	reference auras of the reference place (R6-AURA, GALACTIC-AURA, KING-AURA, LQ-SAIYAN).

	Use: a state the player earns in a fight and triggers on purpose; it lasts up to 45 s while a meter drains.
	Every other player must see WHO is awakened from 30-60 studs in a group of bodies, and roughly how much is left.
	The wearer plays it from a camera ~10 studs behind the shoulder.  It has no hit area.

	What it is: a living spirit flame made of light, with the BODY INSIDE it.  Six tiers, all present in every
	steady frame (categories/auras.md):
		1 skin     light on the body itself: strands of light flowing up the four faces of every limb (beams), steam
		           above them, small wisps, and a jade rim + tint on the whole body (Highlight)
		2 volume   the flame: tongues born at the feet rising fast past the head, a white-hot core column behind the
		           spine, a flickering flame outline, a saturated jade cloud behind, wisps tearing off the top
		3 floor    a 3.5-stud disc you can see the ground through: a deep emerald shade, two fine rims, a fast turning
		           swirl, expanding ripples, a slow counter-turning seal, short flames licking up from the rim, an
		           emerald light pool, and (full meter only) flame spikes shooting out along the ground to 6 studs
		4 orbit    three crescents: half-circle ribbons of flowing light (beams) that sweep round the body at knee,
		           chest and crown height, each at its own rate, bright head first; two motes on trails; a slow
		           pulse ring behind the chest
		5 sparkle  embers rising from the disc, sparks that leap and fall back, fast thin lines, twinkling stars, pops
		6 light    one jade PointLight at the chest

	Colour script: white / pale mint cores -> vivid jade and emerald body -> deep teal-black only as grounding (floor
	shade, the cloud behind).  Nothing opaque, no hard-edged object.

	Meter (handle:SetIntensity 1 .. 0): the CRESCENT COUNT is the readout (3 above 2/3, 2 above 1/3, then 1; the
	crown crescent and the ground spikes belong to a full meter), the flame is tall (2-3 studs over the head) when
	full and head-high at half, the motes leave at 1/3.
	Last 3 s (<= 3/45, or handle:Ending(true)): the flame gutters low (waist), irregular brightness dips, the colour
	drains to grey-teal, one crescent is left and flickers, ash FALLS instead of embers rising.
	Surge (handle:Surge(), a landed hit): a white-hot column flare, a floor ripple, the crescents whip round for 0.4 s.
	Timed end (handle:Stop()): on purpose and in order: the crescents close into thin circles that contract into the body, the flame sinks (0.42 s),
	the skin light closes, the floor rim closes onto the feet with a glint (0.9 s in all).
	Break (handle:Break(), death or a forced cancel): sudden: everything is gone on that frame, a dark teal puff,
	dead embers and grey wisps fall; no glow.
	Start-up, in layers: skin 0.00 -> core 0.18 -> flame 0.28 -> outline 0.40 -> floor 0.50-0.80 -> crescents 0.80 / 0.95
	/ 1.10 -> steady at 1.2 s.
	Movement: the flame leans back against the motion; wisps, embers and ash are not locked and trail behind.

	Interface
		Demo.build(force?)               templates DEMO-AURA, -SURGE, -BREAK under ReplicatedStorage.VFXSkill.Effects
		Demo.start(character, opts)      client; opts.quality 1..3, opts.intensity (meter, default 1), opts.viewer
		                                 "self"|"other", opts.speed (review only), opts.only (tier name or list of tier
		                                 names: skin, volume, floor, orbit, sparkle, light) -> handle
		    handle:Stop(hard?)  handle:Break()  handle:Surge()  handle:SetIntensity(x)  handle:Ending(on?)
		    handle.instance  handle.stopped  handle.viewer  handle.ending
		Demo.stop(character, hard?)
		Demo.play(opts)                  DemoRunner contract: toggles the aura on the stage Caster
		Demo.reset()                     hard-stops every aura, stops the walk, puts the Caster back
		Demo.walk(rig, opts)             review helper: hand-keyed run cycle on a circle or a line
		Demo.capture                     spec fields for VFXCapture.film

	LIFECYCLE 2 (2026-12-05, behaviour only, templates and BUILD 20 untouched): after a soft Stop() the instances go
	when the last particle that can still be alive has ended (counted from the layers that play at this quality),
	not after the longest lifetime in the template (the floor seal's 3.2 s, although the seal is cleared when the
	outro starts); a crescent ribbon is not Enabled while its width is 0 (before it opens, after it closes) and the
	skin rim Highlight is switched off when its fade-out is over.  Measured on film at quality 3 (batch lp3a): the
	last visible pixel of the timed end is 1.65 s (dark backdrop) to 1.81 s (place) after Stop(), not 0.9 s: the
	closing glint is at 0.9 s, the last wisps and the cloud's glow thin out after it.  Instances removed: 2.3 s after
	Stop() (before: 3.7 s).  One Demo.start costs 4.5 to 8.7 ms (template clone 3.6 ms + parenting 1.4 ms, 285
	instances: 267 cloned + 18 welds); no pre-warm, because start() fits the clone to its wearer.
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local VFXSkill = ReplicatedStorage:WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Demo = {}
Demo.KEY = "DEMO-AURA"
Demo.TITLE = "Jadefire (awakened spirit flame)"
Demo.ORDER = 3
Demo.BUILD = 20 -- bump when the layer set changes: build() then replaces the saved template
Demo.MARK = "DEMOAURA-B20"
Demo.LIFECYCLE = 2 -- start / stop / failure behaviour (2026-12-05); the look is Demo.BUILD

----------------------------------------------------------------------------------------------------
-- TEXTURES: every one is a texture of the reference place, used by asset id (skill/assets/reference_textures.json).
-- { id, what it is, layout, which reference effect uses it }
----------------------------------------------------------------------------------------------------
local TX = {
	strands = { "1246346065", "bright braided vertical strands (beam strip)", "strip", "AQUA-AURA" },
	steam = { "107728113301604", "wide tile of vertical wavy streaks (beam strip)", "strip", "R6-AURA" },
	tongue = { "8133845150", "one pointed flame tongue", "single", "LQ-SAIYAN" },
	crackle = { "17006181290", "thin jagged energy streaks", "4x4", "LQ-SAIYAN, CARNAGE" },
	outline = { "116213970344441", "hollow flame outline", "2x2", "LQ-SAIYAN" },
	puff = { "13013256540", "white wispy puffs", "4x4", "KING-AURA, LQ-SAIYAN and four more" },
	wisp = { "135579750139927", "grey wisps that dissolve", "4x4", "KING-AURA" },
	blob = { "100867778640864", "white flame-like blobs", "4x4", "AQUA-PART" },
	smoke = { "7216852031", "textured dark smoke puff", "single", "R6-AURA, ORB, CARNAGE" },
	glow = { "6673021984", "wide soft glow", "single", "JOYBOY, CARNAGE, MONARCH" },
	ring = { "16877946118", "clean bright thin ring", "single", "LQ-FLAMECROWN" },
	seal = { "71046177668087", "ornate filigree ring", "single", "LQ-FLAMECROWN" },
	arcRing = { "133073163609304", "ring made of sparkling arcs", "single", "LQ-FLAMECROWN" },
	swirl = { "13367229656", "two-crescent swirl", "single", "KING-AURA, ARZIE" },
	ripple = { "16877839414", "ring outlines growing", "4x4", "KING-AURA" },

	dot = { "8030760338", "small bright dot", "single", "R6-AURA" },
	spindle = { "106048361727685", "thin pointed spindle with a bright core", "single", "GALACTIC-AURA, AQUA-PART" },
	sparkle = { "89272816038619", "four-point sparkles", "4x4", "GALACTIC-AURA" },
	glint = { "73245886600206", "four-point glint", "single", "KING-AURA" },
}
local T = {}
for k, v in pairs(TX) do T[k] = "rbxassetid://" .. v[1] end
Demo.TEXTURES = TX

-- palette: light as the material
local C = {
	-- jade and emerald sit at hue 140-146: additive layers over a blue sky drift toward cyan, and at hue 153+ the
	-- whole aura read as teal / aqua on film
	white = "#f4fff6", mint = "#c2ffd2", jade = "#35ee7e", emerald = "#10c458", deep = "#078a42",
	teal = "#04443a", ink = "#021c18", ash = "#9cc4ba", ashDeep = "#3f6a62",
}

local FLOOR_Y = -3.0 -- template floor below the HumanoidRootPart (standard R15: HipHeight 2 + half the root 1)
local HEAD_Y = 2.3 -- template top of the head over the root (moved to the real head at start)
local ENDING_AT = 3 / 45 -- the last 3 s of a 45 s meter
local DISC_R = 3.5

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

local function ground(inst)
	inst:SetAttribute("Ground", true) -- moved to the wearer's real floor height at start
	return inst
end

-- layer = the tier it belongs to (skin, volume, floor, orbit, sparkle, light); grp = how it reacts to the states
local function tag(inst, layer, grp, startAt)
	inst:SetAttribute("Layer", layer)
	inst:SetAttribute("Group", grp)
	if startAt then inst:SetAttribute("StartAt", startAt) end
	return inst
end

local function merge(base, over)
	local s = table.clone(base)
	for k, v in pairs(over) do s[k] = v end
	return s
end

-- a looping emitter of a tier
local function loopE(parent, layer, grp, startAt, s)
	s.Loop = true
	if s.Locked == nil then s.Locked = true end
	return tag(Kit.emitter(parent, s), layer, grp, startAt)
end

-- a sprite lying in the plane across the attachment's Y axis (VelocityPerpendicular, as the place's floor rings)
local function flat(s)
	s.Orientation = "VelocityPerpendicular"
	s.Speed = s.Speed or 0.01
	s.Direction = "Top"
	if s.Locked == nil then s.Locked = true end
	return s
end

local fadeHold = { { 0, 1 }, { 0.22, 0 }, { 0.78, 0 }, { 1, 1 } }

-- skin cells: one invisible box per limb, resized to the limb at start; four faces, each with a bottom and a top
-- attachment (X axis along the limb, Z axis = the face normal: a Beam then lies flat on the face)
local CELLS = {
	{ "Torso", "UpperTorso,Torso", Vector3.new(2, 1.7, 1), 0.25, 1 },
	{ "Hips", "LowerTorso", Vector3.new(2, 0.4, 1), -0.8, 2 },
	{ "Head", "Head", Vector3.new(1.2, 1.2, 1.2), 1.7, 2 },
	{ "ArmLU", "LeftUpperArm,Left Arm", Vector3.new(1, 1.25, 1), 0.45, 1 },
	{ "ArmLL", "LeftLowerArm", Vector3.new(1, 1.1, 1), -0.2, 2 },
	{ "ArmRU", "RightUpperArm,Right Arm", Vector3.new(1, 1.25, 1), 0.45, 1 },
	{ "ArmRL", "RightLowerArm", Vector3.new(1, 1.1, 1), -0.2, 2 },
	{ "LegLU", "LeftUpperLeg,Left Leg", Vector3.new(1, 1.35, 1), -1.45, 1 },
	{ "LegLL", "LeftLowerLeg", Vector3.new(1, 1.3, 1), -2.3, 2 },
	{ "LegRU", "RightUpperLeg,Right Leg", Vector3.new(1, 1.35, 1), -1.45, 1 },
	{ "LegRL", "RightLowerLeg", Vector3.new(1, 1.3, 1), -2.3, 2 },
}
local FACES = { F = Vector3.new(0, 0, -1), B = Vector3.new(0, 0, 1), L = Vector3.new(-1, 0, 0), R = Vector3.new(1, 0, 0) }

local function fitCell(cell: BasePart, size: Vector3)
	cell.Size = size
	for _, side in ipairs({ "L", "R" }) do
		local eye = cell:FindFirstChild("Eye" .. side)
		if eye then eye.Position = Vector3.new((side == "L" and -0.19 or 0.19) * size.X, 0.1 * size.Y, -0.5 * size.Z - 0.04) end
	end
	local over = cell:GetAttribute("Over") or 0.4
	for f, n in pairs(FACES) do
		local a0, a1 = cell:FindFirstChild(f .. "0"), cell:FindFirstChild(f .. "1")
		if a0 and a1 then
			local fb = (f == "F" or f == "B")
			local w = fb and size.X or size.Z
			local d = fb and size.Z or size.X
			local X, Z = Vector3.yAxis, n
			local Y = Z:Cross(X)
			a0.CFrame = CFrame.fromMatrix(n * (d / 2 + 0.035) + Vector3.new(0, -size.Y / 2 - 0.05, 0), X, Y, Z)
			a1.CFrame = CFrame.fromMatrix(n * (d / 2 + 0.035) + Vector3.new(0, size.Y / 2 + over, 0), X, Y, Z)
			for _, b in ipairs(cell:GetChildren()) do
				if b:IsA("Beam") and b:GetAttribute("Face") == f then
					local wide = w * (b:GetAttribute("WK") or 1.2) + (b:GetAttribute("WAdd") or 0.1)
					b.Width0 = wide
					b.Width1 = wide * (b:GetAttribute("W1K") or 1)
				end
			end
		end
	end
end

local function buildCell(fx: Model, def)
	local name, limbs, size, y, tier = def[1], def[2], def[3], def[4], def[5]
	local x = 0
	if string.find(name, "ArmL") then x = -1.5 elseif string.find(name, "ArmR") then x = 1.5
	elseif string.find(name, "LegL") then x = -0.5 elseif string.find(name, "LegR") then x = 0.5 end
	local cell = Kit.carrier(fx, "Skin" .. name, CFrame.new(x, y, 0), size)
	cell:SetAttribute("Limb", limbs)
	cell:SetAttribute("LimbOffset", CFrame.identity)
	cell:SetAttribute("SkinCell", true)
	local head = name == "Head"
	-- the torso keeps its own colours: half the light of a limb and no steam, so the wearer's shirt and face read
	local torso = name == "Torso" or name == "Hips"
	cell:SetAttribute("Over", head and 0.2 or (name == "Torso" and 0.55 or 0.4))
	if not head then
		for f in pairs(FACES) do
			local a0 = Kit.attachment(cell, f .. "0")
			local a1 = Kit.attachment(cell, f .. "1")
			-- strands of light running up the face: the brightest at the bottom of each part, gone above it
			local vein = Kit.beam(cell, a0, a1, {
				Name = "Vein", Texture = T.strands, TextureMode = "Wrap", TextureLength = 1.6, TextureSpeed = 1.1,
				Color = { { 0, C.white }, { 0.3, C.jade }, { 1, C.emerald } },
				Transparency = { { 0, 1 }, { 0.06, torso and 0.45 or 0.1 }, { 0.25, torso and 0.75 or 0.55 }, { 0.5, 0.88 }, { 1, 1 } },
				LE = 0.45, Brightness = torso and 1.2 or 1.9, Segments = 6, ZOffset = 0.02, Loop = true, Tier = tier, WidthIn = 0.25, WidthOut = 0.3,
			})
			vein:SetAttribute("Face", f)
			vein:SetAttribute("WK", 1.15)
			vein:SetAttribute("WAdd", 0.15)
			tag(vein, "skin", "skin")
			if (f == "F" or f == "B") and not torso then
				-- steam: wider than the part and rising past its top edge
				local steam = Kit.beam(cell, a0, a1, {
					Name = "Steam", Texture = T.steam, TextureMode = "Wrap", TextureLength = 0.6, TextureSpeed = 0.55,
					Color = { { 0, C.mint }, { 1, C.emerald } },
					Transparency = { { 0, 1 }, { 0.12, 0.62 }, { 0.6, 0.85 }, { 1, 1 } },
					LE = 1, Brightness = 1.0, Segments = 6, ZOffset = 0.05, Loop = true, Tier = 2, WidthIn = 0.3, WidthOut = 0.3,
				})
				steam:SetAttribute("Face", f)
				steam:SetAttribute("WK", 1.55)
				steam:SetAttribute("WAdd", 0.35)
				steam:SetAttribute("W1K", 1.25)
				tag(steam, "skin", "skin")
			end
		end
	end
	-- small wisps leaving the limb
	loopE(cell, "skin", "skin", 0.05, {
		Name = "SkinWisp", Texture = T.wisp, Flipbook = "4x4", FlipMode = "OneShot", Tier = head and 2 or 3,
		Shape = "Box", ShapeStyle = "Surface", Direction = "Top",
		Life = { 0.35, 0.6 }, Rate = head and 5 or 7, Speed = { 2.5, 5 }, Spread = 20, Rotation = { -20, 20 },
		Size = { { 0, 0.25 }, { 0.5, 0.75 }, { 1, 1.0 } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 0.5, Brightness = 1.6, ZOffset = 0.35,
	})
	-- glints on the surface of the limb
	loopE(cell, "skin", "skin", 0.1, {
		Name = "SkinSpark", Texture = T.sparkle, Flipbook = "4x4", FlipMode = "OneShot", Tier = 2,
		Shape = "Box", ShapeStyle = "Surface", Direction = "Top", Life = { 0.3, 0.5 }, Rate = 3, Speed = 0.2, Rotation = { -20, 20 },
		Size = { { 0, 0 }, { 0.5, 0.42, 0.12 }, { 1, 0 } }, Transparency = 0,
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 10, ZOffset = 0.4,
	})
	if head then
		-- the eyes burn: a white-hot glint on each and a small flame trailing up from it
		for _, side in ipairs({ "L", "R" }) do
			local eye = Kit.attachment(cell, "Eye" .. side)
			loopE(eye, "skin", "skin", 0.1, {
				Name = "EyeGlint", Texture = T.glint, Tier = 1, Rate = 9, Life = { 0.14, 0.26 }, Rotation = { -25, 25 }, RotSpeed = { -90, 90 },
				Size = { { 0, 0.22 }, { 0.4, 0.4, 0.1 }, { 1, 0.12 } }, Transparency = { { 0, 0.2 }, { 0.3, 0 }, { 1, 1 } },
				Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 7, ZOffset = 0.5,
			})
			loopE(eye, "skin", "skin", 0.15, {
				Name = "EyeFlame", Texture = T.wisp, Flipbook = "4x4", FlipMode = "OneShot", Tier = 2, Rate = 9, Locked = false,
				Life = { 0.3, 0.5 }, Speed = { 2, 4 }, Accel = Vector3.new(0, 6, 0), Spread = 14, Direction = "Top", Rotation = { -20, 20 },
				Size = { { 0, 0.18 }, { 0.5, 0.5 }, { 1, 0.7 } }, Transparency = { { 0, 0.6 }, { 0.2, 0.1 }, { 1, 1 } },
				Color = { { 0, C.white }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 4, ZOffset = 0.45,
			})
		end
	end
	fitCell(cell, size)
	return cell
end

local function buildMain(): Model
	local fx = Kit.root(Demo.KEY, CFrame.identity)
	local root = fx.PrimaryPart

	------------------------------------------------------------------ 1 SKIN
	for _, def in ipairs(CELLS) do buildCell(fx, def) end
	local hl = Instance.new("Highlight")
	hl.Name = "SkinRim"
	hl.DepthMode = Enum.HighlightDepthMode.Occluded
	hl.FillColor = Kit.color(C.jade)
	hl.OutlineColor = Kit.color(C.mint)
	hl.FillTransparency = 1
	hl.OutlineTransparency = 1
	hl.Enabled = false
	hl:SetAttribute("Layer", "skin")
	hl:SetAttribute("Fill", 0.97)
	hl:SetAttribute("Outline", 0.25)
	hl.Parent = fx

	------------------------------------------------------------------ 2 VOLUME
	local base = ground(Kit.carrier(fx, "FlameBase", CFrame.new(0, FLOOR_Y + 0.3, 0.1), Vector3.new(2.7, 0.4, 1.9)))
	local tongueBase = {
		Texture = T.tongue, Orientation = "VelocityParallel", Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
		Life = { 0.3, 0.55 }, Speed = { 15, 28 }, Accel = Vector3.new(0, 64, 0), Drag = 5, Spread = { 13, 13 }, Rotation = 90,
	}
	-- the flame's body: dense saturated jade (negative LightEmission + high Brightness keeps the colour on a bright sky)
	loopE(base, "volume", "flame", 0.28, merge(tongueBase, {
		-- in front of the body, so they stay low: they lick the legs and die at the waist
		Name = "Tongues", Tier = 1, Rate = 52, Speed = { 9, 17 }, Accel = Vector3.new(0, 34, 0),
		Size = { { 0, 0 }, { 0.18, 1.45, 0.35 }, { 0.65, 0.95, 0.25 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.1, 0.3 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, C.jade }, { 0.5, C.emerald }, { 1, C.deep } }, LE = 1, Brightness = 1.5, ZOffset = 0.7,
	}))
	-- the mass behind the body: taller, wider tongues drawn behind the wearer, so the body stays readable in front
	loopE(base, "volume", "flame", 0.28, merge(tongueBase, {
		Name = "TonguesBack", Tier = 1, Rate = 56, Speed = { 19, 34 }, Spread = { 17, 17 },
		Size = { { 0, 0 }, { 0.18, 1.95, 0.5 }, { 0.65, 1.25, 0.35 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.1, 0.2 }, { 0.6, 0.45 }, { 1, 1 } },
		Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, LE = 1, Brightness = 2.1, ZOffset = -0.9,
	}))
	-- licks: single tall tongues that leap past the outline from the waist and the shoulders, a few at a time,
	-- so the silhouette is never the same two frames running (what makes a flame read as a flame at 20+ studs)
	local lickBox = Kit.carrier(fx, "LickBox", CFrame.new(0, 0.2, 0.25), Vector3.new(3.1, 2.6, 1.4))
	loopE(lickBox, "volume", "flame", 0.36, {
		Name = "Lick", Texture = T.tongue, Orientation = "VelocityParallel", Shape = "Box", ShapeStyle = "Surface", Direction = "Top",
		Tier = 1, Rate = 26, Rotation = 90, Life = { 0.2, 0.36 }, Speed = { 22, 40 }, Accel = Vector3.new(0, 30, 0), Drag = 6, Spread = { 26, 26 },
		Size = { { 0, 0 }, { 0.2, 1.7, 0.6 }, { 0.6, 1.0, 0.4 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.55, 0.3 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 0.35, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 2.6, ZOffset = -0.6,
	})
	-- the same tongues as light: smaller, additive, pale
	loopE(base, "volume", "flame", 0.3, merge(tongueBase, {
		Name = "TonguesHot", Tier = 1, Rate = 26, Spread = { 9, 9 },
		Size = { { 0, 0 }, { 0.2, 0.95, 0.25 }, { 0.6, 0.55, 0.2 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.4, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 3.4, ZOffset = -0.35,
	}))
	-- crackle: thin jagged streaks shooting up through the flame
	loopE(base, "volume", "core", 0.3, merge(tongueBase, {
		Name = "Crackle", Texture = T.crackle, Flipbook = "4x4", FlipMode = "OneShot", Tier = 2, Rate = 24,
		Life = { 0.2, 0.4 }, Speed = { 18, 34 },
		Size = { { 0, 0 }, { 0.25, 1.3, 0.4 }, { 1, 0.15 } }, Transparency = { { 0, 1 }, { 0.1, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 5, ZOffset = -0.2,
	}))
	-- energy hugging the legs and the torso
	loopE(base, "volume", "flame", 0.28, {
		Name = "BodyPuff", Texture = T.puff, Flipbook = "4x4", FlipMode = "OneShot", Tier = 1, Rate = 34,
		Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
		Life = { 0.3, 0.55 }, Speed = { 7, 13 }, Accel = Vector3.new(0, 42, 0), Spread = 12, Rotation = { -25, 25 },
		Size = { { 0, 0.5 }, { 0.35, 2.4, 0.3 }, { 1, 3.4, 0.4 } }, Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.55, 0.35 }, { 1, 1 } },
		Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, LE = -1.2, Brightness = 8, ZOffset = -0.7,
	})

	local heart = Kit.attachment(root, "Heart", CFrame.new(0, 0.45, 0))
	local spine = ground(Kit.attachment(root, "Spine", CFrame.new(0, FLOOR_Y + 1.5, 0.45)))
	-- the white-hot core: a column of bright blobs behind the spine
	loopE(spine, "volume", "core", 0.18, {
		Name = "Core", Texture = T.blob, Flipbook = "4x4", FlipMode = "OneShot", Tier = 1, Rate = 24,
		Life = { 0.35, 0.5 }, Speed = { 8, 13 }, Spread = 6, Rotation = { -12, 12 },
		Size = { { 0, 0.5 }, { 0.4, 1.9, 0.3 }, { 1, 0.6 } }, Transparency = { { 0, 1 }, { 0.15, 0.05 }, { 0.6, 0.3 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.6, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 6, ZOffset = -0.35,
	})
	-- the flame's outline: a hollow flame shape that never repeats (2 alive, 4 frames, random)
	local outlineAt = ground(Kit.attachment(root, "OutlineAt", CFrame.new(0, FLOOR_Y + 3.9, 0.1)))
	outlineAt:SetAttribute("Footed", 0.86) -- the attachment sits this share of the sprite's Size above the floor
	loopE(outlineAt, "volume", "outline", 0.4, {
		Name = "Outline", Texture = T.outline, Flipbook = "2x2", FlipMode = "Random", Tier = 1, Rate = 12,
		Orientation = "FacingCameraWorldUp", Life = { 0.15, 0.21 }, Rotation = { -5, 5 },
		Size = { { 0, 4.25, 0.35 }, { 1, 4.95, 0.45 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.28 }, { 1, 1 } },
		Color = { { 0, C.jade }, { 1, C.emerald } }, LE = 0.4, Brightness = 2.6, ZOffset = -0.4,
	})
	-- flare: now and then one outline frame burns pale for a tenth of a second: the whole flame flickers, not only its edge
	loopE(outlineAt, "volume", "outline", 0.5, {
		Name = "Flare", Texture = T.outline, Flipbook = "2x2", FlipMode = "Random", Tier = 2, Rate = 4,
		Orientation = "FacingCameraWorldUp", Life = { 0.08, 0.12 }, Rotation = { -6, 6 },
		Size = { { 0, 4.25, 0.4 }, { 1, 4.95, 0.4 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 3.2, ZOffset = -0.45,
	})
	-- a saturated jade cloud behind the body: the mass that makes the far read
	loopE(heart, "volume", "haze", 0.45, {
		Name = "Cloud", Texture = T.smoke, Tier = 1, Rate = 7, Life = { 1.3, 1.6 }, Speed = { 0.6, 1.4 }, Direction = "Top",
		Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
		-- on a blue sky a strongly negative LightEmission in green leaves a dark teal fringe (it removes the blue):
		-- -2.5 with a cyan-leaning jade keeps the colour without the smog
		Size = { { 0, 2.2 }, { 0.5, 4.2 }, { 1, 5.0 } }, Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.7, 0.7 }, { 1, 1 } },
		Color = { { 0, "#58f59a" }, { 1, "#1ec870" } }, LE = -1.5, Brightness = 9, ZOffset = -2.4,
	})
	loopE(heart, "volume", "haze", 0.45, {
		Name = "Glow", Texture = T.glow, Tier = 2, Rate = 1.6, Life = { 1.5, 1.8 },
		Size = { { 0, 5.2 }, { 1, 6.2 } }, Transparency = { { 0, 1 }, { 0.3, 0.74 }, { 0.7, 0.74 }, { 1, 1 } },
		Color = C.jade, LE = 1, Brightness = 1.5, ZOffset = -3,
	})
	-- wisps tearing off above the head (not locked: they trail when the wearer moves)
	local crown = Kit.attachment(root, "Crown", CFrame.new(0, HEAD_Y + 0.2, 0.15))
	crown:SetAttribute("Head", 0.2)
	loopE(crown, "volume", "flame", 0.5, {
		Name = "TopWisps", Texture = T.wisp, Flipbook = "4x4", FlipMode = "OneShot", Tier = 2, Rate = 10, Locked = false,
		Life = { 0.5, 0.8 }, Speed = { 6, 12 }, Accel = Vector3.new(0, 14, 0), Drag = 5, Spread = 24, Rotation = { -30, 30 },
		Size = { { 0, 0.6 }, { 0.5, 1.7, 0.3 }, { 1, 2.3 } }, Transparency = { { 0, 1 }, { 0.2, 0.25 }, { 0.6, 0.6 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 2.2, ZOffset = -0.2,
	})

	------------------------------------------------------------------ 3 FLOOR
	local floor = ground(Kit.attachment(root, "Floor", CFrame.new(0, FLOOR_Y + 0.07, 0)))
	loopE(floor, "floor", "floor", 0.5, flat({
		-- Rate 1.3 with a 1.85 s life keeps two or three copies alive: seven (Rate 4) stacked up to a black hole
		Name = "Shade", Texture = T.smoke, Tier = 1, Rate = 1.3, Life = { 1.7, 2.0 }, Rotation = { -180, 180 }, RotSpeed = { -24, 24 },
		-- see-through: the ground stays visible under it, and it is deep emerald, not black
		Size = { { 0, 3.4 }, { 0.3, DISC_R * 1.43 }, { 1, DISC_R * 1.54 } }, Transparency = { { 0, 1 }, { 0.25, 0.3 }, { 0.75, 0.3 }, { 1, 1 } },
		Color = { { 0, "#0c8a50" }, { 1, "#06553c" } }, LE = -2, Brightness = 2.2, ZOffset = -0.02,
	}))
	loopE(floor, "floor", "floor", 0.55, flat({
		Name = "Pool", Texture = T.glow, Tier = 1, Rate = 1.4, Life = { 2, 2.3 }, -- tier 1: without it the disc is only its shade
		Size = { { 0, DISC_R * 2.3 }, { 1, DISC_R * 2.5 } }, Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 0.7, 0.5 }, { 1, 1 } },
		Color = C.emerald, LE = 1, Brightness = 2, ZOffset = -0.01,
	}))
	loopE(floor, "floor", "floor", 0.6, flat({
		Name = "Rim", Texture = T.ring, Tier = 1, Rate = 3, Life = 1.4,
		-- the ring is drawn at about 0.65 of the sprite's half-width: Size 5.3 puts it at 3.5 studs
		Size = { { 0, DISC_R * 1.51 }, { 1, DISC_R * 1.57 } }, Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 0.8, 0.05 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 1.3, ZOffset = 0.02,
	}))
	-- a second, finer rim inside the first, and a third far out: line work instead of one thick ring
	loopE(floor, "floor", "floor", 0.62, flat({
		Name = "RimFine", Texture = T.ring, Tier = 2, Rate = 3, Life = 1.4,
		Size = { { 0, DISC_R * 1.3 }, { 1, DISC_R * 1.33 } }, Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 0.8, 0.35 }, { 1, 1 } },
		Color = { { 0, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 1.2, ZOffset = 0.02,
	}))
	loopE(floor, "floor", "floorfx", 0.65, flat({
		Name = "Swirl", Texture = T.swirl, Tier = 1, Rate = 6, Life = { 0.8, 1.0 }, Rotation = { -180, 180 }, RotSpeed = { 250, 310 },
		Size = { { 0, 2.2 }, { 0.4, 3.6 }, { 1, 4.0 } }, Transparency = { { 0, 1 }, { 0.25, 0.2 }, { 0.7, 0.4 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.emerald } }, LE = 1, Brightness = 5, ZOffset = 0.01,
	}))
	loopE(floor, "floor", "floorfx", 0.7, flat({
		Name = "Ripple", Texture = T.ripple, Flipbook = "4x4", FlipMode = "OneShot", Tier = 2, Rate = 3, Life = { 0.75, 0.9 },
		Rotation = { -180, 180 },
		Size = { { 0, 1.2 }, { 1, DISC_R * 1.6 } }, Transparency = { { 0, 1 }, { 0.15, 0.15 }, { 0.7, 0.5 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.jade } }, LE = 1, Brightness = 8, ZOffset = 0.015,
	}))
	loopE(floor, "floor", "floor", 0.7, flat({
		Name = "Seal", Texture = T.seal, Tier = 2, Rate = 0.6, Life = 3.2, Rotation = 0, RotSpeed = -38,
		Size = DISC_R * 0.94, Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.88, 0.1 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 7, ZOffset = 0.012,
	}))
	-- a faint ring of sparkling arcs outside the rim, turning slowly: the disc's far edge
	loopE(floor, "floor", "floor", 0.75, flat({
		Name = "Outer", Texture = T.arcRing, Tier = 2, Rate = 1.2, Life = { 1.6, 1.8 }, Rotation = { -180, 180 }, RotSpeed = 46,
		Size = { { 0, DISC_R * 1.3 }, { 1, DISC_R * 1.42 } }, Transparency = { { 0, 1 }, { 0.3, 0.3 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 4, ZOffset = 0.018,
	}))
	-- short flames licking up from the rim (a ring: Disc shape, inner 86 %)
	local rim = ground(Kit.carrier(fx, "RimFlames", CFrame.new(0, FLOOR_Y + 0.15, 0), Vector3.new(DISC_R * 2, 0.2, DISC_R * 2)))
	loopE(rim, "floor", "floorfx", 0.75, {
		Name = "RimFlame", Texture = T.tongue, Orientation = "VelocityParallel", Tier = 2, Rate = 60,
		Shape = "Disc", ShapeStyle = "Surface", ShapePartial = 0.86, Direction = "Top",
		Life = { 0.28, 0.5 }, Speed = { 5, 11 }, Accel = Vector3.new(0, 10, 0), Drag = 3, Spread = { 10, 10 }, Rotation = 90,
		Size = { { 0, 0 }, { 0.25, 1.0, 0.3 }, { 1, 0.1 } }, Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.6, 0.35 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 3,
	})
	-- ground spikes: flame tongues that shoot outward along the floor from the rim to about 6 studs.  Only at a full
	-- meter (group ring3), so the floor's reach is part of the meter readout.  A Sphere shape on a flat part emits
	-- along the line from the centre, so on a 7 x 0.1 x 7 part every particle leaves radially, flat on the ground.
	local spikeRing = ground(Kit.carrier(fx, "SpikeRing", CFrame.new(0, FLOOR_Y + 0.16, 0), Vector3.new(DISC_R * 2.06, 0.1, DISC_R * 2.06)))
	loopE(spikeRing, "floor", "ring3", 0.8, {
		Name = "Spikes", Texture = T.tongue, Orientation = "VelocityParallel", Tier = 2, Rate = 44,
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward",
		Life = { 0.2, 0.34 }, Speed = { 11, 19 }, Drag = 5, Rotation = 90,
		Size = { { 0, 0 }, { 0.2, 1.25, 0.4 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0 }, { 0.6, 0.25 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.3, C.mint }, { 1, C.emerald } }, LE = 1, Brightness = 3.4,
	})
	------------------------------------------------------------------ 4 ORBIT AND HALO
	-- three crescents: half-circle ribbons of flowing light, each on its own carrier at its own height and radius.
	-- start() turns the carriers round the vertical (each at its own rate, the low one the other way), so the ribbons
	-- sweep round the body, bright head first, thin tail last; the top one is an open crown over the head.
	-- The count (3 / 2 / 1) is the meter readout.  They are Beams, not ring sprites: no ring texture is involved.
	local crescentDefs = {
		-- name, height, radius, tilt, turn (+1 / -1), start time, head width
		{ "Ring1", 0.35, 2.55, CFrame.Angles(math.rad(16), 0, math.rad(8)), 1, 0.8, 0.62 },
		{ "Ring2", -1.45, 3.05, CFrame.Angles(math.rad(-10), 0, math.rad(-7)), -1, 0.95, 0.72 },
		{ "Ring3", HEAD_Y + 0.55, 1.65, CFrame.Angles(math.rad(20), 0, math.rad(-11)), 1, 1.1, 0.5 },
	}
	local ringAtts = {}
	for i, def in ipairs(crescentDefs) do
		local r, tilt, turn, startAt, headW = def[3], def[4], def[5], def[6], def[7]
		local grp = "ring" .. i
		local car = Kit.carrier(fx, def[1], CFrame.new(0, def[2], 0), Vector3.new(0.3, 0.3, 0.3))
		car:SetAttribute("Free", true)
		car:SetAttribute("Gyro", i)
		car:SetAttribute("GyroY", def[2])
		if i == 3 then car:SetAttribute("GyroHead", 0.55) end -- the crown follows this wearer's head height
		ringAtts[i] = Kit.attachment(car, "Plane", tilt)
		-- a Beam leaves Attachment0 along its X axis and arrives at Attachment1 along its X axis: X = +Z on the tail
		-- and -Z on the head, with CurveSize = 4/3 r, draws a half circle that bulges to +Z
		local tail = Kit.attachment(car, "Tail", tilt * CFrame.fromMatrix(Vector3.new(-r * turn, 0, 0), Vector3.zAxis, Vector3.yAxis, -Vector3.xAxis))
		local headAt = Kit.attachment(car, "Head", tilt * CFrame.fromMatrix(Vector3.new(r * turn, 0, 0), -Vector3.zAxis, Vector3.yAxis, Vector3.xAxis))
		local function ribbon(spec, w0: number, w1: number)
			local b = Kit.beam(car, tail, headAt, merge({ Curve0 = r * 4 / 3, Curve1 = r * 4 / 3, Segments = 24, FaceCamera = true, LE = 1, Width0 = 0, Width1 = 0 }, spec))
			tag(b, "orbit", grp, startAt)
			b:SetAttribute("W0", w0) -- start() opens and closes the ribbon by its width
			b:SetAttribute("W1", w1)
			return b
		end
		-- the ribbon: strands of light flowing from the tail to the head
		ribbon({
			Name = "Crescent", Texture = T.strands, TextureMode = "Wrap", TextureLength = 2.6, TextureSpeed = 1.7, Tier = 1,
			Color = { { 0, C.emerald }, { 0.55, C.jade }, { 1, C.mint } },
			Transparency = { { 0, 1 }, { 0.18, 0.6 }, { 0.6, 0.2 }, { 0.95, 0 }, { 1, 0.6 } }, Brightness = 3.2,
		}, 0.1, headW)
		-- its white-hot line
		ribbon({
			Name = "CrescentCore", Texture = "", Tier = 2,
			Color = { { 0, C.jade }, { 0.6, C.mint }, { 1, C.white } },
			Transparency = { { 0, 1 }, { 0.35, 0.7 }, { 0.85, 0.05 }, { 1, 0 } }, Brightness = 5, ZOffset = 0.02,
		}, 0.02, headW * 0.24)
		-- the head: a hard glint, and glitter left behind along the path
		loopE(headAt, "orbit", grp, startAt, {
			Name = "CrescentHead", Texture = T.glint, Tier = 1, Rate = 14, Life = { 0.14, 0.24 }, Rotation = { -30, 30 }, RotSpeed = { -200, 200 },
			Size = { { 0, headW * 0.95 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 8, ZOffset = 0.3,
		})
		loopE(headAt, "sparkle", grp, startAt, {
			Name = "CrescentDust", Texture = T.dot, Tier = 2, Rate = 26, Locked = false, VelInherit = 0.2,
			Life = { 0.45, 0.85 }, Speed = { 0.3, 1.4 }, Spread = 180, Accel = Vector3.new(0, 4, 0), Drag = 1.2,
			Size = { { 0, 0.15 }, { 0.5, 0.09 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
			Color = { { 0, C.white }, { 0.3, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 14,
		})
		-- the close (fired by Stop, or when the meter takes this crescent away): a thin circle on the ribbon's path
		-- that contracts into the body
		local e = Kit.emitter(ringAtts[i], flat({
			Name = "RingClose", Texture = T.ring, Tier = 9, Life = 0.34, Rotation = { -180, 180 }, RotSpeed = 260,
			Size = { { 0, r / 0.65 }, { 1, 0.25 } }, Transparency = { { 0, 0.1 }, { 0.7, 0.1 }, { 1, 1 } },
			Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 7,
		}))
		e:SetAttribute("Layer", "orbit")
		e:SetAttribute("RingClose", i)
	end
	-- two motes on trails, circling in tilted orbits (moved by start())
	for i = 1, 2 do
		local car = Kit.carrier(fx, "Mote" .. i, CFrame.new(i == 1 and 2.9 or -2.9, 0.4, 0), Vector3.new(0.2, 0.2, 0.2))
		car:SetAttribute("Free", true)
		car:SetAttribute("Mote", i)
		local a0 = Kit.attachment(car, "T0", CFrame.new(0, 0.11, 0))
		local a1 = Kit.attachment(car, "T1", CFrame.new(0, -0.11, 0))
		local tr = Kit.trail(car, a0, a1, {
			Name = "MoteTrail", Texture = "", Life = 0.42, MinLength = 0.02, Width = { { 0, 1 }, { 1, 0 } },
			Color = { { 0, C.white }, { 0.3, C.mint }, { 1, C.emerald } }, Transparency = { { 0, 0.05 }, { 0.6, 0.5 }, { 1, 1 } },
			LE = 1, Brightness = 5, FaceCamera = true, Loop = true, Tier = 2,
		})
		tag(tr, "orbit", "mote")
		loopE(car, "orbit", "mote", 1.1, {
			Name = "MoteGlint", Texture = T.glint, Tier = 2, Rate = 12, Life = { 0.18, 0.28 }, Rotation = { -30, 30 }, RotSpeed = { -200, 200 },
			Size = { { 0, 0.55 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 8, ZOffset = 0.3,
		})
		-- glitter thrown off the mote: it keeps a share of the mote's speed, so the dust swirls round the body
		loopE(car, "sparkle", "mote", 1.1, {
			Name = "MoteDust", Texture = T.dot, Tier = 2, Rate = 34, Locked = false, VelInherit = 0.3,
			Life = { 0.5, 0.95 }, Speed = { 0.3, 1.6 }, Spread = 180, Accel = Vector3.new(0, 5, 0), Drag = 1.2,
			Size = { { 0, 0.16 }, { 0.5, 0.1 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
			Color = { { 0, C.white }, { 0.3, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 16,
		})
	end
	-- a slow pulse ring behind the chest (one every 1.3 s)
	loopE(heart, "orbit", "pulse", 0.9, {
		Name = "Pulse", Texture = T.ring, Tier = 3, Rate = 0.77, Life = 1.3,
		Size = { { 0, 1.1 }, { 1, 3.9 } }, Transparency = { { 0, 1 }, { 0.15, 0.5 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.jade } }, LE = 1, Brightness = 3, ZOffset = -1.2,
	})

	------------------------------------------------------------------ 5 SPARKLE
	local emberDisc = ground(Kit.carrier(fx, "EmberDisc", CFrame.new(0, FLOOR_Y + 0.2, 0), Vector3.new(DISC_R * 1.7, 0.2, DISC_R * 1.7)))
	loopE(emberDisc, "sparkle", "spark", 0.5, {
		Name = "Embers", Texture = T.dot, Tier = 1, Rate = 60, Locked = false, Shape = "Disc", ShapeStyle = "Volume", Direction = "Top",
		Life = { 0.8, 1.5 }, Speed = { 4, 10 }, Accel = Vector3.new(0, 4, 0), Drag = 0.6, Spread = 16,
		Size = { { 0, 0.2, 0.06 }, { 0.6, 0.14, 0.04 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 18,
	})
	loopE(emberDisc, "sparkle", "spark", 0.5, {
		Name = "Lines", Texture = T.spindle, Orientation = "VelocityParallel", Tier = 2, Rate = 16,
		Shape = "Disc", ShapeStyle = "Volume", Direction = "Top",
		Life = { 0.35, 0.55 }, Speed = { 13, 20 }, Drag = 3, Spread = 5,
		Size = { { 0, 0.08 }, { 0.5, 0.32 }, { 1, 0.05 } }, Transparency = { { 0, 1 }, { 0.15, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 8,
	})
	-- sparks that leap off the disc and fall back: fast streaks on an arc, each alive for half a second
	loopE(emberDisc, "sparkle", "spark", 0.55, {
		Name = "Leap", Texture = T.spindle, Orientation = "VelocityParallel", Tier = 1, Rate = 30, Locked = false,
		Shape = "Disc", ShapeStyle = "Volume", Direction = "Top",
		Life = { 0.4, 0.7 }, Speed = { 11, 19 }, Accel = Vector3.new(0, -38, 0), Spread = 34,
		Size = { { 0, 0.1 }, { 0.2, 0.36, 0.08 }, { 1, 0.06 } }, Transparency = { { 0, 0 }, { 0.75, 0.1 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.5, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 14,
	})
	local twinkleBox = Kit.carrier(fx, "TwinkleBox", CFrame.new(0, 0.5, 0), Vector3.new(5.2, 6.6, 5.2))
	-- pops: single hard glints inside the flame, two or three a second
	loopE(twinkleBox, "sparkle", "spark", 0.6, {
		Name = "Pop", Texture = T.glint, Tier = 2, Rate = 5, Shape = "Box", ShapeStyle = "Volume",
		Life = { 0.09, 0.15 }, Speed = 0.01, Rotation = { -30, 30 },
		Size = { { 0, 0.3 }, { 0.35, 1.5, 0.5 }, { 1, 0.2 } }, Transparency = { { 0, 0 }, { 1, 0.5 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 9, ZOffset = 0.8,
	})
	loopE(twinkleBox, "sparkle", "spark", 0.6, {
		Name = "Twinkle", Texture = T.sparkle, Flipbook = "4x4", FlipMode = "OneShot", Tier = 3, Rate = 30,
		Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Life = { 0.45, 0.8 }, Speed = { 0.2, 0.8 }, Rotation = { -20, 20 },
		Size = { { 0, 0 }, { 0.5, 0.7, 0.2 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 12, ZOffset = 0.5,
	})
	-- the last 3 s: ash falls (instead of embers rising), the core sputters
	loopE(twinkleBox, "sparkle", "ending", 0, {
		Name = "Ash", Texture = T.dot, Tier = 1, Rate = 18, Locked = false, Shape = "Box", ShapeStyle = "Volume", Direction = "Bottom",
		Life = { 0.8, 1.2 }, Speed = { 0.5, 2 }, Accel = Vector3.new(0, -9, 0), Drag = 1, Spread = 30,
		Size = { { 0, 0.11 }, { 1, 0.03 } }, Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, C.ash }, { 1, C.ashDeep } }, LE = 0.5, Brightness = 3,
	})
	loopE(heart, "volume", "ending", 0, {
		Name = "Sputter", Texture = T.glint, Tier = 1, Rate = 2.6, Life = { 0.1, 0.16 }, Rotation = { -40, 40 },
		Size = { { 0, 0.6 }, { 0.3, 1.9 }, { 1, 0.3 } }, Transparency = { { 0, 0.1 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.ash } }, LE = 1, Brightness = 5, ZOffset = 0.8,
	})

	------------------------------------------------------------------ 6 LIGHT
	local light = Kit.light(heart, { Name = "Glow", Color = "#45ff8c", Range = 10, Peak = 1.1, In = 0.5, Out = 0.35, Loop = true, Delay = 0.2 })
	light:SetAttribute("Layer", "light")

	------------------------------------------------------------------ start-up (one-shots)
	tag(Kit.emitter(spine, {
		Name = "IgniteCore", Texture = T.blob, Flipbook = "4x4", FlipMode = "OneShot", Count = 9, Delay = 0.18, Duration = 0.1,
		Life = { 0.3, 0.42 }, Speed = { 14, 26 }, Spread = 8, Locked = true,
		Size = { { 0, 0.5 }, { 0.35, 2.1 }, { 1, 0.5 } }, Transparency = { { 0, 0.4 }, { 0.15, 0 }, { 0.6, 0.3 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 7, ZOffset = 0.4,
	}), "volume", "intro")
	tag(Kit.emitter(heart, {
		Name = "IgniteGlint", Texture = T.glint, Count = 1, Delay = 0.2, Life = 0.3, Locked = true,
		Size = { { 0, 0.6 }, { 0.22, 4.2 }, { 1, 0.4 } }, Transparency = { { 0, 0.2 }, { 0.2, 0 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 9, ZOffset = 1,
	}), "volume", "intro")
	tag(Kit.emitter(floor, flat({
		Name = "IgniteRing", Texture = T.ring, Count = 1, Delay = 0.5, Life = 0.45,
		Size = { { 0, 0.4 }, { 0.6, DISC_R * 1.9 }, { 1, DISC_R * 2.1 } }, Transparency = { { 0, 0.1 }, { 0.5, 0.2 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.jade } }, LE = 1, Brightness = 4, ZOffset = 0.03,
	})), "floor", "intro")

	------------------------------------------------------------------ timed end (outro, fired by Kit.loop's Stop)
	tag(Kit.emitter(floor, flat({
		Name = "CloseRim", Texture = T.ring, Outro = true, Count = 1, Delay = 0, Life = 0.46,
		Size = { { 0, DISC_R * 1.54 }, { 1, 0.2 } }, Transparency = { { 0, 0.1 }, { 0.85, 0.1 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.white } }, LE = 1, Brightness = 4, ZOffset = 0.03,
	})), "floor", "outro")
	tag(Kit.emitter(floor, flat({
		Name = "CloseShade", Texture = T.smoke, Outro = true, Count = 1, Delay = 0, Life = 0.5, Rotation = { -180, 180 },
		Size = { { 0, DISC_R * 1.5 }, { 1, 0.4 } }, Transparency = { { 0, 0.3 }, { 0.8, 0.45 }, { 1, 1 } },
		Color = { { 0, "#0c8a50" }, { 1, "#06553c" } }, LE = -2, Brightness = 2.2, ZOffset = -0.02,
	})), "floor", "outro")
	local feetGlint = ground(Kit.attachment(root, "FeetGlint", CFrame.new(0, FLOOR_Y + 0.35, 0)))
	tag(Kit.emitter(feetGlint, {
		Name = "CloseGlint", Texture = T.glint, Outro = true, Count = 1, Delay = 0.4, Life = 0.3, Locked = true,
		Size = { { 0, 0.1 }, { 0.3, 1.7 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 9, ZOffset = 1,
	}), "floor", "outro")
	tag(Kit.emitter(feetGlint, {
		Name = "LastWisp", Texture = T.wisp, Flipbook = "4x4", FlipMode = "OneShot", Outro = true, Count = 3, Delay = 0.44, Duration = 0.1,
		Life = { 0.55, 0.75 }, Speed = { 4, 7 }, Spread = 14, Locked = false,
		Size = { { 0, 0.5 }, { 1, 1.5 } }, Transparency = { { 0, 0.4 }, { 0.5, 0.7 }, { 1, 1 } },
		Color = { { 0, C.mint }, { 1, C.emerald } }, LE = 0.8, Brightness = 2,
	}), "floor", "outro")

	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

-- a landed hit: a white-hot column flare, a floor ripple, a flash; nothing travels outward
local function buildSurge(): Model
	local fx = Kit.root(Demo.KEY .. "-SURGE", CFrame.identity)
	local root = fx.PrimaryPart
	local base = Kit.carrier(fx, "SurgeBase", CFrame.new(0, 0.3, 0.1), Vector3.new(2.4, 0.4, 1.7))
	Kit.emitter(base, {
		Name = "SurgeColumn", Texture = T.tongue, Orientation = "VelocityParallel", Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
		Count = 30, Duration = 0.1, Life = { 0.28, 0.45 }, Speed = { 28, 46 }, Accel = Vector3.new(0, 40, 0), Drag = 5, Spread = { 9, 9 }, Locked = true, Rotation = 90,
		Size = { { 0, 0 }, { 0.2, 2.1, 0.5 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.08, 0 }, { 0.6, 0.25 }, { 1, 1 } },
		Color = { { 0, C.white }, { 0.5, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 8, ZOffset = 1,
	})
	Kit.emitter(base, {
		Name = "SurgeLines", Texture = T.spindle, Orientation = "VelocityParallel", Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
		Count = 14, Duration = 0.08, Life = { 0.25, 0.4 }, Speed = { 30, 44 }, Drag = 3, Spread = { 16, 16 }, Locked = true, Tier = 2,
		Size = { { 0, 0.1 }, { 0.5, 0.42 }, { 1, 0.05 } }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 10,
	})
	local floor = Kit.attachment(root, "Floor", CFrame.new(0, 0.09, 0))
	Kit.emitter(floor, flat({
		Name = "SurgeRipple", Texture = T.ripple, Flipbook = "4x4", FlipMode = "OneShot", Count = 2, Duration = 0.08, Life = { 0.36, 0.44 },
		Rotation = { -180, 180 }, Size = { { 0, 1.4 }, { 1, DISC_R * 1.85 } }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.jade } }, LE = 1, Brightness = 9, ZOffset = 0.03,
	}))
	local heart = Kit.attachment(root, "Heart", CFrame.new(0, 3.45, 0))
	Kit.emitter(heart, {
		Name = "SurgeFlash", Texture = T.glint, Count = 1, Life = 0.24, Locked = true,
		Size = { { 0, 1 }, { 0.25, 5.2 }, { 1, 0.5 } }, Transparency = { { 0, 0.1 }, { 0.2, 0 }, { 1, 1 } },
		Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 10, ZOffset = 1.2,
	})
	Kit.light(heart, { Name = "SurgeLight", Color = "#c8ffe4", Range = 16, Peak = 4.5, In = 0.03, Hold = 0.05, Out = 0.3, Tier = 2 })
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

-- death or a forced cancel: a dark puff, dead embers and ring shards falling; no glow, not welded
local function buildBreak(): Model
	local fx = Kit.root(Demo.KEY .. "-BREAK", CFrame.identity)
	local root = fx.PrimaryPart
	local heart = Kit.attachment(root, "Heart", CFrame.new(0, 3.3, 0))
	Kit.emitter(heart, {
		Name = "SnuffSmoke", Texture = T.smoke, Count = 8, Life = { 0.6, 0.95 }, Speed = { 2, 6 }, Spread = 180, Drag = 3,
		Rotation = { -180, 180 }, RotSpeed = { -60, 60 }, Accel = Vector3.new(0, 3, 0),
		Size = { { 0, 1.3 }, { 1, 3.6 } }, Transparency = { { 0, 0.3 }, { 0.5, 0.6 }, { 1, 1 } },
		Color = { { 0, C.teal }, { 1, C.ink } }, LE = -3, Brightness = 1.2,
	})
	Kit.emitter(heart, {
		Name = "Shards", Texture = T.wisp, Flipbook = "4x4", FlipMode = "Random", Count = 9, Shape = "Sphere", ShapeStyle = "Surface",
		Life = { 0.55, 0.8 }, Speed = { 7, 13 }, Spread = 180, Accel = Vector3.new(0, -36, 0), Drag = 1.5,
		Rotation = { -180, 180 }, RotSpeed = { -320, 320 },
		Size = { { 0, 1.1 }, { 1, 0.5 } }, Transparency = { { 0, 0.15 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, C.ash }, { 1, C.ashDeep } }, LE = 0.4, Brightness = 2,
	})
	Kit.emitter(heart, {
		Name = "DeadEmbers", Texture = T.dot, Count = 24, Life = { 0.6, 1.0 }, Speed = { 3, 9 }, Spread = 180, Accel = Vector3.new(0, -30, 0), Drag = 1,
		Size = { { 0, 0.11 }, { 1, 0.02 } }, Transparency = { { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } },
		Color = { { 0, C.ash }, { 1, C.ashDeep } }, LE = 0.5, Brightness = 3, Tier = 2,
	})
	local floor = Kit.attachment(root, "Floor", CFrame.new(0, 0.08, 0))
	Kit.emitter(floor, flat({
		Name = "RimGone", Texture = T.ring, Count = 1, Life = 0.22,
		Size = { { 0, DISC_R * 1.54 }, { 1, DISC_R * 1.8 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
		Color = { { 0, C.ash }, { 1, C.ashDeep } }, LE = 0.6, Brightness = 2,
	}))
	Kit.emitter(floor, flat({
		Name = "ShadeGone", Texture = T.smoke, Count = 1, Life = 0.55, Rotation = { -180, 180 },
		Size = { { 0, DISC_R * 1.5 }, { 1, DISC_R * 1.7 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
		Color = { { 0, C.teal }, { 1, C.ink } }, LE = -6, Brightness = 0.5,
	}))
	fx:SetAttribute("Build", Demo.BUILD)
	return fx
end

function Demo.build(force: boolean?): Model
	local folder = effectsFolder()
	local existing = folder:FindFirstChild(Demo.KEY)
	local surge = folder:FindFirstChild(Demo.KEY .. "-SURGE")
	local brk = folder:FindFirstChild(Demo.KEY .. "-BREAK")
	if existing and surge and brk and not force and existing:GetAttribute("Build") == Demo.BUILD then return existing end
	if existing then Kit.invalidate(existing) existing:Destroy() end
	if surge then surge:Destroy() end
	if brk then brk:Destroy() end
	local fx = buildMain()
	fx.Parent = folder
	buildSurge().Parent = folder
	buildBreak().Parent = folder
	return fx
end

----------------------------------------------------------------------------------------------------
-- isolation (review only): opts.only = a tier name or a list of them; the other tiers get Tier 9 on the clone
----------------------------------------------------------------------------------------------------
Demo.LAYERS = { "skin", "volume", "floor", "orbit", "sparkle", "light" }

local function applySubset(inst: Instance, only)
	if not only then return end
	local keep = {}
	if type(only) == "table" then for _, n in ipairs(only) do keep[n] = true end else keep[only] = true end
	for _, d in ipairs(inst:GetDescendants()) do
		local layer = d:GetAttribute("Layer")
		if layer and not keep[layer] then
			if d:IsA("Highlight") then d:SetAttribute("Off", true) else d:SetAttribute("Tier", 9) end
		end
	end
end

----------------------------------------------------------------------------------------------------
-- wearing it
----------------------------------------------------------------------------------------------------

local function rootOf(character: Instance): BasePart?
	if character:IsA("BasePart") then return character end
	local p = character:FindFirstChild("HumanoidRootPart") or (character:IsA("Model") and character.PrimaryPart)
		or character:FindFirstChildWhichIsA("BasePart", true)
	return p
end

local function findLimb(character: Instance, names: string): BasePart?
	for name in string.gmatch(names, "[^,]+") do
		local p = character:FindFirstChild(name)
		if p and p:IsA("BasePart") then return p end
	end
	return nil
end

-- floor height below the root, relative to it: a ray (ignoring the wearer), else the humanoid's hip height
local function floorOffset(character: Instance, hrp: BasePart): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = { character }
	local live = workspace:FindFirstChild("VFXKit_Live")
	if live then table.insert(ignore, live) end
	params.FilterDescendantsInstances = ignore
	-- another character standing under the wearer is not the floor: skip it (at most three times)
	for _ = 1, 4 do
		local hit = workspace:Raycast(hrp.Position, Vector3.new(0, -12, 0), params)
		if not hit then break end
		local model = hit.Instance:FindFirstAncestorOfClass("Model")
		if model and model:FindFirstChildOfClass("Humanoid") then
			table.insert(ignore, model)
			params.FilterDescendantsInstances = ignore
		else
			return hit.Position.Y - hrp.Position.Y
		end
	end
	local hum = character:FindFirstChildOfClass("Humanoid")
	if hum and hum.RigType == Enum.HumanoidRigType.R15 then return -(hum.HipHeight + hrp.Size.Y / 2) end
	return -(hrp.Size.Y / 2 + 2)
end

-- weld every carrier: limb carriers to their limb, the rest to the root part.  Returns an unweld function.
local function attach(inst: Model, character: Instance, hrp: BasePart)
	local welds, parts, conns = {}, {}, {}
	local function weldTo(p: BasePart, to: BasePart)
		local w = Instance.new("WeldConstraint")
		w.Name = "DemoAuraWeld"
		w.Part0, w.Part1 = to, p
		w.Parent = p
		p.Anchored = false
		table.insert(welds, w)
		return w
	end
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("BasePart") and not d:GetAttribute("MeshFx") and not d:GetAttribute("Free") then
			local names = d:GetAttribute("Limb")
			local limb = names and character ~= hrp and findLimb(character, names)
			if limb then
				d.CFrame = limb.CFrame * (d:GetAttribute("LimbOffset") or CFrame.identity)
				local w = weldTo(d, limb)
				-- the limb is removed (a rig that loses an arm): the carrier moves to the root part instead of falling
				table.insert(conns, limb.Destroying:Connect(function()
					if w.Parent and hrp.Parent then
						w:Destroy()
						weldTo(d, hrp)
					end
				end))
			else
				weldTo(d, hrp)
			end
			table.insert(parts, d)
		end
	end
	local released = false
	return function()
		if released then return end
		released = true
		for _, c in ipairs(conns) do c:Disconnect() end
		for _, p in ipairs(parts) do if p.Parent then p.Anchored = true end end
		for _, w in ipairs(welds) do w:Destroy() end
	end
end

local active = {} -- [character] = handle
local walking = nil

local preloaded = false
function Demo.preload()
	if preloaded then return end
	preloaded = true
	local folder = effectsFolder()
	local list = {}
	for _, n in ipairs({ Demo.KEY, Demo.KEY .. "-SURGE", Demo.KEY .. "-BREAK" }) do
		local t = folder:FindFirstChild(n)
		if t then table.insert(list, t) end
	end
	pcall(Kit.preload, list)
end

local function scaleSeq(seq: NumberSequence, k: number): NumberSequence
	local kps = {}
	for i, kp in ipairs(seq.Keypoints) do kps[i] = NumberSequenceKeypoint.new(kp.Time, kp.Value * k, kp.Envelope * k) end
	return NumberSequence.new(kps)
end

local ASH = ColorSequence.new({ ColorSequenceKeypoint.new(0, Kit.color("#dcefe9")), ColorSequenceKeypoint.new(0.5, Kit.color(C.ash)),
	ColorSequenceKeypoint.new(1, Kit.color(C.ashDeep)) })

-- which groups scale with the flame (size, rise, lean)
local FLAME = { flame = true, core = true, outline = true }
-- the meter (1 .. 0), the viewer and the ending decide each group's rate, size and rise (reactions table in DemoAura.md)
local function factors(m: number, viewer: string, ending: boolean)
	m = math.clamp(m, 0, 1)
	local f = {
		flame = 0.42 + 0.58 * m, -- 1 = tongues 2-3 studs above the head; half = about head height
		rise = 0.62 + 0.38 * m,
		rate = 0.65 + 0.35 * m,
		spark = 0.4 + 0.6 * m,
		glow = 0.65 + 0.35 * m,
		rings = (m > 2 / 3 and 3) or (m > 1 / 3 and 2) or 1,
	}
	if ending then
		f.flame, f.rise, f.rate, f.glow, f.rings = 0.36, 0.5, 0.6, 0.4, 1
	end
	if viewer == "self" then
		f.flame *= 0.82 -- the wearer's own camera: a lower flame keeps the view ahead
	end
	return f
end

function Demo.start(character: Instance, opts)
	opts = opts or {}
	local prev = active[character]
	if prev and not prev.stopped then return prev end -- already wearing it: starting again changes nothing
	local hrp = rootOf(character)
	assert(hrp, "DemoAura.start: the character has no part to follow")
	if not preloaded then task.spawn(Demo.preload) end
	local lp = Players.LocalPlayer
	local viewer = opts.viewer or ((lp and lp.Character == character) and "self" or "other")
	local speed = math.clamp(opts.speed or 1, 0.01, 1)
	local quality = opts.quality or Kit.quality
	local inst = Demo.build():Clone()
	applySubset(inst, opts.only)
	if viewer == "self" then
		-- the wearer's own copy: no cloud between the camera and the view ahead, a fainter outline
		for _, d in ipairs(inst:GetDescendants()) do
			if d.Name == "Cloud" or d.Name == "Glow" and d:IsA("ParticleEmitter") then d:SetAttribute("Tier", 9) end
			if d.Name == "Outline" then d.Brightness *= 0.6 end
		end
	end
	inst.Parent = Kit.container()
	inst:PivotTo(CFrame.new(hrp.Position) * (hrp.CFrame - hrp.Position)) -- the root sits on the HumanoidRootPart
	-- fit to this wearer: floor height, head height, one skin cell per limb it has
	local dy = floorOffset(character, hrp) - FLOOR_Y
	local floorRel = FLOOR_Y + dy
	for _, d in ipairs(inst:GetDescendants()) do
		if d:GetAttribute("Ground") then
			if d:IsA("Attachment") then d.Position += Vector3.new(0, dy, 0)
			elseif d:IsA("BasePart") then d.CFrame += hrp.CFrame.UpVector * dy end
		end
	end
	local head = character:IsA("Model") and character:FindFirstChild("Head")
	local headY = HEAD_Y
	if head and head:IsA("BasePart") then
		headY = (head.Position.Y + head.Size.Y * 0.5) - hrp.Position.Y
		for _, d in ipairs(inst:GetDescendants()) do
			local up = d:GetAttribute("Head")
			if up and d:IsA("Attachment") then d.Position = Vector3.new(d.Position.X, headY + up, d.Position.Z) end
		end
	end
	for _, d in ipairs(inst:GetChildren()) do
		if d:GetAttribute("SkinCell") then
			local limb = character ~= hrp and findLimb(character, d:GetAttribute("Limb"))
			if limb then fitCell(d, limb.Size) else d:Destroy() end
		end
	end
	local unweld = attach(inst, character, hrp)
	local h = { instance = inst, stopped = false, target = character, intensity = math.clamp(opts.intensity or 1, 0, 1),
		viewer = viewer, ending = false, forcedEnding = nil, lean = 0, wind = 1 }
	local conns = {}
	local done = false
	local off = false -- the loop layers have been switched off (after the wind-down of a soft stop, or a hard stop)
	local hl = inst:FindFirstChild("SkinRim")
	if hl and (hl:GetAttribute("Off") or not character:IsA("Model")) then hl:Destroy() hl = nil end
	local function cleanup()
		if done then return end
		done = true
		for _, c in ipairs(conns) do c:Disconnect() end
		unweld()
		if active[character] == h then active[character] = nil end
		inst:Destroy()
	end
	local loop = Kit.loop(inst, { quality = quality, onDone = cleanup, speed = speed })
	h.loop = loop
	local t0 = os.clock()

	-- every loop emitter Kit.loop switched on (its tier plays at this quality), with its base values
	local emitters, beams, lights = {}, {}, {}
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("ParticleEmitter") and d:GetAttribute("Loop") and d.Enabled then
			local at = d.Parent
			table.insert(emitters, { e = d, g = d:GetAttribute("Group") or "", startAt = (d:GetAttribute("StartAt") or 0) / speed,
				rate = d.Rate / Kit.tierScale[math.clamp(quality, 1, 3)], size = d.Size, speed = d.Speed, accel = d.Acceleration,
				colour = d.Color, bright = d.Brightness,
				foot = (at and at:IsA("Attachment") and at:GetAttribute("Footed")) and at or nil })
			d.Enabled = false -- apply() decides
		elseif d:IsA("Beam") and (d:GetAttribute("Loop") or d:GetAttribute("W1")) then
			-- a crescent ribbon (W0 / W1) is not a Kit loop layer: apply() opens and closes it by its width
			local crescent = d:GetAttribute("W1") ~= nil
			if crescent then d.Enabled = false end -- (LIFECYCLE 2) width 0 until apply() opens it: nothing to draw
			table.insert(beams, { b = d, colour = d.Color, bright = d.Brightness, on = false,
				g = crescent and (d:GetAttribute("Group") or "ring1") or nil, startAt = (d:GetAttribute("StartAt") or 0) / speed,
				w0 = d:GetAttribute("W0"), w1 = d:GetAttribute("W1"), tierOk = (d:GetAttribute("Tier") or 1) <= quality })
		elseif d:IsA("Light") and d:GetAttribute("Loop") and (d:GetAttribute("Tier") or 1) <= quality then
			table.insert(lights, { l = d, base = d:GetAttribute("Peak") or d.Brightness })
		end
	end
	h.emitters = emitters
	local closers = {}
	for _, d in ipairs(inst:GetDescendants()) do
		if d:GetAttribute("RingClose") then closers[d:GetAttribute("RingClose")] = d end
	end
	local gyros, motes = {}, {}
	for _, d in ipairs(inst:GetChildren()) do
		if d:GetAttribute("Gyro") then
			local i = d:GetAttribute("Gyro")
			local up = d:GetAttribute("GyroHead")
			table.insert(gyros, { part = d, y = up and (headY + up) or (d:GetAttribute("GyroY") or 0), w = ({ 2.3, -1.6, 2.9 })[i] or 0.5, a = i * 2.1 })
		elseif d:GetAttribute("Mote") then
			local i = d:GetAttribute("Mote")
			local tr = d:FindFirstChildOfClass("Trail")
			table.insert(motes, { part = d, trail = tr, on = tr ~= nil and (tr:GetAttribute("Tier") or 1) <= quality,
				w = ({ 3.7, -2.75 })[i], a = i * 2.6, r = ({ 2.95, 3.3 })[i],
				tilt = ({ CFrame.Angles(math.rad(28), 0, math.rad(16)), CFrame.Angles(math.rad(-22), 0, math.rad(-34)) })[i] })
			if tr then tr.Enabled = false end
		end
	end

	local surge = 0 -- extra flame while a surge plays
	local ringsShown = 3
	local function groupOn(it): boolean
		if off then return false end
		if (os.clock() - t0) < it.startAt then return false end
		local g = it.g
		local ending = h.ending
		if g == "ending" then return ending and not h.stopped end
		if h.stopped then -- winding down: the rings are gone at once, the rest sinks
			if g == "ring1" or g == "ring2" or g == "ring3" or g == "mote" or g == "pulse" or g == "spark" then return false end
		end
		if ending and (g == "ring2" or g == "ring3" or g == "mote" or g == "haze" or g == "spark" or g == "pulse" or g == "core"
			or g == "floorfx") then
			return false
		end
		local f = factors(h.intensity, viewer, ending)
		if g == "ring3" then return f.rings >= 3 end
		if g == "ring2" then return f.rings >= 2 end
		if g == "mote" then return f.rings >= 2 end
		return true
	end
	local function apply(full: boolean?)
		local f = factors(h.intensity, viewer, h.ending)
		local tier = Kit.tierScale[math.clamp(quality, 1, 3)]
		local flameK = f.flame * h.wind * (surge > 0 and 1.25 or 1)
		for _, it in ipairs(emitters) do
			local e = it.e
			if e.Parent then
				local on = groupOn(it)
				if e.Enabled ~= on then e.Enabled = on end
				local g = it.g
				local rate = it.rate
				if FLAME[g] then
					if g ~= "outline" then rate *= f.rate * (1 + surge) * (1 - 0.25 * h.lean) * tier end
				elseif g == "spark" then
					rate *= f.spark * tier
				elseif g == "haze" or g == "skin" or g == "ending" or g == "floorfx" then
					rate *= tier
				end -- rings, floor, pulse: fixed rates (their overlaps are timed)
				if math.abs(rate - e.Rate) > 0.03 * math.max(rate, 0.1) then e.Rate = rate end
				if FLAME[g] then
					if full or it.k ~= flameK then
						it.k = flameK
						e.Size = scaleSeq(it.size, g == "core" and (0.6 + 0.4 * flameK) or flameK)
						if g ~= "outline" then
							local rise = f.rise * (0.35 + 0.65 * h.wind)
							e.Speed = NumberRange.new(it.speed.Min * rise, it.speed.Max * rise)
							e.Acceleration = it.accel * rise + (it.back or Vector3.zero)
						end
						if it.foot then
							local s = it.size.Keypoints[1].Value * flameK
							it.foot.Position = Vector3.new(it.foot.Position.X, floorRel + s * it.foot:GetAttribute("Footed"), it.foot.Position.Z)
						end
					elseif it.leanDirty then
						it.leanDirty = false
						local rise = f.rise * (0.35 + 0.65 * h.wind)
						e.Acceleration = it.accel * rise + (it.back or Vector3.zero)
					end
				elseif g == "haze" and full then
					e.Size = scaleSeq(it.size, 0.72 + 0.28 * f.flame)
				end
				if full and g ~= "ending" then
					e.Color = h.ending and ASH or it.colour
				end
			end
		end
		for _, b in ipairs(beams) do
			if b.g then
				local on = b.tierOk and groupOn(b)
				if on ~= b.on then
					b.on = on
					if b.tw then b.tw:Cancel() end
					if on then b.b.Enabled = true end
					local tw = TweenService:Create(b.b, TweenInfo.new((on and 0.3 or 0.2) / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Width0 = on and b.w0 or 0, Width1 = on and b.w1 or 0 })
					b.tw = tw
					if not on then
						-- (LIFECYCLE 2) closed = width 0 = invisible: the ribbon is switched off until it opens again
						tw.Completed:Once(function(state)
							if state == Enum.PlaybackState.Completed and b.tw == tw and not b.on and b.b.Parent then b.b.Enabled = false end
						end)
					end
					tw:Play()
				end
			end
		end
		if full then
			for _, b in ipairs(beams) do
				b.b.Color = h.ending and ASH or b.colour
				b.b.Brightness = b.bright * (h.ending and 0.6 or 1)
			end
			for _, l in ipairs(lights) do
				if not off then
					local b = l.base * f.glow
					l.l:SetAttribute("Peak", b)
					if (os.clock() - t0) > 0.8 / speed then l.l.Brightness = b end
				end
			end
		end
		-- a ring that leaves closes into the body instead of blinking out
		if f.rings < ringsShown and not off and (os.clock() - t0) > 1.3 / speed then
			for i = f.rings + 1, ringsShown do
				local c = closers[i]
				if c and c.Parent and quality >= 1 then c:Emit(1) end
			end
		end
		ringsShown = f.rings
	end

	-- staged start: each group switches on at its own time
	for _, it in ipairs(emitters) do
		if it.startAt > 0 then
			task.delay(it.startAt, function()
				if not off then apply(false) end
			end)
		end
	end
	apply(true)
	-- the skin rim: fades in first
	if hl then
		hl.Adornee = character
		hl.Enabled = true
		TweenService:Create(hl, TweenInfo.new(0.3 / speed), { FillTransparency = hl:GetAttribute("Fill"), OutlineTransparency = hl:GetAttribute("Outline") }):Play()
	end

	local function setEnding(on: boolean)
		if on == h.ending then return end
		h.ending = on
		apply(true)
		if hl and not h.stopped then
			hl.FillColor = Kit.color(on and C.ash or C.jade)
			hl.OutlineColor = Kit.color(on and C.ash or C.mint)
		end
	end
	function h.SetIntensity(self, x: number)
		if self.stopped then return end
		self.intensity = math.clamp(x, 0, 1)
		if self.forcedEnding == nil then
			setEnding(self.intensity <= ENDING_AT + 1e-6)
		end
		apply(true)
	end
	function h.Ending(self, on: boolean?)
		if self.stopped then return end
		if on == nil then on = true end
		self.forcedEnding = on
		setEnding(on)
	end
	if h.intensity <= ENDING_AT + 1e-6 then setEnding(true) end

	-- per frame: lean against the motion, the ending's guttering, the wind-down of a soft stop
	local lastPos = hrp.Position
	local vel = Vector3.zero
	local windFrom = nil
	local spin = 1
	table.insert(conns, RunService.Heartbeat:Connect(function(dt)
		if off or not hrp.Parent then return end
		local p = hrp.Position
		local v = (p - lastPos) / math.max(dt, 1 / 240)
		lastPos = p
		v = Vector3.new(v.X, 0, v.Z)
		vel = vel:Lerp(v, math.clamp(dt * 6, 0, 1))
		local sp = vel.Magnitude
		local lean = math.clamp((sp - 2) / 14, 0, 1)
		if math.abs(lean - h.lean) > 0.04 or (lean == 0 and h.lean ~= 0) then
			h.lean = lean
			local back = sp > 0.1 and -vel.Unit or Vector3.zero
			for _, it in ipairs(emitters) do
				if FLAME[it.g] and it.g ~= "outline" then
					it.back = back * (30 * lean)
					it.leanDirty = true
				end
			end
			apply(false)
		end
		if windFrom then
			-- a soft stop: the flame sinks over 0.42 s before the loop layers go
			local u = math.clamp((os.clock() - windFrom) / (0.42 / speed), 0, 1)
			local w = 1 - 0.8 * u
			if math.abs(w - h.wind) > 0.08 or u >= 1 then
				h.wind = w
				apply(false)
			end
		end
		if h.ending and not h.stopped then
			-- the flame gutters: irregular dips (three unrelated sines), never a steady beat
			local t = os.clock() - t0
			local n = 0.5 + 0.24 * math.sin(t * 13.1) + 0.2 * math.sin(t * 7.3 + 1.7) + 0.12 * math.sin(t * 23.9 + 0.4)
			local k = 0.2 + 0.8 * math.clamp(n, 0, 1)
			for _, it in ipairs(emitters) do
				if FLAME[it.g] or it.g == "ring1" or it.g == "floor" then it.e.Brightness = it.bright * k end
			end
			for _, l in ipairs(lights) do l.l.Brightness = l.base * 0.4 * k end
			if hl then hl.OutlineTransparency = 1 - (1 - hl:GetAttribute("Outline")) * k end
			h.guttered = true
		elseif h.guttered then
			h.guttered = false
			for _, it in ipairs(emitters) do it.e.Brightness = it.bright end
			if hl and not h.stopped then hl.OutlineTransparency = hl:GetAttribute("Outline") end
		end
	end))

	-- per rendered frame: the precessing rings and the circling motes
	local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
	local clock = 0
	table.insert(conns, signal:Connect(function(dt)
		if not hrp.Parent then return end
		clock += dt * speed * spin
		local cf0 = CFrame.new(hrp.Position) * (hrp.CFrame - hrp.Position)
		for _, g in ipairs(gyros) do
			g.part.CFrame = cf0 * CFrame.new(0, g.y, 0) * CFrame.Angles(0, g.a + clock * g.w, 0)
		end
		local age = os.clock() - t0
		local f = factors(h.intensity, viewer, h.ending)
		local motesOn = not h.stopped and not h.ending and f.rings >= 2 and age > 1.1 / speed
		for _, m in ipairs(motes) do
			local th = m.a + clock * m.w
			m.part.CFrame = cf0 * CFrame.new(0, 0.4, 0) * m.tilt * CFrame.new(math.cos(th) * m.r, 0, math.sin(th) * m.r)
			if m.trail and m.on and m.trail.Enabled ~= motesOn then m.trail.Enabled = motesOn end
		end
	end))

	-- (LIFECYCLE 2) how long after loop:Stop() something of this aura can still be alive, in effect seconds.  Kit.loop
	-- waits for the longest loop lifetime of the template (the floor seal's 3.2 s); this counts what is really left:
	-- the outro layers and the loop layers that play at this quality, without the emitters that were cleared, and
	-- with the head start of the groups that went off when Stop() was called (WIND_DOWN earlier).
	local WIND_DOWN = 0.42
	local cleared = {} -- [emitter] = true: Clear()ed during this stop and off since then
	local function outroTail(): number
		local plan = Kit.plan(inst)
		local q = math.clamp(quality, 1, 3)
		local mine = {}
		for _, it in ipairs(emitters) do mine[it.e] = it end
		local tail = 0.1 -- the skin rim's fade ends 0.08 s after the loop layers go
		for _, it in ipairs(plan.outros) do
			if it.tier <= q then tail = math.max(tail, it.ends or 0) end
		end
		for _, it in ipairs(plan.loops) do
			if it.tier <= q then
				local left = it.life or it.tout or it.fout or it.wout or 0
				local e = mine[it.inst]
				if cleared[it.inst] then
					left = 0
				elseif e and (e.g == "mote" or e.g == "spark" or e.g == "ending") then
					left -= WIND_DOWN -- groupOn(): off since Stop()
				end
				tail = math.max(tail, left)
			end
		end
		-- stopped during the start-up: the intro's particles finish too
		if (os.clock() - t0) * speed < plan.duration + WIND_DOWN then tail = math.max(tail, plan.span) end
		return tail
	end

	function h.Stop(self, hard: boolean?)
		if done then return end
		if hard then
			self.stopped = true
			off = true
			if hl then hl:Destroy() hl = nil end
			for _, b in ipairs(beams) do
				if b.g then
					if b.tw then b.tw:Cancel() end
					b.b.Enabled = false
				end
			end
			loop:Stop(true)
			return
		end
		if self.stopped then return end
		self.stopped = true
		-- on purpose and in order: rings contract now, the flame sinks, then the loop layers go and the floor closes
		for i = 1, ringsShown do
			local c = closers[i]
			if c and c.Parent and (os.clock() - t0) > 0.9 / speed then c:Emit(1) end
		end
		for _, it in ipairs(emitters) do
			if it.g == "ring1" or it.g == "ring2" or it.g == "ring3" or it.g == "pulse" then
				it.e:Clear()
				cleared[it.e] = true
			end
		end
		windFrom = os.clock()
		apply(false)
		if hl then
			local rim = hl
			local tw = TweenService:Create(rim, TweenInfo.new(0.5 / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { FillTransparency = 1, OutlineTransparency = 1 })
			-- (LIFECYCLE 2) fully transparent = invisible: switched off (a Highlight counts against the engine's limit)
			tw.Completed:Once(function(state)
				if state == Enum.PlaybackState.Completed and rim.Parent then rim.Enabled = false end
			end)
			tw:Play()
		end
		task.delay(WIND_DOWN / speed, function()
			if done or off then return end
			off = true
			-- the floor's long-lived sprites (seal 3.2 s, pool, shade, rim) go now: the closing rim and shade replace them
			for _, it in ipairs(emitters) do
				if it.g == "floor" or it.g == "floorfx" then
					it.e:Clear()
					cleared[it.e] = true
				end
			end
			loop:Stop()
			-- (LIFECYCLE 2) the instances go when the last particle of the outro has ended (Kit.loop would keep them for
			-- the template's longest loop lifetime, 3.2 s after this point; a hard stop during the outro ends it at once)
			local ok, tail = pcall(outroTail)
			if ok then
				task.delay(tail / speed + 0.05, function()
					if not done then loop:Stop(true) end
				end)
			end
		end)
	end
	function h.Break(self)
		if done then return end
		local cf = inst:GetPivot() * CFrame.new(0, floorRel, 0)
		local tpl = effectsFolder():FindFirstChild(Demo.KEY .. "-BREAK")
		self:Stop(true)
		if tpl then Kit.spawn(tpl, cf, { quality = quality }) end
	end
	function h.Surge(self)
		if self.stopped or self.ending then return end
		local tpl = effectsFolder():FindFirstChild(Demo.KEY .. "-SURGE")
		if tpl then
			Kit.spawn(tpl, CFrame.new(hrp.Position) * (hrp.CFrame - hrp.Position) * CFrame.new(0, floorRel, 0), { quality = quality, weldTo = hrp })
		end
		surge = 1.2 -- flame rate x2.2 and tongues x1.25 for 0.35 s; the rings whip round
		spin = 7
		apply(false)
		task.delay(0.35, function()
			surge = 0
			spin = 1
			if not off then apply(false) end
		end)
	end
	-- the wearer is destroyed or leaves the world: everything goes at once, nothing is left behind
	if typeof(character) == "Instance" then
		table.insert(conns, character.AncestryChanged:Connect(function()
			if not character:IsDescendantOf(game) then h:Stop(true) end
		end))
		if character ~= hrp then
			table.insert(conns, hrp.AncestryChanged:Connect(function()
				if not hrp:IsDescendantOf(game) then h:Stop(true) end
			end))
		end
	end
	active[character] = h
	return h
end

function Demo.stop(character: Instance, hard: boolean?)
	local h = active[character]
	if h then h:Stop(hard) end
end

----------------------------------------------------------------------------------------------------
-- stage helpers (demo and review)
----------------------------------------------------------------------------------------------------

local function stage() return workspace:FindFirstChild("VFXDemoStage") end
local function caster() local s = stage() return s and s:FindFirstChild("Caster") end

local function casterHome(): CFrame
	local c = caster()
	if not c then return CFrame.new(0, 3.2, 0) end
	local home = c:GetAttribute("D3Home")
	if not home then
		home = c:GetPivot()
		c:SetAttribute("D3Home", home)
	end
	return home
end

-- hand-keyed run cycle (0.62 s), R15 part names; joint Transforms in degrees about each joint's own X
local function deg(x, y, z) return CFrame.Angles(math.rad(x or 0), math.rad(y or 0), math.rad(z or 0)) end
local RUN = {
	length = 0.62, loop = true, markers = {},
	tracks = {
		LeftUpperLeg = { { 0, deg(32), "Sine", "InOut" }, { 0.31, deg(-34), "Sine", "InOut" }, { 0.62, deg(32) } },
		RightUpperLeg = { { 0, deg(-34), "Sine", "InOut" }, { 0.31, deg(32), "Sine", "InOut" }, { 0.62, deg(-34) } },
		LeftLowerLeg = { { 0, deg(-8) }, { 0.12, deg(-20), "Sine", "InOut" }, { 0.36, deg(-70), "Sine", "InOut" }, { 0.5, deg(-30) }, { 0.62, deg(-8) } },
		RightLowerLeg = { { 0, deg(-70), "Sine", "InOut" }, { 0.19, deg(-30) }, { 0.31, deg(-8) }, { 0.43, deg(-20), "Sine", "InOut" }, { 0.62, deg(-70) } },
		LeftUpperArm = { { 0, deg(-30, 0, 4), "Sine", "InOut" }, { 0.31, deg(34, 0, 4), "Sine", "InOut" }, { 0.62, deg(-30, 0, 4) } },
		RightUpperArm = { { 0, deg(34, 0, -4), "Sine", "InOut" }, { 0.31, deg(-30, 0, -4), "Sine", "InOut" }, { 0.62, deg(34, 0, -4) } },
		LeftLowerArm = { { 0, deg(30) }, { 0.62, deg(30) } },
		RightLowerArm = { { 0, deg(30) }, { 0.62, deg(30) } },
		UpperTorso = { { 0, deg(-6, 8, 0), "Sine", "InOut" }, { 0.31, deg(-6, -8, 0), "Sine", "InOut" }, { 0.62, deg(-6, 8, 0) } },
	},
}
Demo.RUN_CLIP = RUN

--[[ Move a rig for review: opts.radius (circle path round its home, default 6), opts.speed (studs / s, default 9),
	opts.line = { from = Vector3, to = Vector3 } (out and back with a turn), opts.duration (s, default forever).
	Returns a stop function that puts the rig back at home. ]]
function Demo.walk(rig: Model, opts)
	opts = opts or {}
	if walking then walking() end
	local Anim = require(VFXSkill.VFXAnim)
	local home = rig == caster() and casterHome() or rig:GetPivot()
	local anim = Anim.play(rig, RUN, { loop = true, speed = opts.animSpeed or 1 })
	local speed = opts.speed or 9
	local radius = opts.radius or 6
	local t = 0
	local conn
	local centre = home.Position + (opts.centreOffset or Vector3.new(0, 0, 0))
	conn = RunService.Heartbeat:Connect(function(dt)
		t += dt
		if opts.duration and t > opts.duration then
			if walking then walking() end
			return
		end
		local bob = math.abs(math.sin(t * math.pi / (RUN.length / 2) * 0.5)) * 0.18
		local cf
		if opts.line then
			local a, b = opts.line.from, opts.line.to
			local len = (b - a).Magnitude
			local s = (t * speed) % (2 * len)
			local pos = s < len and a:Lerp(b, s / len) or b:Lerp(a, (s - len) / len)
			local dir = s < len and (b - a).Unit or (a - b).Unit
			cf = CFrame.lookAt(Vector3.new(pos.X, home.Y + bob, pos.Z), Vector3.new(pos.X, home.Y + bob, pos.Z) + dir)
		else
			local ang = t * speed / radius
			local pos = centre + Vector3.new(math.cos(ang) * radius, bob, math.sin(ang) * radius)
			local dir = Vector3.new(-math.sin(ang), 0, math.cos(ang))
			cf = CFrame.lookAt(pos, pos + dir)
		end
		rig:PivotTo(cf)
	end)
	local function stop()
		if conn then conn:Disconnect() conn = nil end
		anim:Stop(true)
		for _, j in pairs(Anim.bind(rig)) do pcall(function() j.Transform = CFrame.identity end) end
		rig:PivotTo(home)
		if walking == stop then walking = nil end
	end
	walking = stop
	return stop
end

function Demo.stopWalk()
	if walking then walking() end
end

function Demo.play(opts)
	opts = opts or {}
	local c = caster()
	assert(c, "DemoAura.play needs workspace.VFXDemoStage.Caster (DemoStage.build)")
	casterHome()
	local h = active[c]
	if h and not h.stopped then
		h:Stop()
		return { duration = 1.2, Cancel = function(_, hard) if hard then h:Stop(true) end end }
	end
	local nh = Demo.start(c, opts)
	return { duration = math.huge, aura = nh, Cancel = function(_, hard) nh:Stop(hard) end }
end

function Demo.reset()
	local list = {}
	for _, h in pairs(active) do table.insert(list, h) end
	for _, h in ipairs(list) do pcall(h.Stop, h, true) end
	table.clear(active)
	Demo.stopWalk()
	local c = caster()
	if c and c:GetAttribute("D3Home") then c:PivotTo(c:GetAttribute("D3Home")) end
	Kit.resetFeel()
end

function Demo.active(character)
	return active[character]
end

Demo.capture = {
	centre = function() return casterHome().Position + Vector3.new(0, -0.4, 0) end,
	radius = 4.5,
	duration = 2.4,
	frame = (function()
		local s = stage()
		local o = s and s:GetAttribute("Origin")
		return o or CFrame.identity
	end)(),
}

return Demo
