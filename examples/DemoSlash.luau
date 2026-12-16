--!nonstrict
--[[
	DemoSlash ("Violet Rend"): an animation-synchronized two-cut katana combo.  Key DEMO-SLASH.
	Part of the roblox-high-end-vfx-creator skill (examples/).  Documentation: DemoSlash.md next to this file.

	Edit mode:   require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash).build()      -- templates under Effects.DEMO-SLASH
	Client:      local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash); D.play(); D.reset()
	             D.play({ hits = { true, false } })                  -- per cut: did it hit?  (default: both hit)
	             D.play({ caster = rig, at = cf, target = dummy })   -- any rig that carries the stage katana, anywhere
	             D.swing(i, cutCF) / D.hold(i, cutCF) / D.contact(i, cutCF, worldPos)   -- the three groups, for game code
	             D.analyze() returns the measured blade timing (tip speed per frame, cue times, cut placement).
	             D.check(rig) -> ok, reason (can this rig cast?);  D.strip(rig?) / D.reset(true) remove the blade layers

	How it is put together
	  * Body: one hand-keyed VFXAnim clip on the Caster (upper body + root keyed by pose, legs solved by a two-bone IK
	    every 1/60 s so planted feet stay planted), and one short flinch clip per hit on the Target.
	  * Sync: the clip is measured after it is built (forward kinematics of the BladeTip attachment every 1/60 s).  The
	    fastest tip frame inside each swing window becomes the marker Hit1 / Hit2; the trail window is where the tip is
	    faster than TRAIL_SPEED.  Effects fire from the clip's markers, so body and VFX share one clock (also in slow motion).
	  * Placement: the cut plane comes from the real blade path: a circle through the tip positions 0.05 s before, at
	    and 0.033 s after the cue gives the plane normal, the swing centre and the radius.  The crescents (flat
	    VelocityPerpendicular particles in that plane, sized to that radius) lie on the blade tip's own arc; the cut
	    frame's origin is where the target's chest projects onto that circle (the contact), not the tip on the cue frame.
	  * Round 5: three pooled templates per cut (Kit.spawn), placed in world space, never welded:
	      Cut<i>Swing    every cut, hit or miss: crescents on the blade arc, the bright cut line to +-REACH, streaks
	      Cut<i>Hold     once per cut that hit something: the held line, the streak wave, the "rend" (rift + snap)
	      Cut<i>Contact  once per target hit, at that target: flash, streak fan, sparks, splatter, soft glow (rev 13
	                     holds no Light instance anywhere: the PointLight went in rev 9)
	    A miss plays the swing group only (no hit-stop, no shake, no flinch).  The RANGE TELLERS (crescents, arc, cut
	    line, held line, thin streaks, wave and hold dashes) end at +-REACH of the contact along the cut line: that is
	    the area the cleave hits (marker pass in DemoSlash.md).  The HIT-CONFIRM FLAIR of the full contact (fan, speed
	    lines, sparks, splatter) exists only when a hit landed and flies out past the reach (rev 13, DemoSlash.md 14).
	  * A VelocityPerpendicular particle takes its in-plane orientation from the WORLD (image X = world Y x velocity),
	    not from its attachment, so the crescents' Rotation is set per spawn from the cut frame (aimCrescents).

	LIFECYCLE 2 (2026-12-05, behaviour only, templates and Rev 13 untouched): a rig that lacks a part fails soft (one
	warn, a dead handle, nothing spawned; D.check); the stage caster gets VFXSkill.Props.Katana when it has none; a
	cast ends hard when its caster leaves the Workspace; reset() also ends soft-stopped earlier casts; D.strip() /
	reset(true) remove the five blade layers a cast leaves on the katana; the contact has no light (comment fixed).
]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local VFXSkill = ReplicatedStorage:WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)
local Anim = require(VFXSkill.VFXAnim)
local Stage = require(script.Parent.DemoStage)

local Demo = {}
Demo.KEY = "DEMO-SLASH"
Demo.TITLE = "Violet Rend (katana combo)"
Demo.ORDER = 1
Demo.LIFECYCLE = 2 -- start / stop / failure behaviour (2026-12-05); the look is Demo.REV

-- round 5 (2026-12-05 night): every visible layer uses a catalogue texture of the reference place
-- (skill/references/reference-textures.md, skill/assets/reference_textures.json); the reference effect each one comes
-- from is noted.  The cut is drawn as light: a saturated violet tint times a high Brightness clips the texture's core to
-- white and leaves the hue in its falloff (the references' recipe); dark is only a thin partner behind the light.
Demo.TEX = {
	-- crescents (VelocityPerpendicular in the cut plane).  Measured at Rotation 0 from above (d1u orientation still):
	-- arc middle at 135 / 165 / 215 / -30 deg (0 = +X, 90 = -Z), outer radius 0.91 / 0.83 / 0.90 / 0.96 of Size
	cresBrush = 16445026823, -- CARNAGE slash crescent: brush stroke with streaks
	cresCrisp = 126992743918388, -- LOVE-SKILL crisp tapered crescent
	cresThin = 122460061985642, -- CARNAGE / MONARCH thin crescent with a sparkly edge
	cresSoft = 12104767407, -- CARNAGE / ICESHOT soft crescent (the dark partner)
	-- strips (Beam / Trail textures in the place: they flow along the image's Y axis, as a Beam needs)
	stripHot = 1849531275, -- LQ-SAFE thin streak strip: hot core lines
	stripStreak = 6091474388, -- LQ-SAFE scratchy streak tile: the fast streaks along the cut
	stripSoft = 16892512753, -- AQUA-AURA soft band: wide glow, and the thin dark partner
	stripRag = 16892471050, -- GALACTIC-AURA ragged band
	trailStreak = 18227822694, -- TRAIL-2 / TRAIL-9 streaky fade (blade trail)
	trailFlame = 18734775448, -- TRAIL-5 / TRAIL-6 flame trail (blade trail glow)
	-- streak particles (VelocityParallel)
	streakThin = 7994629137, -- LOVE-SKILL thin horizontal streak (image X along the velocity, Rotation 0)
	streakDash = 93070404761491, -- LOVE-SKILL 4x4 dashes
	speedline = 93738574134166, -- CHARA-SLASH1/2 SpeedLine 4x4 (vertical: Rotation 90)
	impactStreak = 13997926164, -- CHARA-SLASH1/2 "Downward Impact" 4x4 (vertical: Rotation 90)
	-- contact
	flare = 107202748597502, -- MAINEXP Flares8: hot flash
	starburst = 88146287569612, -- LOVE-SKILL spiky white starburst
	radial = 12043778355, -- LOVE-SKILL radial thin streak burst
	jag = 127136593142768, -- ICESHOT jagged shard burst
	ring = 133650067075481, -- ICESHOT crisp ring with a ragged fringe (finisher)
	glow = 6673021984, -- CARNAGE / JOYBOY / MONARCH wide soft glow
	-- small scale
	spec = 10747986900, -- MAINEXP Specs1
	flecks = 82473136093916, -- LOVE-SKILL 4x4 thin jagged flecks
	flares = 14379746490, -- MAINEXP Flares1 4x4
	star4 = 17062452122, -- MAINEXP Star12 (thin four-point star)
	lens = 15615341722, -- ICESHOT lens flare with long rays (wind-up glint)
	-- Phase B part 2, rev 9: the follow-through (what the rend leaves in the 0.2 to 0.7 s after the hit)
	scarSmoke = 6045867277, -- LQ-SAFE vertical smoke-wisp tile (beam strip): the scar seam
	curl = 9732664178, -- LOVE-SKILL / VOIDSTORM 4x4 thin curly wisps: vapour curling off the seam
	wisp = 89816655384560, -- LOVE-SKILL / VOIDSTORM 4x4 faint wisps: soft vapour behind the curls
	shard = 16010698693, -- LQ-RAINBFLAME 4x4 small triangular shards: pieces of the tear that fall
}
-- rounds 1-4 used textures made for this demo (recipes/demo_slash.py); none is used any more.  Their ids, for the record:
Demo.OLD_TEX = {
	hero = 89329088442111, -- rend2_hero_strip: coloured strip along the crescent's UVs (U tail -> head, V inner -> outer edge)
	heroMask = 136997332412229, -- rend2_hero_mask: emissive mask (white core 1 .. ink 0)
	rough = 139320481213641, -- rend2_rough_white: roughness 1 (the surface stops mirroring the sky)
	band = 79625830856573, -- rend2_band_strip: ragged torn band, tiles along U (beams along the cut line)
	shred = 89321955504763, -- rend2_shred_4x4: torn streak tearing into flakes (VelocityParallel thrust)
	rift = 100227400537466, -- rend2_rift_lens: lens-shaped dark sliver, violet rim, white lips (beam, Stretch)
	-- round 3 (2026-12-05), recipes rend3_* (seed 11), coloured textures: tint them white, LE 0
	star = 111155854389484, -- rend3_star_4x4: torn star burst, three-value spikes (white core, violet, ink edge, violet rim)
	spike = 90288711382028, -- rend3_spike_4x4: one weighty ragged three-value spike along +X that tears from the tail
	bandInk = 110655624483025, -- rend3_band_ink: torn ink band with a violet rim on every edge (reads on dark ground)
	shardRim = 73143654626252, -- rend3_shard_rim_4x4: tumbling ink shard, violet rim flaring lilac (Loop, random start)
	-- round 4 (2026-12-05), recipes rend4_* (seed 11), coloured textures: tint white, LE 0..0.4
	streak = 76829621977107, -- rend4_streak_4x4 (pass 2; pass 1 = 123995600961165, 1-3 streaks, too sparse): 2-5 thin tapered streaks along +X (Loop, FlipFps 1, random start)
	glowShard = 85223833636705, -- rend4_glow_shard_4x4: tumbling lilac-white crystal, violet edge, thin ink outline (Loop)
	shock = 126246174416826, -- rend4_shock_4x4: torn shock ring with a body (white lip, violet, ink edge, violet rim), OneShot
	-- round 1 decal strips (no longer used): ink 88048436126597, edge 105571114944297, core 96095942797574
}

-- palette, the value ladder (darkest to brightest): ink -> deep violet -> saturated violet -> lilac -> white
local C = {
	ink = "#0a0314", deep = "#3c1280", violet = "#7d2eff", hot = "#a877ff", lilac = "#d6bcff", white = "#ffffff",
	magenta = "#ff9df0", -- small accent only (blade glint)
}
local RunService = game:GetService("RunService")

-- staging: the caster starts this far in front of its stage origin (the target stands 14 studs ahead)
Demo.START_Z = -7.5
Demo.TRAIL_SPEED = 70 -- studs / s: blade trail visible while the tip is faster than this
local DT = 1 / 60

----------------------------------------------------------------------------------------------------
-- rig data and leg IK
----------------------------------------------------------------------------------------------------

local function rigInfo(rig: Model)
	local map = Anim.bind(rig)
	local info = { map = map, j = {} }
	for name, jnt in pairs(map) do
		local parent, c0, c1 = Anim.jointFrame(jnt)
		info.j[name] = { parent = parent, c0 = c0, c1 = c1 }
	end
	local hrp = rig.PrimaryPart
	local hum = rig:FindFirstChildOfClass("Humanoid")
	info.ground = -(hum.HipHeight + hrp.Size.Y / 2) -- ground height in HRP space
	local function len(a, b) return (info.j[a].c1.Position - info.j[b].c0.Position).Magnitude end
	info.L1 = len("LeftUpperLeg", "LeftLowerLeg") -- hip -> knee
	info.L2 = len("LeftLowerLeg", "LeftFoot") -- knee -> ankle
	local foot = rig:FindFirstChild("LeftFoot")
	info.ankleH = info.j.LeftFoot.c1.Position.Y + foot.Size.Y / 2 -- ankle above the sole
	return info
end

-- rotation of a joint's Transform that gives `childRot` for a parent at `parentRot`:
-- child = parent * C0 * T * C1^-1  ->  T = C0^-1 * parent^-1 * child * C1   (rotation parts only)
local function jointT(j, parentRot: CFrame, childRot: CFrame): CFrame
	return (j.c0.Rotation:Inverse() * parentRot:Inverse() * childRot * j.c1.Rotation).Rotation
end

local function frameFrom(top: Vector3, bottom: Vector3, pole: Vector3): CFrame
	local Y = (top - bottom).Unit
	local pz = pole - Y * pole:Dot(Y)
	if pz.Magnitude < 1e-4 then pz = Vector3.new(0, 0, -1) end
	local Z = -pz.Unit
	local X = Y:Cross(Z)
	return CFrame.fromMatrix(Vector3.zero, X, Y, Z)
end

-- foot keys: { t, x, z, yaw (deg), arc = lift height of the segment that starts here, pitch (deg, toe down +) }
local function footAt(keys, t: number)
	if t <= keys[1][1] then return keys[1], 0 end
	for i = 1, #keys - 1 do
		local a, b = keys[i], keys[i + 1]
		if t <= b[1] then
			local u = (t - a[1]) / math.max(b[1] - a[1], 1e-6)
			local s = u * u * (3 - 2 * u)
			local lift = (a.arc or 0) * math.sin(math.pi * u)
			return {
				0, a[2] + (b[2] - a[2]) * s, a[3] + (b[3] - a[3]) * s, (a[4] or 0) + ((b[4] or 0) - (a[4] or 0)) * s,
				pitch = (a.pitch or 0) + ((b.pitch or 0) - (a.pitch or 0)) * s,
			}, lift
		end
	end
	return keys[#keys], 0
end

-- adds IK leg tracks (UpperLeg, LowerLeg, Foot per side) to clip, sampled every DT
local function solveLegs(info, clip, feet)
	local clamped = 0
	local rootJ = info.j.LowerTorso
	for _, side in ipairs({ "Left", "Right" }) do
		local keys = feet[side]
		local hipJ, kneeJ, ankleJ = info.j[side .. "UpperLeg"], info.j[side .. "LowerLeg"], info.j[side .. "Foot"]
		local trH, trK, trA = {}, {}, {}
		local n = math.floor(clip.length / DT + 0.5)
		for i = 0, n do
			local t = i * DT
			local Troot = clip.tracks.LowerTorso and Anim._sample(clip.tracks.LowerTorso, t) or CFrame.identity
			local LT = rootJ.c0 * Troot * rootJ.c1:Inverse()
			local H = (LT * hipJ.c0).Position
			local f, lift = footAt(keys, t)
			local yaw = math.rad(f[4] or 0)
			local Apos = Vector3.new(f[2], info.ground + info.ankleH + lift, f[3])
			local pole = Vector3.new(-math.sin(yaw), 0, -math.cos(yaw)) + Vector3.new(0, 0.15, 0)
			local d = Apos - H
			local maxd = info.L1 + info.L2 - 1e-3
			local dist = d.Magnitude
			if dist > maxd then
				clamped += 1
				dist = maxd
			end
			local u = d.Unit
			local cosA = math.clamp((info.L1 ^ 2 + dist ^ 2 - info.L2 ^ 2) / (2 * info.L1 * dist), -1, 1)
			local sinA = math.sqrt(math.max(0, 1 - cosA * cosA))
			local p = pole - u * pole:Dot(u)
			p = p.Magnitude > 1e-4 and p.Unit or Vector3.new(0, 0, -1)
			local K = H + u * (info.L1 * cosA) + p * (info.L1 * sinA)
			local A2 = H + u * dist
			local Rth = frameFrom(H, K, pole)
			local Rsh = frameFrom(K, A2, pole)
			local Rft = CFrame.Angles(0, yaw, 0) * CFrame.Angles(-math.rad(f.pitch or 0), 0, 0)
			table.insert(trH, { t, jointT(hipJ, LT.Rotation, Rth), "Linear" })
			table.insert(trK, { t, jointT(kneeJ, Rth, Rsh), "Linear" })
			table.insert(trA, { t, jointT(ankleJ, Rsh, Rft), "Linear" })
		end
		clip.tracks[side .. "UpperLeg"], clip.tracks[side .. "LowerLeg"], clip.tracks[side .. "Foot"] = trH, trK, trA
	end
	return clamped
end

-- right arm from directions (HRP space): upper arm along arm.up, elbow bent arm.bend degrees toward the blade side,
-- katana blade along arm.blade with its cutting edge along arm.edge (or arm.axis x blade: the edge leads the swing)
local function solveArm(info, Rut: CFrame, arm)
	local blade = arm.blade.Unit
	local edge = arm.edge or arm.axis:Cross(blade)
	edge = (edge - blade * edge:Dot(blade)).Unit
	local Y = -arm.up.Unit
	local bendDir = blade - Y * blade:Dot(Y)
	if bendDir.Magnitude < 0.05 then bendDir = edge end
	local Z = -bendDir.Unit
	local Rua = CFrame.fromMatrix(Vector3.zero, Y:Cross(Z), Y, Z)
	local Rfa = Rua * CFrame.Angles(math.rad(arm.bend or 0), 0, 0)
	local kz = -edge
	local Rk = CFrame.fromMatrix(Vector3.zero, blade:Cross(kz), blade, kz)
	local grip = info.j.Katana
	local Rh = Rk * grip.c1.Rotation * grip.c0.Rotation:Inverse()
	return jointT(info.j.RightUpperArm, Rut, Rua), jointT(info.j.RightLowerArm, Rua, Rfa), jointT(info.j.RightHand, Rfa, Rh)
end

-- forward kinematics in HRP space (HRP = identity) for one part at clip time t
local function fk(info, clip, t: number, name: string): CFrame
	local cache = {}
	local function world(n: string): CFrame
		if cache[n] then return cache[n] end
		local j = info.j[n]
		if not j then return CFrame.identity end -- HumanoidRootPart
		local tr = clip.tracks[n]
		local cf = world(j.parent) * j.c0 * (tr and Anim._sample(tr, t) or CFrame.identity) * j.c1:Inverse()
		cache[n] = cf
		return cf
	end
	return world(name)
end

----------------------------------------------------------------------------------------------------
-- body animation (hand keyed).  Pose entries are { rx, ry, rz [, px, py, pz] } in degrees / studs, Transform of the
-- joint that moves that part (VFXAnim.clipFromPoses).  +ry turns left, +rx on Root / Waist leans back,
-- +rx on an UpperArm lifts it forward.  Foot keys are in the caster's HRP space at the start mark (x right, -z forward).
----------------------------------------------------------------------------------------------------

-- direction helper: yaw (deg, 0 = forward, +90 = left) and pitch (deg, + = up) -> unit vector in HRP space
local function dir(yaw: number, pitch: number): Vector3
	local y, p = math.rad(yaw), math.rad(pitch)
	return Vector3.new(-math.sin(y) * math.cos(p), math.sin(p), -math.cos(y) * math.cos(p))
end
local UP = Vector3.yAxis
local DIAG = Vector3.new(0.8, -0.6, 0) -- swing axis of the rising diagonal (low-left -> high-right)
local FLAT = Vector3.new(-0.7, 1, 0).Unit -- swing axis of cut 1: falling from the right to the left (r2: 22 -> about 35 deg, the 22 deg plane was edge-on in every chest-height view, d1rc_hero_only_*_cue1)

--[[ arm = { up = upper-arm direction, bend = elbow degrees, blade = blade direction, axis = swing axis (edge = axis x blade)
	or edge = explicit edge direction }, all in HRP space.  Solved to joint Transforms by solveArm; the head is aimed at
	the target automatically on every pose. ]]
local CASTER_POSES = {
	-- ready stance: side-on, knees soft, blade forward at chest height, tip at the target's eyes
	{ t = 0.00, ease = "Sine", dir = "InOut",
		LowerTorso = { -4, -30, 0, 0, -0.32, 0 }, UpperTorso = { -4, -8, 0 },
		arm = { up = dir(-12, -50), bend = 55, blade = dir(4, 14), edge = -UP },
		LeftUpperArm = { 35, 30, -12 }, LeftLowerArm = { 70, 0, 0 }, LeftHand = { 0, 0, 0 } },
	-- dip before the wind-up (settles down a touch)
	{ t = 0.07, ease = "Quad", dir = "Out",
		LowerTorso = { -6, -32, 0, 0, -0.40, 0.02 }, UpperTorso = { -6, -10, 0 } },
	-- CUT 1 anticipation: coil right, weight back, blade drawn behind the right shoulder (glint)
	{ t = 0.29, ease = "Quad", dir = "In",
		LowerTorso = { -2, -52, 0, 0.05, -0.55, 0.25 }, UpperTorso = { 0, -32, 4 },
		arm = { up = dir(-118, 30), bend = 22, blade = dir(-150, 52), axis = FLAT },
		LeftUpperArm = { 80, 45, 0 }, LeftLowerArm = { 15, 0, 0 } },
	-- CUT 1 contact: blade crosses the target, arm and blade in one line
	{ t = 0.395, ease = "Quad", dir = "Out",
		LowerTorso = { -8, 2, 0, 0, -0.52, -1.45 }, UpperTorso = { -6, 12, -2 },
		arm = { up = dir(-8, -12), bend = 6, blade = dir(4, -15), axis = FLAT },
		LeftUpperArm = { -25, 10, -45 }, LeftLowerArm = { 20, 0, 0 } },
	-- CUT 1 follow-through: overshoot across to the left
	{ t = 0.48, ease = "Sine", dir = "InOut",
		LowerTorso = { -10, 40, 0, 0, -0.58, -1.68 }, UpperTorso = { -8, 44, -5 },
		arm = { up = dir(78, -34), bend = 16, blade = dir(112, -44), axis = FLAT },
		LeftUpperArm = { -35, -10, -55 }, LeftLowerArm = { 30, 0, 0 } },
	-- settle and hold (the residue reads against a stopped pose)
	{ t = 0.59, ease = "Sine", dir = "InOut",
		LowerTorso = { -8, 32, 0, 0, -0.54, -1.62 }, UpperTorso = { -6, 36, -4 },
		arm = { up = dir(70, -30), bend = 18, blade = dir(100, -32), axis = FLAT },
		LeftUpperArm = { -28, -5, -45 }, LeftLowerArm = { 28, 0, 0 } },
	{ t = 0.67, ease = "Quad", dir = "InOut",
		LowerTorso = { -8, 30, 0, 0, -0.56, -1.60 }, UpperTorso = { -6, 34, -4 } },
	-- CUT 2 anticipation: drop low, coil left, blade low beside the left hip pointing back (glint)
	{ t = 0.95, ease = "Quad", dir = "In",
		LowerTorso = { -12, 46, 0, 0, -0.88, -1.50 }, UpperTorso = { -10, 30, 6 },
		arm = { up = Vector3.new(-0.35, -0.85, -0.4), bend = 14, blade = Vector3.new(-0.55, -0.4, 0.68), axis = DIAG },
		LeftUpperArm = { 40, -30, -20 }, LeftLowerArm = { 60, 0, 0 } },
	-- CUT 2 contact: rising diagonal across the target, body unwinding and rising
	{ t = 1.045, ease = "Quad", dir = "Out",
		LowerTorso = { -4, -2, 0, 0, -0.42, -1.85 }, UpperTorso = { -2, -14, -6 },
		arm = { up = Vector3.new(0.22, -0.08, -0.97), bend = 5, blade = Vector3.new(0.05, 0.1, -0.99), axis = DIAG },
		LeftUpperArm = { -30, 20, -40 }, LeftLowerArm = { 20, 0, 0 } },
	-- CUT 2 follow-through: blade up over the right shoulder, overshoot
	{ t = 1.14, ease = "Sine", dir = "InOut",
		LowerTorso = { 4, -40, 0, 0, -0.24, -1.95 }, UpperTorso = { 6, -30, -8 },
		arm = { up = Vector3.new(0.6, 0.72, 0.15), bend = 10, blade = Vector3.new(0.5, 0.75, 0.43), axis = DIAG },
		LeftUpperArm = { -40, 30, -50 }, LeftLowerArm = { 25, 0, 0 } },
	-- finisher pose, held
	{ t = 1.26, ease = "Sine", dir = "InOut",
		LowerTorso = { 2, -34, 0, 0, -0.30, -1.92 }, UpperTorso = { 4, -26, -6 },
		arm = { up = Vector3.new(0.58, 0.74, 0.05), bend = 12, blade = Vector3.new(0.55, 0.78, 0.3), axis = DIAG },
		LeftUpperArm = { -34, 25, -44 }, LeftLowerArm = { 24, 0, 0 } },
	{ t = 1.70, ease = "Back", dir = "In",
		LowerTorso = { 2, -33, 0, 0, -0.32, -1.92 }, UpperTorso = { 4, -25, -6 },
		arm = { up = Vector3.new(0.58, 0.72, 0.08), bend = 13, blade = Vector3.new(0.56, 0.76, 0.32), axis = DIAG } },
	-- recover: flick the blade down to the right (chiburi), then step back into the ready stance
	{ t = 1.84, ease = "Quad", dir = "Out",
		LowerTorso = { -4, -36, 0, 0, -0.40, -1.90 }, UpperTorso = { -2, -12, 0 },
		arm = { up = dir(-35, -45), bend = 15, blade = dir(-40, -40), edge = Vector3.new(0.3, -0.6, 0.7) },
		LeftUpperArm = { 20, 20, -10 }, LeftLowerArm = { 50, 0, 0 } },
	{ t = 2.02, ease = "Sine", dir = "InOut", LowerTorso = { -4, -34, 0, 0, -0.42, -1.30 } },
	{ t = 2.20, ease = "Sine", dir = "InOut", LowerTorso = { -4, -31, 0, 0, -0.36, -0.40 } },
	{ t = 2.40, ease = "Sine", dir = "InOut",
		LowerTorso = { -4, -30, 0, 0, -0.32, 0 }, UpperTorso = { -4, -8, 0 },
		arm = { up = dir(-12, -50), bend = 55, blade = dir(4, 14), edge = -UP },
		LeftUpperArm = { 35, 30, -12 }, LeftLowerArm = { 70, 0, 0 }, LeftHand = { 0, 0, 0 } },
}

-- front (left) foot steps in on each cut; the rear foot drags up during the lunge (suriashi); three steps back at the end
local CASTER_FEET = {
	Left = {
		{ 0.00, -0.62, -0.85, 18 }, { 0.17, -0.62, -0.85, 18, arc = 0.45 }, { 0.355, -0.66, -2.45, 14 },
		{ 0.95, -0.66, -2.45, 14, arc = 0.3 }, { 1.03, -0.62, -3.00, 8 },
		{ 1.84, -0.62, -3.00, 8, arc = 0.35 }, { 2.02, -0.60, -1.40, 12 },
		{ 2.16, -0.60, -1.40, 12, arc = 0.3 }, { 2.34, -0.62, -0.85, 18 },
	},
	Right = {
		{ 0.00, 0.72, 0.70, -48 }, { 0.30, 0.72, 0.70, -48, arc = 0.08, pitch = 20 }, { 0.44, 0.75, -0.55, -45 },
		{ 0.98, 0.75, -0.55, -45, arc = 0.06, pitch = 15 }, { 1.08, 0.78, -1.00, -42 },
		{ 2.02, 0.78, -1.00, -42, arc = 0.35 }, { 2.22, 0.72, 0.70, -48 },
	},
}

local CASTER_LENGTH = 2.45
local WINDOWS = { { 0.30, 0.47 }, { 0.96, 1.13 } } -- where to look for the fastest tip frame of each swing

-- target flinch clips (target faces the caster; +rx on Root leans away from the caster)
local FLINCH = {
	{ -- hit 1: horizontal cut pushes the target to its right (the cut travels world -X)
		length = 0.75,
		poses = {
			{ t = 0.00, ease = "Linear", LowerTorso = { 10, 14, -6, 0.12, -0.12, 0.30 }, UpperTorso = { 10, 16, -6 }, Head = { 14, 10, 0 },
				RightUpperArm = { -15, 0, 22 }, LeftUpperArm = { -20, 0, -28 }, RightLowerArm = { 20, 0, 0 }, LeftLowerArm = { 25, 0, 0 } },
			{ t = 0.07, ease = "Quad", dir = "Out", LowerTorso = { 11, 15, -6, 0.13, -0.13, 0.32 }, UpperTorso = { 11, 17, -6 }, Head = { 15, 11, 0 } },
			{ t = 0.20, ease = "Sine", dir = "InOut", LowerTorso = { 15, 20, -8, 0.16, -0.16, 0.40 }, UpperTorso = { 16, 24, -8 }, Head = { 22, 14, 0 },
				RightUpperArm = { -25, 0, 30 }, LeftUpperArm = { -30, 0, -38 }, RightLowerArm = { 30, 0, 0 }, LeftLowerArm = { 35, 0, 0 } },
			{ t = 0.75, LowerTorso = { 2, 3, 0, 0, -0.04, 0.10 }, UpperTorso = { 2, 4, 0 }, Head = { 2, 2, 0 },
				RightUpperArm = { 0, 0, 4 }, LeftUpperArm = { 0, 0, -4 }, RightLowerArm = { 4, 0, 0 }, LeftLowerArm = { 4, 0, 0 } },
		},
		feet = {
			Left = { { 0, -0.5, 0, 0 }, { 0.75, -0.5, 0, 0 } },
			Right = { { 0, 0.5, 0, 0 }, { 0.75, 0.5, 0, 0 } },
		},
	},
	{ -- hit 2: rising diagonal lifts and throws the target back; it staggers one step and stays up
		length = 1.25,
		poses = {
			{ t = 0.00, ease = "Linear", LowerTorso = { 18, -18, 10, -0.15, 0.05, 0.50 }, UpperTorso = { 18, -16, 10 }, Head = { 22, -12, 0 },
				RightUpperArm = { -30, 0, 40 }, LeftUpperArm = { -35, 0, -45 }, RightLowerArm = { 25, 0, 0 }, LeftLowerArm = { 30, 0, 0 } },
			{ t = 0.09, ease = "Quad", dir = "Out", LowerTorso = { 19, -19, 10, -0.16, 0.05, 0.52 }, UpperTorso = { 19, -17, 10 }, Head = { 23, -13, 0 } },
			{ t = 0.30, ease = "Sine", dir = "InOut", LowerTorso = { 24, -24, 12, -0.25, -0.20, 1.15 }, UpperTorso = { 26, -22, 12 }, Head = { 30, -16, 0 },
				RightUpperArm = { -45, 0, 55 }, LeftUpperArm = { -50, 0, -60 }, RightLowerArm = { 40, 0, 0 }, LeftLowerArm = { 45, 0, 0 } },
			{ t = 0.62, ease = "Sine", dir = "InOut", LowerTorso = { 10, -10, 4, -0.15, -0.30, 1.25 }, UpperTorso = { 14, -8, 4 }, Head = { 14, -6, 0 },
				RightUpperArm = { -10, 0, 20 }, LeftUpperArm = { -14, 0, -24 }, RightLowerArm = { 20, 0, 0 }, LeftLowerArm = { 22, 0, 0 } },
			{ t = 1.25, LowerTorso = { 2, -2, 0, 0, -0.06, 1.20 }, UpperTorso = { 2, -2, 0 }, Head = { 2, 0, 0 },
				RightUpperArm = { 0, 0, 4 }, LeftUpperArm = { 0, 0, -4 }, RightLowerArm = { 4, 0, 0 }, LeftLowerArm = { 4, 0, 0 } },
		},
		feet = {
			Left = { { 0, -0.5, 0, 0 }, { 0.10, -0.5, 0, 0, arc = 0.4 }, { 0.32, -0.55, 1.10, 6 }, { 1.25, -0.55, 1.10, 6 } },
			Right = { { 0, 0.5, 0, 0 }, { 0.24, 0.5, 0, 0, arc = 0.3 }, { 0.48, 0.52, 1.25, -6 }, { 1.25, 0.52, 1.25, -6 } },
		},
	},
}

local rigCache = setmetatable({}, { __mode = "k" }) -- [caster rig] = clip, hits, markers, flinch clips (round 5: per rig)
local isoCache = {} -- isolation clones of the template folder

local function stage()
	return Stage.get() or error("DemoSlash: Workspace.VFXDemoStage is missing (DemoStage.build())")
end

-- build (once per caster rig) the caster clip, measure the blade, place the cut frames and markers.
-- caster / target default to the demo stage's rigs; any R15 rig that carries the stage katana (a "Katana" part with
-- BladeBase / BladeMid / BladeTip attachments on a joint named Katana) works.  target may be nil (no flinch clips).
-- LIFECYCLE 2: what the cast reads from a rig, checked before anything is read.
local LEG_PARTS = { "LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" }
local ARM_PARTS = { "UpperTorso", "Head", "RightUpperArm", "RightLowerArm", "RightHand" }
local BLADE_ATTS = { "BladeBase", "BladeMid", "BladeTip" }

-- nil when the rig has everything, else a text that names what is missing.  blade = true: a caster (needs the right
-- arm and the stage katana on a joint); false: a target (only what its flinch clips read).
local function rigProblem(rig, blade: boolean): string?
	if typeof(rig) ~= "Instance" or not rig:IsA("Model") then return "it is not a Model" end
	if not rig:IsDescendantOf(workspace) then return "it is not in the Workspace" end
	local miss = {}
	if not rig.PrimaryPart then table.insert(miss, "PrimaryPart (HumanoidRootPart)") end
	if not rig:FindFirstChildOfClass("Humanoid") then table.insert(miss, "Humanoid") end
	local map = Anim.bind(rig)
	local function parts(list)
		for _, n in ipairs(list) do
			local p = rig:FindFirstChild(n)
			if not (p and p:IsA("BasePart")) then
				table.insert(miss, n)
			elseif not map[n] then
				table.insert(miss, "the joint that moves " .. n)
			end
		end
	end
	parts(LEG_PARTS)
	if blade then
		parts(ARM_PARTS)
		local katana = rig:FindFirstChild("Katana")
		if not (katana and katana:IsA("BasePart")) then
			table.insert(miss, "Katana")
		else
			if not map.Katana then table.insert(miss, "Grip (the joint from RightHand to Katana)") end
			for _, n in ipairs(BLADE_ATTS) do
				local a = katana:FindFirstChild(n)
				if not (a and a:IsA("Attachment")) then table.insert(miss, "Katana." .. n) end
			end
		end
	end
	if #miss == 0 then return nil end
	return "it has no " .. table.concat(miss, ", ")
end

-- The stage caster without a katana gets the package's katana prop, exactly as DemoStage.build({ katana = ... }) gives
-- it (the documented DemoStage.build() call leaves the caster unarmed).  Other casters are never changed.
local function armStageCaster(caster)
	local st = Stage.get()
	if not st or st:FindFirstChild("Caster") ~= caster or caster:FindFirstChild("Katana") then return end
	local props = VFXSkill:FindFirstChild("Props")
	local prop = props and props:FindFirstChild("Katana")
	if prop and prop:IsA("BasePart") then pcall(Stage.build, { katana = prop }) end
end

--[[ Demo.check(caster?, target?) -> ok, reason      Can this rig cast?  caster nil = the demo stage's Caster (it is
	given the katana prop first when it has none).  reason names every missing part.  play() and build() call it and
	fail soft; game code may call it before offering the ability. ]]
function Demo.check(caster: Model?, target: Model?): (boolean, string?)
	if caster == nil then
		local st = Stage.get()
		if not st then return false, "Workspace.VFXDemoStage is missing (DemoStage.build())" end
		caster = st:FindFirstChild("Caster")
		if not caster then return false, "Workspace.VFXDemoStage has no Caster" end
	end
	armStageCaster(caster)
	local why = rigProblem(caster, true)
	if why then return false, string.format("caster %s cannot cast: %s", typeof(caster) == "Instance" and caster:GetFullName() or tostring(caster), why) end
	if target then
		why = rigProblem(target, false)
		if why then return false, string.format("target %s cannot flinch: %s", typeof(target) == "Instance" and target:GetFullName() or tostring(target), why) end
	end
	return true, nil
end

function Demo.clips(caster: Model?, target: Model?)
	if not caster then
		local st = stage()
		caster, target = st:FindFirstChild("Caster"), target or st:FindFirstChild("Target")
		armStageCaster(caster)
	end
	local have = rigCache[caster]
	if have and have.clip and have.target == target then return have end
	-- (LIFECYCLE 2) a readable error instead of "attempt to index nil"; play() and build() never get here with a bad rig
	local why = rigProblem(caster, true)
	if why then error(string.format("DemoSlash.clips: caster %s: %s", tostring(caster), why), 2) end
	local cache = { target = target }
	local flinchRig = target
	if target and rigProblem(target, false) then flinchRig = nil end -- a target that cannot flinch: no flinch clips
	local info = rigInfo(caster)
	local poses = {}
	for i, p in ipairs(CASTER_POSES) do
		local q = {}
		for key, v in pairs(p) do
			if key ~= "arm" then q[key] = v end
		end
		poses[i] = q
	end
	local clip = Anim.clipFromPoses({ length = CASTER_LENGTH, poses = poses })
	clip.length = CASTER_LENGTH
	-- right arm (aim solve) and head (looks at the target) on every pose time, from the torso pose at that time
	local tChest = Vector3.new(0, 0.45, -(14 + Demo.START_Z))
	local trUA, trLA, trH, trHead = {}, {}, {}, {}
	for _, p in ipairs(CASTER_POSES) do
		local ut = fk(info, clip, p.t, "UpperTorso")
		if p.arm then
			local a, b, h = solveArm(info, ut.Rotation, p.arm)
			table.insert(trUA, { p.t, a, p.ease or "Sine", p.dir or "InOut" })
			table.insert(trLA, { p.t, b, p.ease or "Sine", p.dir or "InOut" })
			table.insert(trH, { p.t, h, p.ease or "Sine", p.dir or "InOut" })
		end
		local neck = info.j.Head
		local headPos = (ut * neck.c0).Position + Vector3.new(0, 0.5, 0)
		local look = CFrame.lookAt(headPos, tChest + Vector3.new(0, 0.4, 0)).Rotation
		local want = ut.Rotation:Lerp(look, 0.85)
		table.insert(trHead, { p.t, jointT(neck, ut.Rotation, want), p.ease or "Sine", p.dir or "InOut" })
	end
	clip.tracks.RightUpperArm, clip.tracks.RightLowerArm, clip.tracks.RightHand, clip.tracks.Head = trUA, trLA, trH, trHead
	cache.clamped = solveLegs(info, clip, CASTER_FEET)

	-- measure the blade tip every frame (HRP space)
	local katana = caster:FindFirstChild("Katana")
	local tipOff = katana.BladeTip.CFrame
	local baseOff = katana.BladeBase.CFrame
	local samples = {}
	local n = math.floor(CASTER_LENGTH / DT + 0.5)
	for i = 0, n do
		local t = i * DT
		local k = fk(info, clip, t, "Katana")
		samples[i + 1] = { t = t, tip = (k * tipOff).Position, base = (k * baseOff).Position, edge = k.LookVector }
	end
	for i = 2, #samples do
		samples[i].speed = (samples[i].tip - samples[i - 1].tip).Magnitude / DT
	end
	samples[1].speed = 0
	cache.samples = samples

	local function tipAt(t)
		return (fk(info, clip, t, "Katana") * tipOff).Position
	end
	-- cue = fastest tip frame inside each swing window
	local markers = {}
	cache.hits = {}
	for h, w in ipairs(WINDOWS) do
		local best, bt = 0, w[1]
		for _, s in ipairs(samples) do
			if s.t >= w[1] and s.t <= w[2] and s.speed > best then best, bt = s.speed, s.t end
		end
		-- trail window: contiguous frames around the cue faster than TRAIL_SPEED
		local on, off = bt, bt
		for _, s in ipairs(samples) do
			if s.t <= bt and s.t >= w[1] - 0.15 and s.speed >= Demo.TRAIL_SPEED and s.t < on then on = s.t end
			if s.t >= bt and s.t <= w[2] + 0.1 and s.speed >= Demo.TRAIL_SPEED and s.t > off then off = s.t end
		end
		-- cut frame from a circle through the tip 2 frames before, at and 2 frames after the cue
		local pa, pb, pc = tipAt(bt - 3 * DT), tipAt(bt), tipAt(bt + 2 * DT)
		local ab, ac = pa - pb, pc - pb
		local nrm = ab:Cross(ac)
		local centre
		if nrm.Magnitude > 1e-5 then
			-- circumcentre of the triangle (pa, pb, pc)
			local a, b = pa - pc, pb - pc
			local axb = a:Cross(b)
			centre = pc + (b * a:Dot(a) - a * b:Dot(b)):Cross(axb) / (2 * axb:Dot(axb))
		else
			centre = pb - (fk(info, clip, bt, "Katana") * tipOff).RightVector * 5
		end
		local radius = math.clamp((pb - centre).Magnitude, 3.5, 8)
		local n = nrm.Magnitude > 1e-5 and nrm.Unit or Vector3.yAxis
		-- contact point: the target's chest projected onto the swing plane, then onto the tip's circle
		local tChest = Vector3.new(0, 0.45, -(14 + Demo.START_Z))
		local rel = tChest - centre
		rel = rel - n * rel:Dot(n)
		local O = rel.Magnitude > 0.1 and rel.Unit or (pb - centre).Unit
		local P = centre + O * radius
		local X = n:Cross(O)
		if X:Dot(pc - pa) < 0 then X = -X end
		local Y = X:Cross(O)
		-- origin = contact point on the blade-tip circle, X = cut direction there, Y = plane normal, -Z = outward
		local frame = CFrame.fromMatrix(P, X, Y)
		local hitLocal = Vector3.zero
		cache.hits[h] = {
			cue = bt, speed = best, trailOn = on, trailOff = off, frame = frame, radius = radius,
			hit = hitLocal, tip = pb, contact = P, base = samples[math.floor(bt / DT + 0.5) + 1].base,
			edgeDot = samples[math.floor(bt / DT + 0.5) + 1].edge:Dot(X),
		}
		table.insert(markers, { t = bt, name = "Hit" .. h })
		table.insert(markers, { t = math.max(0, on - DT), name = "TrailOn" .. h })
		table.insert(markers, { t = off + DT, name = "TrailOff" .. h })
	end
	table.insert(markers, { t = 0.19, name = "Glint1" })
	table.insert(markers, { t = 0.84, name = "Glint2" })
	table.insert(markers, { t = 0.355, name = "Step1" })
	table.insert(markers, { t = 1.03, name = "Step2" })
	table.sort(markers, function(a, b) return a.t < b.t end)
	clip.markers = markers
	cache.clip = clip
	cache.info = info

	-- target flinch clips
	cache.flinch = {}
	if flinchRig then
		local tinfo = rigInfo(flinchRig)
		for i, f in ipairs(FLINCH) do
			local fc = Anim.clipFromPoses({ length = f.length, poses = f.poses })
			fc.length = f.length
			solveLegs(tinfo, fc, f.feet)
			cache.flinch[i] = fc
		end
	end
	rigCache[caster] = cache
	return cache
end

-- measured timing as text (Edit or Play)
function Demo.analyze(verbose: boolean?)
	local c = Demo.clips()
	local out = { string.format("IK clamped samples: %d", c.clamped) }
	for h, hit in ipairs(c.hits) do
		table.insert(out, string.format(
			"hit %d: cue %.3f s, tip %.0f studs/s, trail %.3f-%.3f, radius %.2f, tip (%.2f, %.2f, %.2f), contact (%.2f, %.2f, %.2f), edge.dir %.2f, plane tilt %.0f deg",
			h, hit.cue, hit.speed, hit.trailOn, hit.trailOff, hit.radius, hit.tip.X, hit.tip.Y, hit.tip.Z, hit.contact.X, hit.contact.Y, hit.contact.Z, hit.edgeDot,
			math.deg(math.acos(math.abs(hit.frame.UpVector.Y)))))
	end
	local minY, minT = math.huge, 0
	for _, s in ipairs(c.samples) do
		if s.tip.Y < minY then minY, minT = s.tip.Y, s.t end
	end
	table.insert(out, string.format("lowest tip %.2f studs above ground at %.3f s", minY - c.info.ground, minT))
	if verbose then
		for _, s in ipairs(c.samples) do
			if (s.t > 0.2 and s.t < 0.55) or (s.t > 0.85 and s.t < 1.2) then
				table.insert(out, string.format("%.3f  v=%5.0f  tip (%.2f, %.2f, %.2f)", s.t, s.speed, s.tip.X, s.tip.Y, s.tip.Z))
			end
		end
	end
	return table.concat(out, "\n")
end

----------------------------------------------------------------------------------------------------
-- effect templates (round 5).  Three templates per cut, so the effect can react to the game:
--   Cut<i>Swing    every cut, hit or miss: the cleave's real area (crescents, arc beams, the cut line, streaks along it)
--   Cut<i>Hold     once per cut that hit anything: the held hot line and the Rend (the line opens and snaps shut)
--   Cut<i>Contact  once per target hit, at that target: flash, burst, fan of streaks, sparks, splatter, glow (no light)
-- Root frame of all three: origin = the contact point on the blade tip's circle, +X = cut direction, +Y = cut-plane
-- normal, -Z = outward from the swing centre.
----------------------------------------------------------------------------------------------------
local T = Demo.TEX

-- reach of each cleave to either side of the contact point (the stated use: 12 and 17 studs); every line layer ends here
Demo.REACH = { 12, 17 }

local function seqPop(peak: number, at: number?)
	return { { 0, 0 }, { at or 0.3, peak }, { 1, 0 } }
end

--[[ Phase B part 2, rev 9: the reach budget (gameplay honesty: no line of the effect ends past the reach).
	A thrown streak's far tip = where it is born + how far it travels + its half-length.
	  travel at speed v with Drag d over life t = v / (d ln 2) * (1 - 2 ^ (-d t))
	  half-length of a VelocityParallel sprite along its velocity = Size * (1 + |Squash|)
	    (measured, d1wg_squash_cal.jpg: Squash s > 0 scales the image's height by (1 + s) and its width by
	    1 / (1 + s); s < 0 the other way round; Size is the half-width at Squash 0)
	Rev 3 to 6 counted the travel only.  Measured on rev 6, finisher (reach 17): speed lines half-length 35 studs at
	the end of their life plus up to 12 of travel; hold lines 25 + 10; fan streaks 13.8 + 13 to 19; thin streaks and
	wave tips at 1.3 to 1.5 reaches; sparks thrown 27 studs.  (CHARA's speed lines SHRINK from 9 to 3.5 while their
	Squash grows; rev 6 grew both.)  vReach returns the speed at which the farthest tip ends `room` studs from the
	emitter.  The look of rev 6 (colours, brightness, counts, layers) is unchanged by this. ]]
local function vReach(room: number, half: number, drag: number, life: number): number
	local travel = math.max(0.5, room - half)
	if drag <= 0 then return travel / life end
	return travel * drag * math.log(2) / (1 - 2 ^ (-drag * life))
end

local function dims(hit, big: boolean)
	-- radius of the tip circle, size factor, reach, and the turn of the swing group about the cut line: the finisher's
	-- swing plane is edge-on to the close and the player view (r4 pose stills), so its arcs are turned 40 deg to them
	return hit.radius, big and 1.25 or 1, big and Demo.REACH[2] or Demo.REACH[1], CFrame.Angles(math.rad(big and -40 or 0), 0, 0)
end

-- camera-facing beam between two points of the root (root space)
local function lineBeam(c, name: string, p0: Vector3, p1: Vector3, s)
	local a0 = Kit.attachment(c, name .. "A", CFrame.new(p0))
	local a1 = Kit.attachment(c, name .. "B", CFrame.new(p1))
	s.Name = name
	s.FaceCamera = true
	return Kit.beam(c, a0, a1, s)
end

-- a band along the cut line: two beams that meet at the origin (widest there) and taper to a point len studs to each
-- side.  Both run in +X, so a scrolling texture flows along the cut on both halves.  s.Alpha = transparency of the body.
local function band(c, name: string, len: number, s)
	local tip = s.Tip or 0.1
	local al = s.Alpha or 0
	local fade = { { 0, 1 }, { 0.12, al + (1 - al) * 0.4 }, { 0.3, al }, { 1, al } }
	local q = table.clone(s)
	q.Tip, q.Alpha = nil, nil
	q.Width0, q.Width1, q.Width = s.Width * tip, s.Width, nil
	q.Transparency = fade
	lineBeam(c, name .. "B", Vector3.new(-len, 0, 0), Vector3.zero, q) -- behind: tip -> origin
	local f = table.clone(q)
	f.Width0, f.Width1 = s.Width, s.Width * tip
	local rev = {}
	for i = #fade, 1, -1 do table.insert(rev, { 1 - fade[i][1], fade[i][2] }) end
	f.Transparency = rev
	lineBeam(c, name .. "F", Vector3.zero, Vector3.new(len, 0, 0), f) -- forward: origin -> tip
end

--[[ SWING: plays on every cut.
	crescents  four catalogue crescents as flat particles in the cut plane (VelocityPerpendicular along the plane normal),
	           centred on the swing centre so their arcs lie on the blade tip's circle, each sweeping forward through the
	           contact with RotSpeed: a violet brush body that clips to white (CARNAGE numbers: LE -1, Brightness 5), a
	           crisp white-hot edge, a thin sparkling outer arc, and a soft dark partner just inside.
	arc beams  the same arc as three camera-facing beams (glow, scrolling streaks, hot core), so an edge-on view still
	           shows a curve of light.
	cut line   the cleave's area, REACH studs to each side: soft glow, fast scrolling streaks, a ragged band, a white-hot
	           core and a thin dark partner behind them (it keeps the line readable on a bright sky).
	streaks    thin fast streak particles born along the whole line, flying along the cut both ways. ]]
local function buildSwing(name: string, hit, big: boolean)
	local R, k, L, tilt = dims(hit, big)
	local root = Kit.root(name)
	local c = root.PrimaryPart
	local heroK = big and 1.45 or 1.18 -- arc radius / tip radius (r4: at 1.45 the finisher's arc clears the target)

	local pivot = Kit.attachment(c, "Pivot", tilt * CFrame.new(0, 0, R))
	-- the particles are thrown along the plane normal that points UP in the world (the caster stands upright, so
	-- which of the two that is is known when the template is built): aimCrescents() relies on it
	local up = (hit.frame * tilt).YVector.Y >= 0
	pivot:SetAttribute("Flip", not up)
	local sweep = big and 52 or 46 -- degrees each crescent turns during its life (r4: the mesh turned 46 / 53)
	-- centre = where the texture's arc middle lies at Rotation 0, rFrac = its outer radius / Size (see Demo.TEX).
	-- A VelocityPerpendicular particle takes its in-plane orientation from the WORLD (image X = world Y x velocity,
	-- measured 2026-12-05, d1u orientation still 4), not from its attachment, so Rotation and RotSpeed cannot be baked
	-- into the template: aimCrescents() sets them from the cut's world frame on every spawn, one frame before the
	-- crescents are emitted (Delay 1/120).  The numbers it needs travel as attributes.
	local function cres(nm: string, tex: number, centre: number, rFrac: number, s)
		local size = R * heroK * (s.K or 1) / rFrac
		local sw = sweep * (s.Sweep or 1)
		s.Name, s.Texture = nm, tex
		s.Count, s.Speed, s.Direction, s.Orientation = 1, 0.01, up and "Top" or "Bottom", "VelocityPerpendicular"
		s.Delay = 1 / 120
		s.Size = { { 0, size * 0.86 }, { 0.3, size }, { 1, size * 1.08 } }
		local life = s.Life
		s.K, s.Sweep = nil, nil
		local e = Kit.emitter(pivot, s)
		e:SetAttribute("ArcCentre", centre) -- degrees, at Rotation 0, counter-clockwise from image X seen from the normal
		e:SetAttribute("ArcLead", sw * 0.4) -- the arc starts this far behind the contact ...
		e:SetAttribute("ArcRate", sw / life) -- ... and sweeps forward through it at this rate (degrees / s)
		return e
	end
	-- Phase B, rev 6 (pair shot d1vc: darker pixels 15 % of ours, 52 % of CHARA-SLASH2; line-up d1vl: the crescent is a
	-- white sickle on the light backdrop): the dark partner is denser and nearly as large as the body, the edge crescent
	-- is lilac to violet instead of white at Brightness 8, the thin arc is dimmer.
	cres("CresDark", T.cresSoft, -30, 0.96, {
		Role = "primary-dark", Life = big and 0.19 or 0.17, K = 0.98,
		Transparency = { { 0, 0.15 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = C.ink, LE = 0, Brightness = 1, ZOffset = -0.6,
	})
	cres("CresBody", T.cresBrush, 135, 0.91, {
		Role = "primary", Life = big and 0.2 or 0.17,
		Transparency = { { 0, 0.15 }, { 0.12, 0 }, { 0.5, 0.1 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.35, C.violet }, { 1, C.deep } }, LE = -1, Brightness = 5, ZOffset = 0.2,
	})
	cres("CresThin", T.cresThin, 215, 0.9, {
		Role = "primary", Tier = 2, Life = big and 0.17 or 0.15, K = 1.12, Sweep = 1.3,
		Transparency = { { 0, 0.3 }, { 0.25, 0.1 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, C.lilac }, { 1, C.violet } }, LE = 0, Brightness = 6, ZOffset = 0.3,
	})
	cres("CresEdge", T.cresCrisp, 165, 0.83, {
		Role = "primary", Life = big and 0.14 or 0.12, K = 1.05, Sweep = 0.8,
		Transparency = { { 0, 0.05 }, { 0.6, 0.15 }, { 1, 1 } },
		Color = { { 0, C.lilac }, { 0.3, C.hot }, { 1, C.violet } }, LE = 0.6, Brightness = 3.5, ZOffset = 0.4,
	})

	-- the same arc as camera-facing beams
	local function arcAtt(phi: number, nm: string)
		local p = Vector3.new(R * math.sin(phi), 0, R - R * math.cos(phi))
		local tan = Vector3.new(math.cos(phi), 0, math.sin(phi))
		return Kit.attachment(c, nm, tilt * CFrame.fromMatrix(p, tan, Vector3.yAxis))
	end
	local A0, A1 = -math.rad(big and 45 or 65), math.rad(big and 60 or 35)
	local a0, a1 = arcAtt(A0, "ArcStart"), arcAtt(A1, "ArcEnd")
	local kArc = R * 4 / 3 * math.tan(math.abs(A1 - A0) / 4)
	Kit.beam(c, a0, a1, {
		Name = "ArcGlow", Role = "primary", Texture = T.stripSoft, TextureMode = "Stretch",
		Width0 = R * 0.1, Width1 = R * 0.5 * k, Curve0 = kArc, Curve1 = kArc, Segments = 20, FaceCamera = true,
		Color = { { 0, C.deep }, { 0.6, C.violet }, { 1, C.violet } }, LE = 1, Brightness = 1, ZOffset = 0,
		Transparency = { { 0, 1 }, { 0.4, 0.72 }, { 1, 0.6 } }, Duration = 0.13 * k, WidthIn = 0.015, WidthOut = 0.07,
	})
	Kit.beam(c, a0, a1, {
		Name = "ArcStreak", Role = "primary", Texture = T.stripStreak, TextureMode = "Wrap", TextureLength = R * 1.5, TextureSpeed = 5,
		Width0 = 0.1, Width1 = R * 0.42 * k, Curve0 = kArc, Curve1 = kArc, Segments = 20, FaceCamera = true,
		Color = { { 0, C.violet }, { 0.7, C.violet }, { 1, C.hot } }, LE = -0.5, Brightness = 5, ZOffset = 0.2,
		Transparency = { { 0, 1 }, { 0.35, 0.3 }, { 1, 0.05 } }, Duration = 0.12 * k, WidthIn = 0.015, WidthOut = 0.06,
	})
	Kit.beam(c, a0, a1, {
		Name = "ArcHot", Role = "primary", Texture = T.stripHot, TextureMode = "Stretch",
		Width0 = 0.04, Width1 = R * 0.08 * k, Curve0 = kArc, Curve1 = kArc, Segments = 20, FaceCamera = true,
		Color = { { 0, C.violet }, { 0.5, C.hot }, { 1, C.lilac } }, LE = 1, Brightness = 5, ZOffset = 0.4,
		Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 0 } }, Duration = 0.1 * k, WidthIn = 0.012, WidthOut = 0.05,
	})

	-- the cut line: REACH studs to each side, on the hit frame
	band(c, "LineDark", L, {
		Role = "extent-dark", Texture = T.stripSoft, TextureMode = "Stretch", Width = 1.3 * k, Segments = 2,
		Color = C.ink, LE = 0, Brightness = 1, Alpha = 0.2, Duration = 0.14 * k, WidthIn = 0.02, WidthOut = 0.08, ZOffset = -0.4,
	})
	band(c, "LineGlow", L, {
		Role = "extent", Texture = T.stripSoft, TextureMode = "Stretch", Width = 1.6 * k, Segments = 2,
		Color = C.violet, LE = 1, Brightness = 1, Alpha = 0.75, Duration = 0.14 * k, WidthIn = 0.02, WidthOut = 0.09, ZOffset = 0,
	})
	band(c, "LineStreak", L, {
		Role = "extent", Texture = T.stripStreak, TextureMode = "Wrap", TextureLength = 7, TextureSpeed = 7, Width = 1.5 * k, Segments = 2,
		Color = C.violet, LE = -0.5, Brightness = 4, Alpha = 0.1, Duration = 0.15 * k, WidthIn = 0.02, WidthOut = 0.1, ZOffset = 0.2,
	})
	band(c, "LineRag", L * 0.9, {
		Role = "extent", Tier = 2, Texture = T.stripRag, TextureMode = "Wrap", TextureLength = 9, TextureSpeed = 4, Width = 1.0 * k, Segments = 2,
		Color = C.violet, LE = -0.5, Brightness = 3, Alpha = 0.2, Duration = 0.12 * k, WidthIn = 0.02, WidthOut = 0.08, ZOffset = 0.3,
	})
	band(c, "LineHot", L, {
		Role = "extent", Texture = T.stripHot, TextureMode = "Stretch", Width = 0.22 * k, Tip = 0.15, Segments = 2,
		Color = C.lilac, LE = 1, Brightness = 6, Alpha = 0, Duration = 0.17 * k, WidthIn = 0.015, WidthOut = 0.1, ZOffset = 0.5,
	})

	-- thin fast streaks along the cut.  They must END inside the cleave.  The forward ones are born between 0.75 L and
	-- 0.15 L behind the contact, so a tip has 1.12 L of room.  rev 9 (reach budget above): rev 3 counted the travel
	-- (1.13 L) but not the streak's own half-length (up to 8 studs), so tips ended at about 1.45 L.  The streaks are
	-- 85 % as long and their speed comes from vReach.  The backward ones are mirrored.
	local fwdCar = Kit.carrier(root, "FwdCarrier", CFrame.new(-0.45 * L, 0, 0), Vector3.new(0.6 * L, 0.3, 1.4))
	local backCar = Kit.carrier(root, "BackCarrier", CFrame.new(0.45 * L, 0, 0), Vector3.new(0.6 * L, 0.3, 1.4))
	local vK = L / 12
	local vThin = vReach(1.12 * L, 3.1 * k * 1.8, 6, 0.2) -- half-length = largest Size x (1 + |Squash|)
	local thin = {
		Role = "breakup", Texture = T.streakThin, Orientation = "VelocityParallel", Spread = { 5, 5 }, Drag = 6,
		Life = { 0.1, 0.2 }, Size = { { 0, 2.2 * k, 0.9 * k }, { 1, 1.5 * k, 0.6 * k } }, Squash = { { 0, -0.8 }, { 1, -1.5 } },
		Transparency = { { 0, 0 }, { 0.7, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } },
		LE = -0.5, Brightness = 6, ZOffset = 0.6,
	}
	local sF = table.clone(thin)
	sF.Name, sF.Count, sF.Direction, sF.Speed = "StreaksF", big and 14 or 12, "Right", { 0.45 * vThin, vThin }
	Kit.emitter(fwdCar, sF)
	local sB = table.clone(thin)
	sB.Name, sB.Count, sB.Direction, sB.Speed = "StreaksB", big and 6 or 5, "Left", { 0.4 * vThin, 0.85 * vThin }
	Kit.emitter(backCar, sB)
	Kit.emitter(fwdCar, {
		Name = "Dashes", Role = "breakup", Tier = 2, Texture = T.streakDash, Flipbook = "4x4", FlipMode = "Random",
		Count = big and 9 or 7, Direction = "Right", Speed = { 25 * vK, 70 * vK }, Drag = 5, Spread = { 8, 8 }, Life = { 0.12, 0.25 },
		Size = { { 0, 1.5 * k, 0.5 }, { 1, 0.6 } }, Orientation = "VelocityParallel", Squash = { { 0, -0.3 }, { 1, -0.8 } },
		Color = { { 0, C.lilac }, { 1, C.violet } }, LE = 0, Brightness = 10, ZOffset = 0.7,
	})
	return root
end

--[[ HOLD: once per cut that hit something.  The thin white-hot line stays on the cleave's area (it ends at REACH, where
	the damage ends) while the Rend, this effect's own motif, plays in its middle: two hot lips bow apart round a thin
	dark sliver, then snap shut with a flash and a few sparks.  Glints twinkle along the line. ]]
local function buildHold(name: string, hit, big: boolean)
	local _, k, L = dims(hit, big)
	local root = Kit.root(name)
	local c = root.PrimaryPart
	local holdDur = big and 0.34 or 0.3
	local lineFade = { { 0, 1 }, { 0.1, 0.35 }, { 0.3, 0.05 }, { 0.5, 0 }, { 0.7, 0.05 }, { 0.9, 0.35 }, { 1, 1 } }
	local glowFade = { { 0, 1 }, { 0.15, 0.75 }, { 0.5, 0.5 }, { 0.85, 0.75 }, { 1, 1 } }
	lineBeam(c, "HoldGlow", Vector3.new(-L, 0, 0), Vector3.new(L, 0, 0), {
		Role = "hold", Texture = T.stripSoft, TextureMode = "Stretch", Width = 1.1 * k, Segments = 2,
		Color = C.violet, LE = 1, Brightness = 1.1, Transparency = glowFade,
		Delay = 0.03, Duration = holdDur, WidthIn = 0.01, WidthOut = 0.06, ZOffset = 0.3,
	})
	-- rev 6: the held line was a thick white-violet beam where CHARA's is a thin line (d1vc +0.2 .. +0.39): thinner, its
	-- hottest point lilac instead of white
	lineBeam(c, "HoldCore", Vector3.new(-L, 0, 0), Vector3.new(L, 0, 0), {
		Role = "hold", Texture = T.stripHot, TextureMode = "Stretch", Width = 0.2 * k, Segments = 2,
		Color = { { 0, C.violet }, { 0.25, C.hot }, { 0.5, C.lilac }, { 0.75, C.hot }, { 1, C.violet } },
		LE = 1, Brightness = 6, Transparency = lineFade,
		Delay = 0.03, Duration = holdDur, WidthIn = 0.01, WidthOut = 0.05, ZOffset = 0.45,
	})
	local holdCar = Kit.carrier(root, "HoldCarrier", CFrame.identity, Vector3.new(L * 1.7, 0.1, 0.1))
	-- rev 9: what leaves the line (sparks, flecks, residue) is born on its middle 1.1 L, so that it stays inside the reach
	local resCar = Kit.carrier(root, "ResidueCarrier", CFrame.identity, Vector3.new(L * 1.1, 0.3, 0.3))
	local twinkle = { { 0, 0 }, { 0.12, 0.85 * k }, { 0.28, 0.2 * k }, { 0.45, 0.7 * k }, { 0.62, 0.15 * k }, { 0.8, 0.55 * k }, { 1, 0 } }
	Kit.emitter(holdCar, {
		Name = "HoldGlints", Role = "hold", Texture = T.star4, Count = big and 3 or 2, Delay = 0.04,
		Life = { 0.18, 0.3 }, Size = twinkle, Rotation = { 0, 90 }, RotSpeed = { -120, 120 },
		Color = { { 0, C.white }, { 0.5, C.lilac }, { 1, C.violet } }, LE = 1, Brightness = 8, ZOffset = 1.2,
	})
	-- the body of the cut between +0.06 and +0.3 s (lead's note on d1uc_v1_study_11_slow_cue1: "after the flash the cut
	-- is one straight thin line with small glints"): two scrolling bands that narrow slowly (the falloff round the hot
	-- core), a second wave of streaks at two scales along the line, and sparks and flecks that leave the line and fall.
	band(c, "HoldRag", L * 0.95, {
		Role = "hold", Texture = T.stripRag, TextureMode = "Wrap", TextureLength = 8, TextureSpeed = 6, Width = 1.2 * k, Segments = 2,
		Color = C.violet, LE = -0.5, Brightness = 4, Alpha = 0.2,
		Delay = 0.05, Duration = 0.2 * k, WidthIn = 0.03, WidthOut = 0.14, ZOffset = 0.25,
	})
	band(c, "HoldStreak", L, {
		Role = "hold", Texture = T.stripStreak, TextureMode = "Wrap", TextureLength = 6, TextureSpeed = 9, Width = 0.95 * k, Segments = 2,
		Color = C.violet, LE = -0.5, Brightness = 5, Alpha = 0.1,
		Delay = 0.05, Duration = 0.22 * k, WidthIn = 0.03, WidthOut = 0.16, ZOffset = 0.35,
	})
	local waveCar = Kit.carrier(root, "WaveCarrier", CFrame.new(-0.4 * L, 0, 0), Vector3.new(0.7 * L, 0.4, 1.6))
	local waveBack = Kit.carrier(root, "WaveBackCarrier", CFrame.new(0.4 * L, 0, 0), Vector3.new(0.7 * L, 0.4, 1.6))
	-- rev 9 (reach budget): the wave is born between 0.75 L and 0.05 L behind the contact: 1.02 L of room for a tip.
	-- Sizes as in rev 6; the speeds come from vReach (rev 6's tips ended at about 1.3 L).
	local vWave = vReach(1.02 * L, 2.8 * k * 1.8, 5, 0.2)
	local vDash = vReach(1.02 * L, (1.6 * k + 0.5) * 3.2, 5, 0.22)
	local wave = {
		Role = "hold", Texture = T.streakThin, Orientation = "VelocityParallel", Spread = { 6, 6 }, Drag = 5,
		Life = { 0.1, 0.2 }, Size = { { 0, 1.9 * k, 0.9 * k }, { 1, 1.2 * k, 0.5 * k } }, Squash = { { 0, -0.8 }, { 1, -1.6 } },
		Transparency = { { 0, 0 }, { 0.7, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } },
		LE = -0.5, Brightness = 6, ZOffset = 0.6, Delay = 0.07, Duration = 0.15,
	}
	-- rev 6 (pair flag STILL at 30 studs, d1vc: ours changes 2.94 per frame, CHARA-SLASH2 5.46): the hold was a beam that
	-- stood still.  More and thinner streaks run along it for longer, the two bands scroll about twice as fast, and ink
	-- dashes fly between the light ones (CHARA's dark copies of its streaks: 52 % of its changed pixels are darker).
	local wF = table.clone(wave)
	wF.Name, wF.Rate, wF.Direction, wF.Speed = "WaveF", big and 120 or 100, "Right", { 0.4 * vWave, vWave }
	Kit.emitter(waveCar, wF)
	local wB = table.clone(wave)
	wB.Name, wB.Rate, wB.Direction, wB.Speed, wB.Tier = "WaveB", 60, "Left", { 0.35 * vWave, 0.85 * vWave }, 2
	Kit.emitter(waveBack, wB)
	local dash = {
		Role = "hold-dark", Texture = T.impactStreak, Flipbook = "4x4", Orientation = "VelocityParallel", Rotation = 90,
		Delay = 0.04, Duration = 0.17, Spread = { 7, 7 }, Drag = 5, Life = { 0.12, 0.22 },
		Size = { { 0, 1.0 * k, 0.3 }, { 1, 1.6 * k, 0.5 } }, Squash = { { 0, 1.2 }, { 1, 2.2 } },
		Transparency = { { 0, 0 }, { 0.6, 0 }, { 1, 1 } }, Color = C.ink, LE = 0, Brightness = 1, ZOffset = 0.75,
	}
	local dF = table.clone(dash)
	dF.Name, dF.Rate, dF.Direction, dF.Speed = "HoldDashF", big and 55 or 45, "Right", { 0.4 * vDash, vDash }
	Kit.emitter(waveCar, dF)
	local dB = table.clone(dash)
	dB.Name, dB.Rate, dB.Direction, dB.Speed, dB.Tier = "HoldDashB", 25, "Left", { 0.35 * vDash, 0.85 * vDash }, 2
	Kit.emitter(waveBack, dB)
	-- rev 9 (reach budget): these long lines were the worst overshoot of the hold (Size 5.6 -> 8.1 while Squash rose
	-- to 2.11: a half-length of 25 studs, born up to 0.75 L off-centre and thrown at 15 to 45 studs / s).  They are
	-- born at the contact, barely move, and SHRINK while they stretch (CHARA's SpeedLine: 9 -> 3.5), so the
	-- half-length peaks at 0.8 L.  Same colours and count.
	local linesMid = Kit.attachment(c, "LinesMid", CFrame.identity)
	Kit.emitter(linesMid, {
		Name = "WaveLines", Role = "hold", Texture = T.speedline, Flipbook = "4x4", Orientation = "VelocityParallel", Rotation = 90,
		Count = big and 6 or 5, Delay = 0.08, Direction = "Right", Speed = { 2, 8 }, Spread = { 9, 9 }, Life = { 0.14, 0.2 },
		Size = { { 0, 0.42 * L, 0.05 * L }, { 1, 0.34 * L, 0.04 * L } }, Squash = { { 0, 0.475 }, { 1, 1.0 } }, -- rev 12, as the contact's lines
		Transparency = { { 0, 0 }, { 0.65, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.violet } }, LE = -0.5, Brightness = 6, ZOffset = 0.8,
	})
	local lifeK = big and 1 or 0.8
	Kit.emitter(resCar, {
		Name = "LineSparks", Role = "small", Texture = T.spec, Count = big and 16 or 12, Delay = 0.06,
		Life = { 0.3 * lifeK, 0.55 * lifeK }, Speed = { 8, 28 }, Spread = { 180, 180 }, Drag = 4, Accel = Vector3.new(0, -20, 0),
		Size = { { 0, 0 }, { 0.1, 0.5 * k, 0.15 }, { 0.3, 0.15 }, { 0.5, 0.42 * k, 0.1 }, { 0.7, 0.1 }, { 0.85, 0.3 * k }, { 1, 0 } },
		Color = { { 0, C.white }, { 0.3, C.lilac }, { 1, C.violet } }, LE = 0.5, Brightness = 15, ZOffset = 1,
	})
	Kit.emitter(resCar, {
		Name = "LineFlecks", Role = "small", Tier = 2, Texture = T.flecks, Flipbook = "4x4", FlipMode = "Random",
		Count = big and 8 or 6, Delay = 0.08, Life = { 0.3 * lifeK, 0.5 * lifeK }, Speed = { 8, 20 }, Spread = { 180, 180 }, Drag = 3,
		Accel = Vector3.new(0, -26, 0), Size = { { 0, 0.65 * k, 0.2 }, { 0.7, 0.45 * k, 0.15 }, { 1, 0 } },
		Rotation = { 0, 360 }, RotSpeed = { -250, 250 },
		Color = { { 0, C.lilac }, { 0.25, C.hot }, { 1, C.violet } }, LE = 0.5, Brightness = 6, ZOffset = 0.9,
	})

	--[[ rev 9, the follow-through.  Fault it fixes (the lead on d1vn, and d1wa_r6_pair_close18_cut2_slow +0.3 .. +0.6):
		after the hit ours was a line and a few sparks, an empty half second.  What a rend leaves is its own: the line
		closes into a SCAR, a seam of lit violet smoke with a thin ink partner that narrows shut; thin CURLS of violet
		vapour lift off the seam; SHARDS of the tear drop out of it and fall; EMBERS drift up and blink.  Catalogue
		textures of LQ-SAFE, LOVE-SKILL / VOIDSTORM and LQ-RAINBFLAME (none of them CHARA's), in the colours and the
		brightness of the layers round them.  Cut 1's residue is over before cut 2's cue (0.667 s later). ]]
	local resLife = big and 1 or 0.72
	band(c, "Scar", L * 0.85, {
		Role = "follow-dark", Texture = T.scarSmoke, TextureMode = "Wrap", TextureLength = 7, TextureSpeed = 0.8, Width = 0.9 * k, Tip = 0.3, Segments = 2,
		Color = C.ink, LE = 0, Brightness = 1, Alpha = 0.3,
		Delay = 0.16, Duration = 0.45 * resLife, WidthIn = 0.08, WidthOut = 0.3 * resLife, ZOffset = 0.1,
	})
	band(c, "ScarLit", L * 0.8, {
		Role = "follow", Texture = T.scarSmoke, TextureMode = "Wrap", TextureLength = 5, TextureSpeed = 1.4, Width = 1.7 * k, Tip = 0.3, Segments = 2,
		Color = C.violet, LE = -0.5, Brightness = 5, Alpha = 0.15,
		Delay = 0.16, Duration = 0.5 * resLife, WidthIn = 0.06, WidthOut = 0.34 * resLife, ZOffset = 0.2,
	})
	Kit.emitter(resCar, {
		Name = "Curls", Role = "follow", Texture = T.curl, Flipbook = "4x4", Delay = 0.12, Duration = 0.18, Rate = big and 100 or 80,
		Life = { 0.4 * resLife, 0.7 * resLife }, Speed = { 1.5, 6 }, Spread = { 180, 180 }, Drag = 2, Accel = Vector3.new(0, 4, 0),
		Size = { { 0, 2.0 * k, 0.5 }, { 1, 3.4 * k, 0.8 } }, Rotation = { -40, 40 }, RotSpeed = { -50, 50 },
		Transparency = { { 0, 1 }, { 0.12, 0 }, { 0.6, 0.2 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } }, LE = 0, Brightness = 3, ZOffset = 0.5,
	})
	local shard = {
		Role = "follow", Texture = T.shard, Flipbook = "4x4", Delay = 0.1, Life = { 0.4 * resLife, 0.7 * resLife },
		Speed = { 4, 13 }, Spread = { 180, 180 }, Drag = 1.5, Accel = Vector3.new(0, -30, 0),
		Size = { { 0, 1.6 * k, 0.5 }, { 1, 1.2 * k, 0.3 } }, Rotation = { 0, 360 }, RotSpeed = { -320, 320 },
		Transparency = { { 0, 0 }, { 0.75, 0 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.4, C.violet }, { 1, C.violet } }, LE = 0, Brightness = 3, ZOffset = 0.9,
	}
	local sh1 = table.clone(shard)
	sh1.Name, sh1.Count = "Shards", big and 12 or 9
	Kit.emitter(resCar, sh1)
	local sh2 = table.clone(shard)
	sh2.Name, sh2.Count, sh2.Tier, sh2.Color, sh2.LE, sh2.Brightness, sh2.ZOffset = "ShardsDark", big and 4 or 3, 2, C.ink, 0, 1, 0.95
	Kit.emitter(resCar, sh2)
	Kit.emitter(resCar, {
		-- rev 10: rev 9's embers were lilac at Brightness 8 / LE 0.5 and its shards lilac at 4 / 0.3: white dots that
		-- took the white-hot share at 18 studs from rev 6's 0.2 % to 0.6 % (d1wj).  Added matter adds no white.
		Name = "Embers", Role = "small", Texture = T.spec, Delay = 0.12, Count = big and 12 or 9,
		Life = { 0.5 * resLife, 0.9 * resLife }, Speed = { 1, 6 }, Spread = { 180, 180 }, Drag = 1, Accel = Vector3.new(0, 5, 0),
		Size = { { 0, 0 }, { 0.1, 0.5 * k, 0.1 }, { 0.3, 0.12 }, { 0.5, 0.42 * k, 0.08 }, { 0.7, 0.1 }, { 0.85, 0.3 * k }, { 1, 0 } },
		Color = { { 0, C.hot }, { 0.5, C.violet }, { 1, C.violet } }, LE = 0.3, Brightness = 3, ZOffset = 1,
	})

	-- the Rend.  rev 6 (d1vc player 30, +0.45: the snap was a second white pop, the tear itself too small to see): the
	-- tear is about half as long again and 1.6 times as wide, fully dark inside, its lips lilac instead of white, and
	-- the snap is a thin needle along the line instead of a round starburst.
	local riftLen = big and 13 or 10
	local riftW = big and 2.4 or 1.8
	local riftOpen = big and 0.14 or 0.12
	local riftDur = big and 0.22 or 0.2
	band(c, "RiftDark", riftLen / 2, {
		Role = "motif-dark", Texture = T.stripSoft, TextureMode = "Stretch", Width = riftW, Tip = 0.05, Segments = 2,
		Color = C.ink, LE = 0, Brightness = 1, Alpha = 0,
		Delay = riftOpen, Duration = riftDur, WidthIn = 0.07, WidthOut = 0.04, ZOffset = 0.5,
	})
	local bowK = (riftW * 0.5 + 0.1) / 0.75 -- a cubic with both handles h out bows 0.75 h
	for _, sgn in ipairs({ 1, -1 }) do
		local tag = sgn > 0 and "Up" or "Down"
		local bow = Vector3.new(0, sgn, 0)
		local la = Kit.attachment(c, "Lip" .. tag .. "A", CFrame.fromMatrix(Vector3.new(-riftLen / 2, 0, 0), bow, Vector3.zAxis))
		local lb = Kit.attachment(c, "Lip" .. tag .. "B", CFrame.fromMatrix(Vector3.new(riftLen / 2, 0, 0), bow, Vector3.zAxis))
		Kit.beam(c, la, lb, {
			Name = "RiftLip" .. tag, Role = "motif", Texture = T.stripHot, TextureMode = "Stretch", Width = 0.26 * k,
			Curve0 = bowK, Curve1 = -bowK, Segments = 16, FaceCamera = true,
			Color = { { 0, C.violet }, { 0.3, C.hot }, { 0.5, C.lilac }, { 0.7, C.hot }, { 1, C.violet } },
			Transparency = { { 0, 1 }, { 0.15, 0.1 }, { 0.5, 0 }, { 0.85, 0.1 }, { 1, 1 } }, LE = 1, Brightness = 6,
			Delay = riftOpen + 0.015, Duration = riftDur - 0.015, WidthIn = 0.05, WidthOut = 0.03, ZOffset = 0.7,
		})
	end
	local snap = riftOpen + riftDur
	local mid = Kit.attachment(c, "Mid", CFrame.identity)
	Kit.emitter(mid, {
		Name = "SnapPop", Role = "motif", Texture = T.streakThin, Delay = snap - 0.02, Count = 1, Life = 0.07,
		Direction = "Right", Speed = 1, Orientation = "VelocityParallel", Squash = -1.6,
		Size = seqPop(riftLen * 0.3, 0.3), Color = { { 0, C.lilac }, { 1, C.violet } }, LE = 1, Brightness = 6, ZOffset = 1.4,
	})
	local riftCar = Kit.carrier(root, "RiftCarrier", CFrame.identity, Vector3.new(riftLen * 0.8, 0.2, 0.2))
	Kit.emitter(riftCar, {
		Name = "SnapSparks", Role = "motif", Texture = T.flecks, Flipbook = "4x4", FlipMode = "Random",
		Delay = snap - 0.02, Count = big and 10 or 8, Life = big and { 0.25, 0.45 } or { 0.2, 0.32 },
		Speed = { 8, 22 }, Spread = { 180, 180 }, Drag = 3, Accel = Vector3.new(0, -18, 0),
		Size = { { 0, 0.6 * k, 0.2 }, { 0.7, 0.4 * k, 0.15 }, { 1, 0 } }, Rotation = { 0, 360 }, RotSpeed = { -300, 300 },
		Color = { { 0, C.lilac }, { 0.3, C.hot }, { 1, C.violet } }, LE = 0.5, Brightness = 6, ZOffset = 0.9,
	})
	return root
end

--[[ CONTACT: once per target hit, at that target (position-free: nothing in it depends on where along the line it
	plays).  Hot flash and starburst along the cut, a radial streak burst, a jagged burst, the fan of thick streaks and
	the long speed lines (CHARA's recipes, re-tinted), sparks and splatter thrown along the cut and up, twinkles, a wide
	soft glow (the short violet PointLight of the early revisions went in rev 9, see the end of this function).  The
	finisher adds a ring in the cut plane. ]]
local function buildContact(name: string, hit, big: boolean, lite: boolean?)
	local R, k, L, tilt = dims(hit, big)
	local vK = L / 12 -- thrown pieces stop about one reach from the contact (marker pass, revision 3)
	local root = Kit.root(name)
	local c = root.PrimaryPart
	local hitA = Kit.attachment(c, "Hit", CFrame.identity)
	local lifeK = big and 1 or 0.75 -- cut 1's follow-through is over before cut 2's cue (0.667 s later)
	-- lite = the burst at the second and later target of one cut (Cut<i>ContactLite): about half the pieces, no glow, no
	-- radial or jagged burst, no ring, no light.  Two full contacts 7 studs apart added up to a white-pink patch
	-- (Phase A, d1um_final_two_targets_hit_cut2).
	local function n(count: number): number
		return lite and math.max(1, math.round(count * 0.5)) or count
	end

	-- Phase B, rev 6.  Pair shots d1vc / d1vd and line-up d1vl: the contact was a magenta mass round a solid white disc
	-- on a floor tinted violet (and bleached white on the light backdrop) where CHARA's is a fan of needles you can
	-- count with dark dashes between them, no white area, the floor untouched (white-hot 0.2 to 1.1 % against 0.0 %,
	-- darker pixels 15 % against 52 %, contrast 1.99 against 3.33).  So: the glow is 60 % of its size and fainter, the
	-- round flare is a thin hot needle along the cut, the fan is half as wide per streak and half as many again, ink
	-- copies fly in front of it, the light is 64 % of the range and 40 % of the peak.
	if not lite then
		Kit.emitter(hitA, {
			Name = "Glow", Role = "contact-soft", Texture = T.glow, Count = 1, Life = 0.26,
			Size = { { 0, 3 * k }, { 0.2, 5 * k }, { 1, 6 * k } }, Transparency = { { 0, 0.78 }, { 0.3, 0.86 }, { 1, 1 } },
			Color = C.violet, LE = 1, Brightness = 1, ZOffset = -0.5,
		})
	end
	Kit.emitter(hitA, {
		Name = "Flash", Role = "contact", Texture = T.streakThin, Count = 1, Life = 0.07,
		Direction = "Right", Speed = 1, Orientation = "VelocityParallel", Squash = { { 0, -1 }, { 1, -1.8 } },
		Size = { { 0, R * 0.55 * k }, { 0.3, R * 0.75 * k }, { 1, R * 0.8 * k } }, Transparency = { { 0, 0 }, { 0.5, 0 }, { 1, 1 } },
		Color = { { 0, C.lilac }, { 1, C.violet } }, LE = 1, Brightness = 6, ZOffset = 2,
	})
	-- first build (d1uc_v1_player_20_cut1 +0.112..0.181): flash 1.5 R at Brightness 20 + starburst 10 + radial + jag
	-- stacked into a white blob that hid both bodies for three frames.  All four smaller and the last two dimmer, so
	-- the violet of the burst shows round a small hot centre.
	Kit.emitter(hitA, {
		Name = "FlashStar", Role = "contact", Texture = T.starburst, Count = 1, Delay = 1 / 60, Life = 0.06,
		Direction = "Right", Speed = 1, Orientation = "VelocityParallel", Squash = -0.6,
		Size = { { 0, 4.5 * k }, { 0.3, 6.5 * k }, { 1, 7 * k } }, Color = C.violet, LE = -0.5, Brightness = 4.5, ZOffset = 1.8,
	})
	if not lite then
		Kit.emitter(hitA, {
			Name = "Radial", Role = "contact", Texture = T.radial, Count = 1, Life = 0.14,
			Direction = "Right", Speed = 1, Orientation = "VelocityParallel", Squash = -0.5,
			Size = { { 0, 4.5 * k }, { 0.25, 8 * k }, { 1, 10 * k } }, Transparency = { { 0, 0.1 }, { 0.5, 0.2 }, { 1, 1 } },
			Color = C.violet, LE = -0.5, Brightness = 4, ZOffset = 1.2,
		})
		Kit.emitter(hitA, {
			Name = "Jag", Role = "contact", Texture = T.jag, Count = 1, Life = 0.1,
			Direction = "Right", Speed = 1, Orientation = "VelocityParallel", Squash = -0.4,
			Size = { { 0, 3.5 * k }, { 0.3, 6 * k }, { 1, 7 * k } }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
			Color = C.violet, LE = -1, Brightness = 5, ZOffset = 1,
		})
	end

	-- the fan (CHARA-SLASH2 "Downward Impact": VelocityParallel, Rotation 90, speed 43-65, drag 3, life 0.2-0.55,
	-- size 2-5.8, Squash 0.75 -> 1.68, LE -1.75, Brightness 5-6; 11 emitters, two of them dark copies).
	-- rev 6: thinner and more of them (size 1.5-2.6 at Squash 1.3 -> 2.4: about the old length at half the width;
	-- 28 instead of 19 light streaks on the finisher), and the dark copies are ink, in front, and 9 instead of 2.
	-- rev 9 (reach budget; fault: a streak ended 13.8 studs long each way and flew 13 to 19 studs on top of that on a
	-- 17-stud reach): the streak's size is a fraction of the reach (largest half-length 0.6 L, the same Squash, so
	-- the same needle shape, about 70 % of the old length at the end of its life), and its speed is what carries the
	-- tip to `room` and no further.  A lite contact (second target, somewhere along the line) gets 0.55 L of room.
	-- Colours, brightness and counts are rev 6's.
	--[[ rev 13 (the lead's decision after the client approved rev 6's hit; DemoSlash.md section 14).  A melee slash has
		two kinds of lines.  RANGE TELLERS show where the cut can hit and show on a miss too (crescents, arc, cut line,
		held line, thin swing streaks, wave and hold dashes, the hold's long lines): they end at the reach, as in rev 12.
		HIT-CONFIRM FLAIR exists only when a hit landed and flies out from the contact point (this template's fan,
		speed lines, sparks and splatter): it promises nothing about range, so on the full contact it is back at
		rev 6's sizes, speeds, counts and spread (`flair`).  The lite contact (second and later targets) keeps
		rev 12's reach budget: its burst stays inside 0.55 L. ]]
	local flair = not lite
	local room = (lite and 0.55 or 0.95) * L
	local sK = lite and 0.6 or 1
	local fanLife = 0.42 * lifeK + 0.1
	local vFan = vReach(room, 0.6 * L * sK, 6, fanLife)
	local fan = {
		Role = "breakup", Texture = T.impactStreak, Flipbook = "4x4", Orientation = "VelocityParallel", Rotation = 90,
		Drag = 6, Spread = { 26, 26 }, Life = { 0.18, fanLife },
		Size = flair and { { 0, 1.5 * k, 0.5 }, { 1, 2.6 * k, 0.8 } }
			or { { 0, 0.11 * L * sK, 0.03 * L * sK }, { 1, 0.14 * L * sK, 0.035 * L * sK } },
		Squash = { { 0, 1.3 }, { 1, 2.4 } },
		Transparency = { { 0, 0 }, { 0.6, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.2, C.violet }, { 1, C.violet } },
		LE = -1.75, Brightness = 5, ZOffset = 1.5,
	}
	local f1 = table.clone(fan)
	f1.Name, f1.Count, f1.Direction, f1.Speed = "FanF", n(big and 18 or 15), "Right", flair and { 40 * vK, 80 * vK } or { 0.5 * vFan, vFan }
	Kit.emitter(hitA, f1)
	local f2 = table.clone(fan)
	f2.Name, f2.Count, f2.Direction, f2.Speed = "FanB", n(big and 10 or 8), "Left", flair and { 35 * vK, 65 * vK } or { 0.45 * vFan, 0.82 * vFan }
	Kit.emitter(hitA, f2)
	local f3 = table.clone(fan)
	f3.Name, f3.Count, f3.Direction, f3.Speed = "FanDark", n(big and 6 or 5), "Right", flair and { 35 * vK, 70 * vK } or { 0.45 * vFan, 0.88 * vFan }
	f3.Size = flair and { { 0, 1.2 * k, 0.4 }, { 1, 2.0 * k, 0.6 } }
		or { { 0, 0.088 * L * sK, 0.024 * L * sK }, { 1, 0.108 * L * sK, 0.027 * L * sK } }
	f3.Color, f3.LE, f3.Brightness, f3.ZOffset = C.ink, 0, 1, 1.7
	Kit.emitter(hitA, f3)
	local f4 = table.clone(f3)
	f4.Name, f4.Count, f4.Direction, f4.Speed, f4.Tier = "FanDarkB", n(3), "Left", flair and { 30 * vK, 60 * vK } or { 0.4 * vFan, 0.75 * vFan }, 2
	Kit.emitter(hitA, f4)
	-- long speed lines along the cut (CHARA-SLASH2 SpeedLine: Rotation 90, life 0.115-0.2, Size 9 -> 3.45 while
	-- Squash goes 0.475 -> 2.11, speed 0.01, LE -0.5, Brightness 6-10).  rev 9 (reach budget; fault: half-length 35
	-- studs at the end of life, thrown at 20 to 60): like CHARA's they stand at the contact and SHRINK while they
	-- stretch; the half-length peaks at 0.86 L.  Colours and brightness are rev 6's.
	local sl = {
		Role = "breakup", Texture = T.speedline, Flipbook = "4x4", Orientation = "VelocityParallel", Rotation = 90,
		-- rev 11: rev 6's lines were a sheaf about 25 deg wide (they flew apart); standing at the contact with a
		-- spread of 6 deg they collapsed into one line (d1wj_ba_test_place_cut2.jpg, +0.10 .. +0.14).  More of them
		-- over a wider spread keep the sheaf; a line turned about the contact still ends inside the reach.
		-- rev 12: with Squash rising to 2.11 an honest line had to shrink to a third of rev 6's thickness
		-- (d1wl_ba_place_cut2.jpg: the sheaf lost its mass at +0.10 .. +0.14).  Squash now ends at 1.0, so the line
		-- is as long as the reach allows from its first frame (half-length 0.80 -> 0.86 L) and stays thick.
		-- rev 13: on the full contact the lines are rev 6's again (thrown outward, growing while they stretch: the
		-- sheaf the client approved); the standing, reach-length lines of rev 12 stay on the lite contact.
		Spread = flair and { 8, 8 } or { 11, 11 }, Life = { 0.115, 0.2 },
		Size = flair and { { 0, 6 * k, 1.5 }, { 1, 9 * k, 2 } }
			or { { 0, 0.48 * L * sK, 0.06 * L * sK }, { 1, 0.38 * L * sK, 0.05 * L * sK } },
		Squash = flair and { { 0, 0.475 }, { 1, 2.11 } } or { { 0, 0.475 }, { 1, 1.0 } },
		Transparency = { { 0, 0 }, { 0.65, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } },
		LE = -0.5, Brightness = 6, ZOffset = 1.6,
	}
	local l1 = table.clone(sl)
	l1.Name, l1.Count, l1.Direction, l1.Speed = "SpeedLines", flair and (big and 4 or 3) or n(big and 7 or 5), "Right", flair and { 20, 60 } or { 2, 8 }
	Kit.emitter(hitA, l1)
	local l2 = table.clone(sl)
	l2.Name, l2.Count, l2.Direction, l2.Speed, l2.Tier = "SpeedLinesB", flair and 2 or n(3), "Left", flair and { 20, 50 } or { 2, 8 }, 2
	Kit.emitter(hitA, l2)
	if not lite then
		-- CHARA's speed lines have a black copy (SpeedLine #000000, LE -0.5 / -2)
		local l3 = table.clone(sl)
		l3.Name, l3.Count, l3.Direction, l3.Speed = "SpeedLinesDark", big and 2 or 1, "Right", { 20, 55 } -- (full contact only: rev 6's values)
		l3.Color, l3.LE, l3.Brightness, l3.ZOffset = C.ink, 0, 1, 1.65
		Kit.emitter(hitA, l3)
	end

	-- small scale: sparks (MAINEXP Specs1: speed 45-135, drag 7), splatter flecks (MAINEXP Flares1: speed 90-180,
	-- drag 8, Squash -1 / -2, Brightness 20), both thrown along the cut.  rev 9 (reach budget; fault: sparks flew 27
	-- studs, splatter 23): speeds from vReach, everything else as rev 6.
	local blink = { { 0, 0 }, { 0.08, 0.6 * k, 0.2 }, { 0.25, 0.2 }, { 0.4, 0.5 * k, 0.15 }, { 0.6, 0.15 }, { 0.78, 0.4 * k, 0.1 }, { 1, 0 } }
	local vSpark = vReach(room, 0.5, 7, 0.8 * lifeK)
	local vSplat = vReach(room, 2, 8, 0.6 * lifeK)
	local spark = {
		Role = "small", Texture = T.spec, Drag = 7, Life = { 0.4 * lifeK, 0.8 * lifeK }, Size = blink,
		Accel = Vector3.new(0, -14, 0), Color = { { 0, C.white }, { 0.3, C.lilac }, { 1, C.violet } }, LE = 0.5, Brightness = 14, ZOffset = 1.7,
	}
	local p1 = table.clone(spark)
	p1.Name, p1.Count, p1.Direction, p1.Speed, p1.Spread = "SparksF", n(big and 12 or 9), "Right", flair and { 45, 135 } or { 0.35 * vSpark, vSpark }, { 55, 55 }
	Kit.emitter(hitA, p1)
	local p2 = table.clone(spark)
	p2.Name, p2.Count, p2.Direction, p2.Speed, p2.Spread = "SparksB", n(big and 6 or 5), "Left", flair and { 35, 100 } or { 0.3 * vSpark, 0.75 * vSpark }, { 60, 60 }
	Kit.emitter(hitA, p2)
	Kit.emitter(hitA, {
		Name = "Splatter", Role = "small", Texture = T.flares, Flipbook = "4x4", FlipMode = "Random", Count = n(big and 8 or 6),
		Direction = "Right", Speed = flair and { 45 * vK, 95 * vK } or { 0.47 * vSplat, vSplat }, Drag = 8, Spread = { 35, 35 }, Life = { 0.3 * lifeK, 0.6 * lifeK },
		Size = { { 0, 0.8 * k, 0.3 }, { 1, 0.25 } }, Orientation = "VelocityParallel", Squash = { { 0, -0.4 }, { 1, -1 } },
		Color = { { 0, C.lilac }, { 0.3, C.hot }, { 1, C.violet } }, LE = 0.1, Brightness = 10, ZOffset = 1.4,
	})

	-- follow-through: flecks thrown up and out that fall with gravity, and twinkles.  upA: +Y = world up at the contact
	local upL = hit.frame:VectorToObjectSpace(Vector3.yAxis)
	local rx = Vector3.xAxis - upL * upL.X
	local upA = Kit.attachment(c, "Up", CFrame.fromMatrix(Vector3.zero, rx.Unit, upL))
	Kit.emitter(upA, {
		Name = "Flecks", Role = "follow", Tier = 2, Texture = T.flecks, Flipbook = "4x4", FlipMode = "Random", Count = n(big and 8 or 6),
		Direction = "Top", Speed = { 12, 30 }, Spread = { 65, 65 }, Drag = 2.5, Accel = Vector3.new(0, -30, 0),
		Life = { 0.35 * lifeK, 0.65 * lifeK }, Size = { { 0, 0.75 * k, 0.25 }, { 0.8, 0.5 * k, 0.2 }, { 1, 0 } },
		Rotation = { 0, 360 }, RotSpeed = { -200, 200 },
		Color = { { 0, C.lilac }, { 0.25, C.hot }, { 1, C.violet } }, LE = 0.5, Brightness = 6, ZOffset = 0.8,
	})
	-- rev 9, follow-through of the contact (fault: an empty 0.3 to 0.6 s after the hit): thin curls of lit vapour
	-- thrown up off the wound, and (tier 2) faint violet wisps behind them.  LOVE-SKILL / VOIDSTORM flipbooks.
	Kit.emitter(upA, {
		Name = "ScarCurls", Role = "follow", Texture = T.curl, Flipbook = "4x4", Count = n(big and 7 or 5), Delay = 0.08,
		Direction = "Top", Speed = { 3, 10 }, Spread = { 70, 70 }, Drag = 2.5, Accel = Vector3.new(0, 4, 0),
		Life = { 0.45 * lifeK, 0.75 * lifeK }, Size = { { 0, 2.2 * k, 0.5 }, { 1, 4.0 * k, 0.8 } },
		Rotation = { -40, 40 }, RotSpeed = { -50, 50 }, Transparency = { { 0, 1 }, { 0.12, 0 }, { 0.6, 0.2 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } }, LE = 0, Brightness = 3, ZOffset = 0.6,
	})
	Kit.emitter(upA, {
		Name = "Wisps", Role = "follow", Tier = 2, Texture = T.wisp, Flipbook = "4x4", Count = n(4), Delay = 0.05,
		Direction = "Top", Speed = { 2, 6 }, Spread = { 80, 80 }, Drag = 3, Accel = Vector3.new(0, 2, 0),
		Life = { 0.4 * lifeK, 0.7 * lifeK }, Size = { { 0, 2 * k, 0.4 }, { 1, 4.2 * k, 0.8 } }, Rotation = { 0, 360 },
		Transparency = { { 0, 1 }, { 0.15, 0.3 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 1, C.violet } }, LE = 0, Brightness = 1.6, ZOffset = 0.2,
	})
	Kit.emitter(upA, {
		Name = "Twinkles", Role = "follow", Tier = 2, Texture = T.star4, Count = n(big and 3 or 2),
		Direction = "Top", Spread = { 85, 85 }, Speed = { 16, 38 }, Drag = 3, Accel = Vector3.new(0, -6, 0),
		Life = { 0.4 * lifeK, 0.75 * lifeK },
		Size = { { 0, 0 }, { 0.1, 0.7 * k, 0.2 }, { 0.25, 0.15 }, { 0.4, 0.6 * k, 0.2 }, { 0.55, 0.1 }, { 0.7, 0.45 * k, 0.15 }, { 0.85, 0.1 }, { 1, 0 } },
		Rotation = { 0, 90 }, RotSpeed = { -200, 200 },
		Color = { { 0, C.white }, { 0.4, C.lilac }, { 1, C.violet } }, LE = 1, Brightness = 10, ZOffset = 0.9,
	})
	if big and not lite then
		local ringA = Kit.attachment(c, "RingPlane", tilt)
		Kit.emitter(ringA, {
			Name = "Ring", Role = "accent", Tier = 2, Texture = T.ring, Count = 1, Delay = 1 / 60, Life = 0.14,
			Direction = "Top", Speed = 0.01, Orientation = "VelocityPerpendicular",
			Size = { { 0, R * 0.3 }, { 0.35, R * 0.75 }, { 1, R * 0.9 } }, Transparency = { { 0, 0.1 }, { 0.5, 0.3 }, { 1, 1 } },
			Color = { { 0, C.hot }, { 1, C.violet } }, LE = 0.5, Brightness = 3, ZOffset = 0.3,
		})
	end
	-- rev 9: no PointLight.  Fault: rev 6's (Range 7 k, Peak 1.4) was still a round bleached patch on a light floor
	-- (d1wf_whmap_light.jpg; contact group white-hot peak 3.9 % of the box).  CHARA has no light at all, and the
	-- team's rule for effects is "no PointLight".
	return root
end

-- ground dust under the stepping foot (neutral helper textures of our own library)
local function buildDust(name: string)
	local root = Kit.root(name)
	local a = Kit.attachment(root.PrimaryPart, "Ground", CFrame.new(0, 0.1, 0))
	Kit.emitter(a, { Name = "Puff", Role = "secondary", Texture = A.T.toon_smoke_4x4, Flipbook = "4x4", Count = 5,
		Life = { 0.35, 0.6 }, Size = { { 0, 0.6 }, { 1, 1.8 } }, Transparency = { { 0, 0.25 }, { 1, 1 } }, Speed = { 3, 7 },
		Spread = { 80, 20 }, Drag = 4, Accel = Vector3.new(0, 1, 0), LE = 0, LI = 1, Brightness = 1, Color = "#b0aaa0",
		Rotation = { 0, 360 } })
	Kit.emitter(a, { Name = "Grit", Role = "accent", Tier = 2, Texture = A.T.dust_specks, Count = 5, Life = { 0.3, 0.5 },
		Size = { { 0, 0.5 }, { 1, 0.2 } }, Speed = { 6, 12 }, Spread = { 70, 20 }, Drag = 3, Accel = Vector3.new(0, -14, 0),
		LE = 0, LI = 1, Color = "#8a8478" })
	return root
end

-- blade layers (cloned onto the katana when the demo plays): two catalogue trails drawn as light, a wind-up glint.
-- The attribute Life is the trail's Lifetime at speed 1: play() divides it by the speed, so a slow-motion pass shows
-- the same length of trail (a Trail's Lifetime is real time).
local function buildBlade(name: string)
	local f = Instance.new("Folder")
	f.Name = name
	local function trail(nm: string, s)
		local t = Instance.new("Trail")
		t.Name = nm
		t.Texture = Kit.tex(s.Texture)
		t.TextureMode = Enum.TextureMode.Stretch
		t.Lifetime = s.Life
		t:SetAttribute("Life", s.Life)
		t.Color = Kit.cs(s.Color)
		t.Transparency = Kit.ns(s.Transparency)
		t.LightEmission = s.LE
		t.LightInfluence = 0
		t.Brightness = s.Brightness
		t.WidthScale = Kit.ns(s.Width)
		t.MinLength = 0.05
		t.FaceCamera = false
		t.Enabled = false
		t.Parent = f
		return t
	end
	trail("TrailGlow", { Texture = T.trailFlame, Life = 0.13, Color = { { 0, C.violet }, { 1, C.deep } },
		Transparency = { { 0, 0.3 }, { 0.6, 0.6 }, { 1, 1 } }, LE = 1, Brightness = 3, Width = { { 0, 1 }, { 1, 0.55 } } })
	trail("TrailHot", { Texture = T.trailStreak, Life = 0.09, Color = { { 0, C.lilac }, { 0.4, C.hot }, { 1, C.violet } },
		Transparency = { { 0, 0 }, { 0.55, 0.25 }, { 1, 1 } }, LE = 0.7, Brightness = 6, Width = { { 0, 1 }, { 1, 0.4 } } })
	local g = Kit.emitter(f, { Name = "D1Glint", Texture = T.lens, Count = 1, Life = 0.22,
		Size = { { 0, 0 }, { 0.25, 3.4 }, { 0.6, 1.6 }, { 1, 0 } }, Rotation = { -15, 15 },
		LE = 1, Brightness = 10, Color = C.magenta, ZOffset = 1, Locked = true })
	g:SetAttribute("Role", "anticipation")
	local g2 = Kit.emitter(f, { Name = "D1GlintStar", Texture = T.star4, Count = 1, Life = 0.26,
		Size = { { 0, 0 }, { 0.2, 2.2 }, { 0.5, 0.8 }, { 0.7, 1.5 }, { 1, 0 } }, RotSpeed = { 220, 260 }, Rotation = { 0, 45 },
		LE = 1, Brightness = 10, Color = C.lilac, ZOffset = 1.1, Locked = true })
	g2:SetAttribute("Role", "anticipation")
	return f
end

-- creates the templates under ReplicatedStorage.VFXSkill.Effects.DEMO-SLASH (idempotent).  Round 5 has no
-- SurfaceAppearance, so the templates can also be built in a running game.
Demo.REV = 13 -- templates built by an older revision are rebuilt
local PARTS = { "Cut1Swing", "Cut1Hold", "Cut1Contact", "Cut1ContactLite", "Cut2Swing", "Cut2Hold", "Cut2Contact", "Cut2ContactLite",
	"StepDust", "Blade" }
function Demo.build(force: boolean?)
	local folder = Stage.effects()
	local mine = folder:FindFirstChild(Demo.KEY)
	local current = mine ~= nil and (mine:GetAttribute("Rev") == Demo.REV or RunService:IsRunning())
	if current then
		for _, n in ipairs(PARTS) do
			if not mine:FindFirstChild(n) then current = false end
		end
	end
	if current and not force then
		return mine
	end
	-- (LIFECYCLE 2) the build measures the stage caster's blade: check the rig before anything is deleted.  No stage
	-- is still an error with a clear text (stage()); a caster that lacks a part is one warn, and the templates that
	-- exist (if any) are kept and returned.
	stage()
	local ok, why = Demo.check()
	if not ok then
		warn("[DemoSlash] build: " .. tostring(why) .. ". Nothing was built" .. (mine and "; the existing templates are kept." or "."))
		return mine
	end
	if mine then mine:Destroy() end
	rigCache = setmetatable({}, { __mode = "k" })
	isoCache = {}
	local c = Demo.clips()
	mine = Instance.new("Folder")
	mine.Name = Demo.KEY
	mine:SetAttribute("Rev", Demo.REV)
	for i = 1, 2 do
		buildSwing("Cut" .. i .. "Swing", c.hits[i], i == 2).Parent = mine
		buildHold("Cut" .. i .. "Hold", c.hits[i], i == 2).Parent = mine
		buildContact("Cut" .. i .. "Contact", c.hits[i], i == 2).Parent = mine
		buildContact("Cut" .. i .. "ContactLite", c.hits[i], i == 2, true).Parent = mine
	end
	buildDust("StepDust").Parent = mine
	buildBlade("Blade").Parent = mine
	mine.Parent = folder
	return mine
end

----------------------------------------------------------------------------------------------------
-- the three groups as calls for game code (play() below uses the same calls)
----------------------------------------------------------------------------------------------------

-- world frame of cut i (1 or 2) for a caster whose HumanoidRootPart is at rootCF when the cast starts
function Demo.cutFrame(i: number, rootCF: CFrame, caster: Model?): CFrame
	return rootCF * Demo.clips(caster).hits[i].frame
end
-- Turns the crescents of a spawned swing so their arcs lie on the blade's arc, whatever way the caster faces.
-- Seen from the plane normal v (the one pointing up), a VelocityPerpendicular particle's image X axis is e1 = Y x v and
-- Rotation turns the image clockwise.  The arc must start ArcLead degrees behind the contact direction and sweep
-- forward at ArcRate.
local function aimCrescents(inst: Model)
	local pivot = inst.PrimaryPart and inst.PrimaryPart:FindFirstChild("Pivot")
	if not pivot then return end
	local cf = pivot.WorldCFrame
	local v = cf.YVector
	if pivot:GetAttribute("Flip") then v = -v end
	local e1 = Vector3.yAxis:Cross(v)
	e1 = e1.Magnitude > 1e-3 and e1.Unit or cf.XVector -- a level cut: the engine falls back to the attachment's X
	local e2 = v:Cross(e1)
	local out = -cf.ZVector -- from the swing centre to the contact
	local th = math.deg(math.atan2(out:Dot(e2), out:Dot(e1)))
	local s = out:Cross(cf.XVector):Dot(v) > 0 and 1 or -1 -- +1: the blade moves counter-clockwise seen from v
	for _, e in ipairs(pivot:GetChildren()) do
		local centre = e:GetAttribute("ArcCentre")
		if centre and e:IsA("ParticleEmitter") then
			e.Rotation = NumberRange.new(centre - (th - s * e:GetAttribute("ArcLead")))
			e.RotSpeed = NumberRange.new(-s * e:GetAttribute("ArcRate"))
		end
	end
end

local function spawnSwing(template: Instance, cutCF: CFrame, o)
	local h = Kit.spawn(template, cutCF, o)
	aimCrescents(h.instance)
	return h
end

-- (LIFECYCLE 2) one template by name; nil when the templates could not be built (build() has warned why)
local function part(name: string): Instance?
	local t = Demo.build()
	return t and t:FindFirstChild(name) or nil
end

-- every cut, hit or miss.  (These three return nil, after build()'s warn, when there are no templates.)
function Demo.swing(i: number, cutCF: CFrame, o)
	local t = part("Cut" .. i .. "Swing")
	return t and spawnSwing(t, cutCF, o) or nil
end
-- once per cut that hit at least one target
function Demo.hold(i: number, cutCF: CFrame, o)
	local t = part("Cut" .. i .. "Hold")
	return t and Kit.spawn(t, cutCF, o) or nil
end
-- once per target hit: where = the target's world position (its chest); nil = the cut's own contact point.
-- The burst keeps the cut's orientation, so its streaks fly along the cut wherever on the line the target stands.
-- nth = which target of this cut it is (1 = the first, the default).  The second and later targets get the lite
-- burst (about half the pieces, no glow, no light), so a cleave through a group does not add up to a white patch.
function Demo.contact(i: number, cutCF: CFrame, where: Vector3?, o, nth: number?)
	local cf = where and (CFrame.new(where) * cutCF.Rotation) or cutCF
	local t = part("Cut" .. i .. ((nth or 1) > 1 and "ContactLite" or "Contact"))
	return t and Kit.spawn(t, cf, o) or nil
end

----------------------------------------------------------------------------------------------------
-- play / reset
----------------------------------------------------------------------------------------------------

local lives = {} -- [caster rig] = { clones, anims, threads, conns, cast, handle }: one running cast per caster, any number of casters
-- [katana] = true: katanas that carry the blade layers (Demo.strip).  Not a weak table: a weak key on an Instance is
-- dropped as soon as no script holds its wrapper, although the Instance is still in the game.  A katana that has left
-- the game is taken out at the next cast (bladeLayers) and by strip().
local dressed = {}
local castSeq = 0

local function liveOf(caster: Model)
	local l = lives[caster]
	if not l then
		-- clones: [Kit.spawn handle] = number of the cast that spawned it, from the spawn until the clone is back in the
		-- pool.  A soft stop leaves its clones in here while they play out, so a later hard stop or reset() reaches them.
		l = { clones = {}, anims = {}, threads = {}, conns = {}, caster = caster }
		lives[caster] = l
	end
	return l
end

local function homePivot(caster: Model): CFrame
	local home = caster:GetAttribute("D1Home")
	if not home then
		home = caster:GetPivot()
		caster:SetAttribute("D1Home", home)
	end
	return home
end

local function bladeLayers(katana: BasePart, templates)
	local tip = katana.BladeTip
	local f = katana:FindFirstChild("D1Blade")
	if f and not f:FindFirstChild("TrailHot") then -- layers of an older revision
		f:Destroy()
		f = nil
	end
	if not f then
		for _, n in ipairs({ "Glint", "D1Glint", "D1GlintStar" }) do
			local old = tip:FindFirstChild(n)
			if old then old:Destroy() end
		end
		f = templates.Blade:Clone()
		f.Name = "D1Blade"
		f.TrailGlow.Attachment0, f.TrailGlow.Attachment1 = katana.BladeBase, tip
		f.TrailHot.Attachment0, f.TrailHot.Attachment1 = katana.BladeMid, tip
		f.D1Glint.Parent = tip
		f.D1GlintStar.Parent = tip
		f.Parent = katana
	end
	for k in pairs(dressed) do
		if not k:IsDescendantOf(game) then dressed[k] = nil end
	end
	dressed[katana] = true
	return f, { tip:FindFirstChild("D1Glint"), tip:FindFirstChild("D1GlintStar") }
end

-- Ends what a caster has running.  Soft: the cues stop and the body clips stop; clones that are out play to their end.
-- Hard: every clone of this caster is back in the pool when this returns, also those an earlier soft stop (a replay)
-- left playing out (LIFECYCLE 2; before, a replay forgot them and reset() could not end them).
local function stopAll(live, hard: boolean)
	for _, cn in ipairs(live.conns) do cn:Disconnect() end
	table.clear(live.conns)
	for _, th in ipairs(live.threads) do pcall(task.cancel, th) end
	table.clear(live.threads)
	for _, a in ipairs(live.anims) do a:Stop(false) end
	table.clear(live.anims)
	for h in pairs(live.clones) do h:Cancel(hard) end -- a hard cancel takes h out of live.clones (its onDone)
	if live.cast then live.cast.ended = true end
end

-- blend a rig's keyed joints from wherever they are to a rest pose (hard cancel: the rig never stays frozen mid-swing)
local function blendToRest(live, rig: Model, clip, restTime: number?, dur: number)
	local map = Anim.bind(rig)
	local from, to = {}, {}
	for name, tr in pairs(clip.tracks) do
		local j = map[name]
		if j then
			from[j] = j.Transform
			to[j] = restTime and Anim._sample(tr, restTime) or CFrame.identity
		end
	end
	local t0 = os.clock()
	local conn
	conn = RunService.PreSimulation:Connect(function()
		local u = math.clamp((os.clock() - t0) / dur, 0, 1)
		local s = u * u * (3 - 2 * u)
		for j, cf in pairs(from) do j.Transform = cf:Lerp(to[j], s) end
		if u >= 1 then conn:Disconnect() end
	end)
	table.insert(live.conns, conn)
end

-- isolation passes: every cue item whose name is not in `keep` is pushed to Tier 9 (never plays) in a cached clone
local function isolated(templates, key: string, keep)
	if not isoCache[key] then
		local f = templates:Clone()
		for _, d in ipairs(f:GetDescendants()) do
			local cue = d:IsA("ParticleEmitter") or d:IsA("Light") or d:IsA("Beam")
				or (d:IsA("BasePart") and d:GetAttribute("MeshFx"))
			if cue and not keep[d.Name] then d:SetAttribute("Tier", 9) end
		end
		isoCache[key] = f
	end
	return isoCache[key]
end

local PRIMARY = { "CresDark", "CresBody", "CresThin", "CresEdge", "ArcGlow", "ArcStreak", "ArcHot" }

--[[ Demo.play(opts): one cast.  Returns a handle with :Cancel(hard) and .duration.
	opts.hits       { hit1, hit2 } (default both true): what the game decided for each cut.
	                  miss: the swing group only (Cut<i>Swing + blade trail): no contact, no held line, no Rend, no light,
	                        no hit-stop, no shake, no flinch.
	                  hit:  + Cut<i>Hold on the cut line and Cut<i>Contact at every entry of opts.contacts, the target's
	                        flinch, a hit-stop on the caster, and (finisher only) one camera shake + FOV punch.
	opts.contacts   where targets were hit, as offsets in studs along the cut line from its contact point
	                (default { 0 } = the stage target).  Game code calls Demo.contact(i, cutCF, targetPosition) instead.
	opts.caster     the rig that swings (default: the demo stage's Caster).  opts.at = the CFrame its pivot is put at
	                before the cast.  A given caster without `at` plays where it stands; the stage caster without `at`
	                is put on its start mark.  This is the Phase B call: D.play({ caster = rig, at = cf, target = dummy }).
	opts.target     the rig that flinches (default: the stage Target for the stage caster; false = none).  It is never
	                moved for a given caster: stand it 6.5 studs in front of the caster's pivot.
	opts.speed      1 = real time; 0.25 = slow-motion review (body, cues, particles, beam scroll and blade trails slowed)
	opts.quality    1..3
	opts.feel       default true at speed 1 (camera shake / FOV punch on the finisher's hit); never in slow motion
	opts.startAt    clip seconds to start from (frame-accurate passes around one cue)
	opts.primaryOnly  the swing's crescents and arc beams only
	opts.only       { "LayerName", ... } any isolation; the blade layers are TrailGlow, TrailHot, D1Glint, D1GlintStar ]]
function Demo.play(opts)
	opts = opts or {}
	local speed = opts.speed or 1
	local caster, target = opts.caster, opts.target
	local onStage = caster == nil
	if onStage then
		local st = stage()
		caster = st:FindFirstChild("Caster")
		if target == nil then target = st:FindFirstChild("Target") end
	end
	if target == false then target = nil end
	-- (LIFECYCLE 2) the rig is checked once, here, before anything is read from it.  A caster without Katana,
	-- RightHand or Grip, HumanoidRootPart, or a katana without BladeTip: one warn that names what is missing, a handle
	-- that does nothing (duration 0, failed = the reason), nothing spawned.  The stage caster is armed first.
	local okRig, why = Demo.check(caster)
	local templates = okRig and Demo.build() or nil
	if not templates then
		if not okRig then warn("[DemoSlash] play: " .. tostring(why) .. ". Nothing was played.") end
		return { duration = 0, failed = why or "the effect templates are missing (see the build warning)", Cancel = function() end }
	end
	local only = opts.only or (opts.primaryOnly and PRIMARY)
	local keep
	if only then
		keep = {}
		for _, n in ipairs(only) do keep[n] = true end
		templates = isolated(templates, table.concat(only, ","), keep)
	end
	local c = Demo.clips(caster, target)
	local live = liveOf(caster)
	stopAll(live, false)
	castSeq += 1
	local cast = { id = castSeq, ended = false }
	live.cast = cast
	local hits = opts.hits or { true, true }
	local contacts = opts.contacts or { 0 }

	if opts.at then
		caster:PivotTo(opts.at)
	elseif onStage then
		caster:PivotTo(homePivot(caster) * CFrame.new(0, 0, Demo.START_Z))
		if target then
			local tHome = target:GetAttribute("D1Home") or target:GetPivot()
			target:SetAttribute("D1Home", tHome)
			target:PivotTo(tHome)
		end
	end
	live.target = target
	local hrp = caster.PrimaryPart
	local base = hrp.CFrame

	local katana = caster:FindFirstChild("Katana")
	local blade, glints = bladeLayers(katana, templates)
	local trails = { blade.TrailGlow, blade.TrailHot }
	local feel = opts.feel ~= false and speed >= 1 and not only
	local q = opts.quality

	local handle = { duration = c.clip.length / speed }
	local body
	local targetClip
	local lastFlinch

	-- every clone of this cast is known to the caster's record until it is back in the pool
	local function spawnOpts()
		return { speed = speed, quality = q, onDone = function(h) live.clones[h] = nil end }
	end
	local function track(h)
		live.clones[h] = cast.id
		return h
	end
	local function fx(nm: string, cf: CFrame)
		track(Kit.spawn(templates[nm], cf, spawnOpts()))
	end

	local function spawnCut(i: number)
		local cf = base * c.hits[i].frame
		track(spawnSwing(templates["Cut" .. i .. "Swing"], cf, spawnOpts()))
		if hits[i] == false then return end
		fx("Cut" .. i .. "Hold", cf)
		for nth, x in ipairs(contacts) do
			fx("Cut" .. i .. (nth > 1 and "ContactLite" or "Contact"), cf * CFrame.new(x, 0, 0))
		end
		-- target flinch from the same frame, hit-stop on the attacker
		if target and c.flinch[i] then
			if targetClip then targetClip:Stop(false) end
			targetClip = Anim.play(target, c.flinch[i], { speed = speed, holdLast = false })
			lastFlinch = c.flinch[i]
			table.insert(live.anims, targetClip)
		end
		Anim.hitStop(body, i == 2 and 0.09 or 0.05) -- Anim.hitStop follows the handle's speed itself
		-- a 6 s ability with two cuts gets ONE camera event, on the finisher (r4 shook on both hits)
		if feel and i == 2 then
			Kit.shake(0.3, 0.3, 20)
			Kit.fovPunch(-5, 0.03, 0.28)
		end
	end

	local function step(i: number)
		local keys = CASTER_FEET.Left
		local t = i == 1 and 0.355 or 1.03
		local f = footAt(keys, t)
		local pos = base * Vector3.new(f[2], c.info.ground, f[3])
		track(Kit.spawn(templates.StepDust, CFrame.new(pos) * base.Rotation, spawnOpts()))
	end

	local function setTrails(on: boolean)
		for _, t in ipairs(trails) do
			if on then
				t.Lifetime = (t:GetAttribute("Life") or t.Lifetime) / math.clamp(speed, 0.05, 1)
				t.Enabled = keep == nil or keep[t.Name] == true
			else
				t.Enabled = false
			end
		end
	end

	local function onMarker(name: string)
		if cast.ended then return end -- cancelled, replaced, or the caster is gone: nothing more spawns
		local kind, idx = string.match(name, "^(%a+)(%d)$")
		idx = tonumber(idx)
		if kind == "Hit" then
			spawnCut(idx)
		elseif kind == "TrailOn" then
			setTrails(true)
		elseif kind == "TrailOff" then
			setTrails(false)
		elseif kind == "Glint" then
			for _, g in ipairs(glints) do
				if keep == nil or keep[g.Name] then
					g.TimeScale = math.clamp(speed, 0.01, 1)
					g:Emit(1)
				end
			end
		elseif kind == "Step" then
			if keep == nil then step(idx) end
		end
	end

	local watch = {} -- the connections that watch the caster while the clip runs
	body = Anim.play(caster, c.clip, { speed = speed, onMarker = onMarker, holdLast = false, startAt = opts.startAt,
		onEnd = function()
			-- the clip is over: no more cues; the residue that is out is in world space and plays to its end
			if live.cast == cast then cast.ended = true end
			for _, cn in ipairs(watch) do cn:Disconnect() end
		end })
	-- (Anim.play skips the markers that lie before startAt)
	table.insert(live.anims, body)
	--[[ Cancel(): stop the cues, effects already spawned play out.  Cancel(true): effects removed at once and both rigs
		blend back to rest in 0.2 s (the caster to its ready stance, the target upright); no reset needed.
		(LIFECYCLE 2) A hard cancel also removes what an earlier, replayed cast of this caster left playing out.  The
		handle of a cast that a later play() on the same caster has replaced no longer touches the running cast: soft
		does nothing (the replay soft-stopped it), hard removes that old cast's own clones. ]]
	function handle.Cancel(self, hard: boolean?)
		if live.cast ~= cast then
			if hard then
				for h, id in pairs(live.clones) do
					if id == cast.id then h:Cancel(true) end
				end
			end
			return
		end
		stopAll(live, hard == true)
		setTrails(false)
		if hard then
			for _, t in ipairs(trails) do t:Clear() end
			if caster:IsDescendantOf(workspace) then blendToRest(live, caster, c.clip, 0, 0.2) end
			if lastFlinch and target and target:IsDescendantOf(workspace) then blendToRest(live, target, lastFlinch, nil, 0.2) end
		end
	end
	live.handle = handle
	-- (LIFECYCLE 2) the caster is destroyed or leaves the Workspace mid-cast (a respawn, a despawn): the cast ends hard
	-- at once and nothing spawns afterwards.  Before, the clip's markers went on and Cut2Hold appeared at the old place.
	local function casterGone()
		if cast.ended or live.cast ~= cast then return end
		if caster:IsDescendantOf(workspace) and hrp:IsDescendantOf(workspace) then return end
		handle:Cancel(true)
		if lives[caster] == live then lives[caster] = nil end -- the record does not keep a dead rig alive
	end
	for _, inst in ipairs({ caster, hrp }) do
		local cn = inst.AncestryChanged:Connect(casterGone)
		table.insert(watch, cn)
		table.insert(live.conns, cn)
	end
	return handle
end

--[[ Demo.strip(caster?) -> number of instances removed      (LIFECYCLE 2)
	A cast leaves five instances on the caster's katana, on purpose: the approved blade look (Folder D1Blade with the
	Trails TrailGlow and TrailHot, and the emitters BladeTip.D1Glint and BladeTip.D1GlintStar).  They stay between casts
	and the next cast reuses them; reset() does not remove them.  Call strip(caster) when that rig will not cast again
	(its weapon is put away, the stress counter should read zero), strip() for every katana this module has dressed, or
	reset(true) for a reset that ends with strip().  A cast still running on a stripped caster is ended hard first. ]]
function Demo.strip(caster: Model?): number
	local n = 0
	local function one(katana)
		if typeof(katana) ~= "Instance" then return end
		local live = katana.Parent and lives[katana.Parent]
		if live and live.cast and not live.cast.ended and live.handle then live.handle:Cancel(true) end
		local f = katana:FindFirstChild("D1Blade")
		if f then
			n += #f:GetDescendants() + 1
			f:Destroy()
		end
		local tip = katana:FindFirstChild("BladeTip")
		for _, nm in ipairs({ "D1Glint", "D1GlintStar" }) do
			local g = tip and tip:FindFirstChild(nm)
			if g then
				n += 1
				g:Destroy()
			end
		end
		dressed[katana] = nil
	end
	if caster then
		one(caster:FindFirstChild("Katana"))
	else
		-- every katana this module has dressed, plus the stage caster's (layers left by an earlier copy of this module)
		local set = {}
		for k in pairs(dressed) do set[k] = true end
		local st = Stage.get()
		local sc = st and st:FindFirstChild("Caster")
		local sk = sc and sc:FindFirstChild("Katana")
		if sk then set[sk] = true end
		for k in pairs(set) do one(k) end
	end
	return n
end

-- stops every cast (also the clones a replayed cast left playing out: LIFECYCLE 2), zeroes the joints of every rig
-- that played and returns the rigs that were staged to their home.  reset(true) also removes the blade layers from
-- every katana (Demo.strip); plain reset() keeps them, as before.
function Demo.reset(strip: boolean?)
	local rigs = {}
	for caster, live in pairs(lives) do
		stopAll(live, true)
		rigs[caster] = true
		if live.target then rigs[live.target] = true end
	end
	table.clear(lives)
	local st = Stage.get()
	if st then
		for _, n in ipairs({ "Caster", "Target" }) do
			local r = st:FindFirstChild(n)
			if r then rigs[r] = true end
		end
	end
	for rig in pairs(rigs) do
		if rig.Parent then
			for _, j in pairs(Anim.bind(rig)) do
				if not j:IsA("Motor6D") or j.Name ~= "Grip" then j.Transform = CFrame.identity end
			end
			local home = rig:GetAttribute("D1Home")
			if home then rig:PivotTo(home) end
			local k = rig:FindFirstChild("Katana")
			local f = k and k:FindFirstChild("D1Blade")
			if f then
				for _, t in ipairs(f:GetChildren()) do
					if t:IsA("Trail") then
						t.Enabled = false
						t:Clear()
					end
				end
			end
		end
	end
	pcall(Kit.resetFeel)
	if strip then Demo.strip() end
end
Demo.capture = {
	centre = Vector3.new(0, 3.6, -10.5),
	radius = 7,
	duration = 2.45,
}

return Demo
