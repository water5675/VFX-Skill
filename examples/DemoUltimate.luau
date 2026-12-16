--!nonstrict
--[[
	Demo 6: Tempest Verdict, the Storm Warden's ultimate (capture key DEMO-ULTIMATE).
	Started from the blind trial's module (trial/handoff_original/TempestVerdict.luau, build r5): its clock, its calls
	and its gameplay reads are kept as they were tested; the look is rebuilt to the standard of the reference effects
	(briefs/demo6_revision.md).  Built on VFXKit 1.0.0.

	The effect is cosmetic.  The server owns the gameplay; game code calls this module on every client:

		local Fx = require(ReplicatedStorage.VFXSkill.Demos.DemoUltimate)
		Fx.build()                                    -- once (Edit mode, saved with the place; safe to call again)
		local cast = Fx.cast({                        -- 0.00 s: cast accepted
			centre  = Vector3,                        -- zone centre on the floor
			origin  = Vector3?,                       -- the Warden's floor position at cast time (she is rooted)
			caster  = Model?,                         -- optional: her character, only used for the hand-keyed gesture
			elapsed = number?,                        -- seconds since the server accepted the cast (late start)
			quality = 1 | 2 | 3,  feel = boolean?,    -- feel = false: no local shake / screen lift
		})
		cast:mark(i, position)                        -- 1.10 / 1.80 / 2.50 s: the server marked strike i (1..3)
		cast:strike(i, hitCharacters, position?)      -- 1.80 / 2.50 / 3.20 s: strike i landed, with its hit list
		cast:verdict(hitCharacters)                   -- 4.40 s: the Verdict landed, with its hit list
		cast:cancel()                                 -- the call was interrupted (0 .. 1.0 s)
		Fx.reset()                                    -- round reset: removes every copy at once
		Fx.play(opts)                                 -- the demo: the whole ability with test data on VFXDemoStage

	One clock per cast, anchored to the server's cast time (now - elapsed).  Every hit is scheduled on that clock:
	a strike lands 0.70 s after its nominal mark time and the Verdict at 4.40 s, whatever arrives late.  A late start
	or a late mark shortens what leads up to a hit (it plays compressed) and never moves the hit.
	Nothing of the gameplay reads the Warden's body after 1.0 s; her gesture is decoration.

	What the picture is (and why it is not a copy of a reference): a storm cell that the Warden calls over a court.
	The cloud is the body (slate, lit from inside by its own gold arcs), the bolts are drawn light (own strips with a
	hot core and a gold falloff, a new shape every few frames), the floor answers with a branching discharge figure
	(own Lichtenberg drawings) and the Verdict is the whole sky coming down inside the ring: a trunk and a dozen
	bolts that lean together into the heart of the cell, never a fence of posts on the edge.
]]
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local VFXSkill = script:FindFirstAncestor("VFXSkill") or game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)

local Fx = { KEY = "DEMO-ULTIMATE", TITLE = "Tempest Verdict (storm ultimate)", ORDER = 6, BUILD = 8, LIFECYCLE = 2, VERSION = "d6" }

-- gameplay shapes (studs): promises to the players, never tuned for looks
local RZ, RS, RG, HGT = 20, 5, 12, 30
Fx.RADIUS = { zone = RZ, strike = RS, ground = RG, height = HGT }
Fx.INSIDE = 17 -- studs from the heart: a local camera nearer than this gets the small, transparent heart (round 3, fault 3)
local CY = HGT -- the middle of the storm's body: it sits on the top of the hit volume (belly at about 25), low enough that its far side and its skirt are in a player's frame

-- the timing table in code (seconds from cast)
local T = {
	callEnd = 1.00, marks = { 1.10, 1.80, 2.50 }, fuse = 0.70, urge = 3.20, seal = 4.00, verdict = 4.40,
	endTell = 6.80, groundEnd = 7.40, clear = 8.20,
}
Fx.TIMES = T
Fx.STAGES = {
	{ name = "call", t = 0.00, read = "who casts, where the zone is; she can still be stopped" },
	{ name = "locked", t = 1.00, read = "the call completed: the court ring locks, the storm closes overhead, nothing stops it now" },
	{ name = "mark1", t = 1.10, read = "a charged patch with a ring that grows to its edge in 0.70 s, a leader coming down" },
	{ name = "strike1", t = 1.80, read = "a bolt on the mark" },
	{ name = "mark2", t = 1.80 }, { name = "strike2", t = 2.50 }, { name = "mark3", t = 2.50 }, { name = "strike3", t = 3.20 },
	{ name = "urge", t = 3.20, read = "the same growing ring, now in the whole court: the big one is next" },
	{ name = "seal", t = 4.00, read = "everything small stops; the underside of the storm drops down the cylinder" },
	{ name = "verdict", t = 4.40, read = "the hit: the whole court lit to its edge, the sky coming down inside the ring" },
	{ name = "ground", t = 4.40, read = "a smaller ring (r 12) with a live discharge figure: weaker, still dangerous" },
	{ name = "endTell", t = 6.80, read = "a ring drains from the edge to the centre: ending" },
	{ name = "safe", t = 7.40, read = "the ring turns ash and lifts off: over" },
	{ name = "done", t = 8.20, read = "nothing left" },
}

-- palette: gold lightning, slate-blue cloud.  "#ffc234" at an emissive strength of 6 or more clips red AND green and
-- reads lemon-white (measured in the trial), so gold bodies stay low, glows use the deeper `hot`, and only thin,
-- short-lived cores use `core`.
local C = {
	core = "#fff3c2", pale = "#ffe39a", fill = "#ffc528", gold = "#ffb41e", hot = "#ffa300", neon = "#d98200", rod = "#c87800", amber = "#d08a00",
	slateL = "#8fa3c4", slate = "#45597a", slateD = "#1a2333", ash = "#9aa6b8", white = "#ffffff", storm = "#5c7196",
}
local function tex(id: number): string
	return "rbxassetid://" .. id
end
-- own drawings (generator: captures/demos/DEMO-ULTIMATE/_tools_d6/d6_textures.py; files in the kit's d6 folder)
local BOLT = { tex(81319443917107), tex(127629943202242), tex(134141722081413), tex(71627011598740) } -- 256 x 1024 strips: jagged trunk top-centre to bottom-centre, forks, white core, gold falloff baked
local LICHT_A, LICHT_B, LICHT_F = tex(135624894048909), tex(105294623440094), 0.94 -- branching floor discharge; arms reach at most 0.94 of the half-width
local COURT, COURT_F = tex(76840017848211), 0.90 -- zone-edge ring: outer line at exactly 0.90, teeth pointing inward
-- textures of the reference place (references/reference-textures.md); number = drawn radius as a fraction of the half-width
local RING, RING_F = tex(16877946118), 0.65 -- thin ring (LQ-FLAMECROWN "Circle12")
local HAIR, HAIR_F = tex(109516089251892), 0.90 -- own (round 3): a hairline ring with short inward ticks and NO glow, for the Urge's clock (hairline_ring.py)
local SPINDLE = tex(12363816474) -- thin vertical spindle (CARNAGE falling streaks)
local FOGSTRIP = tex(12251461261) -- soft vertical smoke strip (GALACTIC-AURA "BeamWavey fog")
local SOFTBAND = tex(16892512753) -- soft vertical band (AQUATIC beam strip)
local JAGPAIR = tex(113721094979137) -- two thin jagged vertical lines (GALACTIC beam strip, w 5-8)
local SPIKE = tex(13751934467) -- jagged arrow spike (LOVE-SKILL "impat")
local DOT = tex(124005197513236) -- off-centre blurred dot (ARZIE "Off centered blurred dot")
local SHARDS = tex(12043778355) -- radial thin shard streaks (LOVE-SKILL "Shockwave2")
local BURSTRING = tex(16892247104) -- spiky starburst ring (ARZIE "Impact21")
local CLOUD = tex(8187308218) -- single cloud puff (VOIDSTORM "Images/Cloud": LE -0.7, Br 3.5)
local CUMULUS = tex(619393574) -- photographic cumulus (VOIDSTORM background clouds: LE -0.8, Br 5, life 1.95)
local BLOBS = tex(14006773822) -- 4x4 small soft blobs (VOIDSTORM "realistic clouds": LE -0.25, Br 6.67)
local FOG = tex(89816655384560) -- 4x4 faint wisps (VOIDSTORM fog flipbook)
local SQUIG = tex(13390196434) -- 4x4 squiggles (VOIDSTORM storm arcs: Loop 10 fps, random start, LE 0.5)
local WISPS = tex(9732664178) -- 4x4 thin curly wisps (VOIDSTORM "lightning spark sprite sheet": LE 0.32, Br 16.9, size 4.9)
local ARCS8 = tex(13622252312) -- 8x8 thin wiggly arcs (LOVE-SKILL: LE 1, life 0.05-0.4, size 14.3)
local PETIR = tex(12800312727) -- 4x4 lightning frames (LQ-THUND "petir")
local STAR4 = tex(13903581452) -- four-point star (CHARA-SLASH glint)
local FLARE8 = tex(107202748597502) -- starburst flare (MAINEXP "Flares8": LE 1, size 15 -> 0, life 0.1)
local GLOW = tex(5076152048) -- soft round glow (LOVE-SKILL hit flash: size 29, life 0.2)
local BIGGLOW = tex(98046010009179) -- round soft glow (VOIDSTORM centre glow: size 0 -> 60, life 0.29-0.5)
local IMPSTAR = tex(16151520120) -- bright starburst with rays, flat on the floor (LOVE-SKILL "Impact ring": size 29.4, life 0.04-0.14)
local SOFTRING = tex(88437270828540) -- soft ring with radial fringe (reference "Model" shockwave: size 21, life 0.06-0.12)
local STREAKS = tex(14379746490) -- 4x4 streak sparks (MAINEXP "Flares1": speed 90-180, drag 8)
local SMOKE8 = tex(11799607237) -- 8x8 small puffs (MAINEXP smoke: size 3 -> 17.4, life 1.2-2.4)
local SMOKE4 = tex(100250248354578) -- 4x4 grey smoke blobs (LOVE-SKILL: life 1.5-3, size 13.9)
local ROCKS = tex(12333067034) -- 2x2 rock chunks (LOVE-SKILL rocks: LE 0, size 0.8)
local BROKEN = tex(14850595833) -- broken thin ring arcs (ICESHOT)
local CHIPS = tex(16010698693) -- 4x4 small triangular shards (reference pack "shard / debris")
-- round 2, measured on LOVE-SKILL's hit in the place (its heart and its sparkle kit)
local RAY = tex(1053548563) -- narrow tapered spike from the centre to one edge, drawn to 0.87 (LOVE-SKILL floor rays: x30, size 76, life 0.15, LE 1, Br 5)
local LENS = tex(13938110511) -- glowing ring with spiky flares (LOVE-SKILL: x8, size 21, life 0.08-0.14, LE 1, Br 15)
local ARCRING, ARCRING_F = A.T.arc_ring_4x4, 0.60 -- the kit's 4x4 arcs crawling round a ring: the ring lies at 0.60 of the half-width (arcs wander 0.54 .. 0.68)
local SPARKLE8 = tex(75538116305951) -- 8x8 a cluster of fine sparkles bursting and fading (LOVE-SKILL residue: x100, size 9, life 1.1-2.6, Br 15)
local DOTS5 = tex(89763422289713) -- five scattered dots (LOVE-SKILL residue: x50, size 9, life 1.1-2.6, Br 15)
local HALO, HALO_F = tex(84735602704898), 0.80 -- own drawing (round 2, _tools_d6/r2/ring_halo.py): a soft halo for a floor ring, brightest on 0.80, falling off 0.045 inward and 0.07 outward
local DOT1 = tex(13712002093) -- one tiny dot off-centre in a large sprite (LOVE-SKILL: x44, size 12.4, life 1.3-3.8, Br 25): it wanders as the sprite turns
-- round 3, the place's own explosion flipbooks and impact sheets (viewed frame by frame on a dark ground: _tools_d6/r3/cand_*.jpg)
local FIREB = tex(16860226897) -- 4x4 a chunky faceted fireball that tears into curls (MAINEXP "B": LE 0.2, Br 15, size 2.5 -> 25, life 0.5)
local FIREC = tex(16860307403) -- 4x4 a ball with curls inside that opens into a ring of wisps (MAINEXP "C")
local SPIKYA = tex(87962185594365) -- 4x4 a dot -> a spiky star -> a broken spiky ring; drawn, hard-edged (MAINEXP "A": LE 0)
local STARHOLE = tex(131918057982275) -- 4x4 a spiky star with holes -> a spiky ring, empty after frame 6 (LOVE-SKILL "a": size 10 -> 25, life 0.86)
local WSTREAK = tex(14817549232) -- 4x4 a thin streak that wriggles and thins (LOVE-SKILL "w": VelocityParallel, speed 111-249, drag 11.5, 52.8 fps)
local JAGBAT = tex(16090738601) -- 4x4 (upper half drawn) jagged bat-wing spikes (LOVE-SKILL "impat": VelocityParallel, speed 300-535, drag 12, life 0.01-0.12)
local STARBURST = tex(88146287569612) -- one dense spiky starburst (LOVE-SKILL "a": size 0 -> 42 -> 0, life 0.34)
local JAGSTAR = tex(15500385775) -- 2x2 jagged four-point stars, hand-drawn (LOVE-SKILL "impat": size 38, life 0.02-0.07, LE -4)
local SHARDFLY = tex(82473136093916) -- 4x4 drawn shards flying apart (LOVE-SKILL "a": VelocityParallel)
local BLOBS16 = tex(15269497616) -- 4x4 sixteen different drawn debris blobs (LOVE-SKILL "s": LE -5, size 1.9-3.8, speed 96-191, drag 5-6.6)
-- own library (neutral helpers a Decal needs as square drawings): measured drawn radius
local BAND, BAND_F = A.T.shockwave_ring, 0.82 -- crisp outer edge, teeth pointing inward

local UPRIGHT = { 90, 90 } -- VelocityParallel lays image +X along the velocity: an upright streak texture needs 90
local STUDY = false -- build flag: only primary and dark-support layers
local function keep(spec): boolean
	return not STUDY or spec.Role == "primary" or spec.Role == "dark support"
end
local function E(parent, spec)
	if keep(spec) then return Kit.emitter(parent, spec) end
end
local function B(parent, a0, a1, spec)
	if keep(spec) then return Kit.beam(parent, a0, a1, spec) end
end
local function L(parent, spec)
	if not STUDY then return Kit.light(parent, spec) end
end
-- a square drawing on the floor: disc_planar + Decal.  frac = where the drawing's line sits, so the line lands on r.
local function floorDecal(root, r: number, frac: number, y: number, mesh, decal)
	mesh.Role = mesh.Role or decal.Role
	if not keep(mesh) then return end
	mesh.Scale = r / frac
	mesh.CFrame = mesh.CFrame or CFrame.new(0, y, 0)
	local m = Kit.mesh(root, "disc_planar", mesh)
	Kit.decal(m, decal)
	return m
end

local function effectsFolder(): Folder
	local f = VFXSkill:FindFirstChild("Effects")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Effects"
		f.Parent = VFXSkill
	end
	return f
end
local function store(folder: Folder, model: Model)
	local old = folder:FindFirstChild(model.Name)
	if old then
		Kit.invalidate(old)
		old:Destroy()
	end
	model.Parent = folder
	return model
end
local function tpl(name: string): Instance
	return effectsFolder():FindFirstChild(Fx.KEY .. "-" .. name)
end

--[[ A bolt as drawn light.  Camera-facing Beams from a point in the cloud to the exact foot, with the own bolt strips
	(the colour ramp is baked: white core, gold falloff, so the beam is drawn near LightEmission 0 and stays gold).
	Layers, back to front: a soft slate shaft (the dark partner; a blurred band, so the sideways slide of ZOffset
	does not show), a wide gold halo (additive, low), the drawn bolt in three windows with three different strips
	(the path changes every few frames, as a real stroke re-strikes), and a pale flash of the first shape for the
	first three frames.  The trial's rods under a Highlight are gone.
	o: order = { strip indices }, delay, tier, dur (total, default 0.2), shade (false = none), haloTier
	round 2 (the Verdict's bolts are graded, so that they are not one colour and one weight):
	   color (tint of the strokes, a colour or a sequence along the bolt; the strip's baked white core takes it),
	   cool (tint of the last stroke: the bolt cools through gold to amber), bright (multiplier), flash (false = none;
	   or a colour), haloW (halo width as a multiple of w, default 0.5), haloT (halo transparency sequence) ]]
local function bolt(r: Model, name: string, top: Vector3, foot: Vector3, w: number, o)
	o = o or {}
	local d0 = o.delay or 0
	local dur = o.dur or 0.2
	local order = o.order or { 1, 2, 3 }
	local bright = o.bright or 1
	local a0 = Kit.attachment(r.PrimaryPart, name .. "Top", CFrame.new(top))
	local a1 = Kit.attachment(r.PrimaryPart, name .. "Foot", CFrame.new(foot))
	if o.shade ~= false then
		B(r.PrimaryPart, a0, a1, { Name = name .. "Shade", Role = "dark support", Tier = o.haloTier or 2, Texture = FOGSTRIP, TextureMode = "Stretch", TextureLength = 1,
			Width = w * 1.5, Delay = d0, Duration = dur + 0.08, WidthIn = 0.02, WidthOut = 0.14, FaceCamera = true, Segments = 1,
			Transparency = { { 0, 0.55 }, { 1, 0.35 } }, Color = C.slateD, LE = 0, ZOffset = -1.2 })
	end
	if o.halo ~= false then -- round 3: halo = false leaves the soft halo out (the Verdict builds it in its own, distance-aware template)
		B(r.PrimaryPart, a0, a1, { Name = name .. "Halo", Role = "secondary", Tier = o.haloTier or 2, Texture = SOFTBAND, TextureMode = "Stretch", TextureLength = 1,
			Width = w * (o.haloW or 0.5), Delay = d0, Duration = dur * (o.haloW and 1.15 or 0.8), WidthIn = 0.015, WidthOut = o.haloW and 0.16 or 0.1, FaceCamera = true, Segments = 1,
			Transparency = o.haloT or { { 0, 0.82 }, { 0.5, 0.72 }, { 1, 0.6 } }, Color = C.hot, LE = 1, Brightness = 1.4, ZOffset = -0.4 })
	end
	-- windows: 25 % / 30 % / 45 % of the stroke
	local cuts = { 0, dur * 0.25, dur * 0.55, dur }
	for k = 1, 3 do
		local strip = BOLT[order[(k - 1) % #order + 1]]
		B(r.PrimaryPart, a0, a1, { Name = name .. "Stroke" .. k, Role = "primary", Tier = o.tier or 1, Texture = strip, TextureMode = "Stretch", TextureLength = 1,
			Width = w * (k == 3 and 0.9 or 1), Delay = d0 + cuts[k], Duration = cuts[k + 1] - cuts[k], WidthIn = 0.008, WidthOut = k == 3 and (o.cool and dur * 0.3 or 0.06) or 0.012, FaceCamera = true, Segments = 1,
			Transparency = k == 3 and (o.coolT or 0.25) or 0, Color = (k == 3 and o.cool) or o.color or C.white, LE = 0.3, Brightness = bright * (k == 1 and 1.25 or 1.15), ZOffset = 0.3 })
	end
	if o.flash ~= false then
		B(r.PrimaryPart, a0, a1, { Name = name .. "Flash", Role = "primary", Tier = o.tier or 1, Texture = BOLT[order[1]], TextureMode = "Stretch", TextureLength = 1,
			Width = w, Delay = d0, Duration = 0.04, WidthIn = 0.005, WidthOut = 0.02, FaceCamera = true, Segments = 1,
			Transparency = 0.15, Color = o.flash or C.core, LE = 1, Brightness = 1.3, ZOffset = 0.5 })
	end
	return a0, a1
end
-- a short side branch: the jagged pair strip from a point on a bolt, out and down
local function branch(r: Model, name: string, from: Vector3, to: Vector3, w: number, delay: number?, tier: number?)
	local a0 = Kit.attachment(r.PrimaryPart, name .. "A", CFrame.new(from))
	local a1 = Kit.attachment(r.PrimaryPart, name .. "B", CFrame.new(to))
	B(r.PrimaryPart, a0, a1, { Name = name, Role = "secondary", Tier = tier or 2, Texture = JAGPAIR, TextureMode = "Stretch", TextureLength = 1,
		Width0 = w, Width1 = w * 0.4, Delay = delay or 0, Duration = 0.09, WidthIn = 0.008, WidthOut = 0.04, FaceCamera = true, Segments = 1,
		Transparency = { { 0, 0.05 }, { 0.7, 0.2 }, { 1, 0.8 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 1, Brightness = 3, ZOffset = 0.2 })
end

--[[ Found on the dark line-up (d6b03): a strip that has not been on screen for a while is drawn as a blank quad for its
	first frames, so the first bolt of a cast stood there as a white slab.  The strips the bursts use are therefore kept
	in use by every loop that runs before a bolt: eight hairline beams, almost fully transparent, a stud long. ]]
local function warm(r: Model, at: Vector3)
	for i, strip in ipairs({ BOLT[1], BOLT[2], BOLT[3], BOLT[4], FOGSTRIP, SOFTBAND, JAGPAIR, SPINDLE }) do
		local a0 = Kit.attachment(r.PrimaryPart, "Warm" .. i .. "A", CFrame.new(at + Vector3.new((i - 4.5) * 0.4, 1, 0)))
		local a1 = Kit.attachment(r.PrimaryPart, "Warm" .. i .. "B", CFrame.new(at + Vector3.new((i - 4.5) * 0.4, 0, 0)))
		Kit.beam(r.PrimaryPart, a0, a1, { Name = "Warm" .. i, Role = "primary", Tier = 1, Loop = true, Texture = strip, TextureMode = "Stretch", TextureLength = 1,
			Width = 0.3, FaceCamera = true, Segments = 1, Transparency = 0.97, Color = C.gold, LE = 0 })
	end
end

-- the six sectors of the storm's body: carriers on a circle, each turned so that its Front is the tangent.  Cloud
-- born in a sector drifts along the tangent, so the whole body turns slowly without one moving part.
local SECTORS = 6
local function sectorCF(i: number, radius: number, y: number): CFrame
	local a = (i - 1) / SECTORS * math.pi * 2
	local p = Vector3.new(math.cos(a) * radius, y, math.sin(a) * radius)
	local tangent = Vector3.new(-math.sin(a), 0, math.cos(a))
	return CFrame.lookAt(p, p + tangent)
end

Fx.TEMPLATES = { "CALL", "CALLEND", "PENDING", "LOCK", "LOCKED", "SEALWAIT", "MARK", "STRIKE", "URGE", "SEAL", "VERDICT", "GROUND",
	"GARCS", "GEND", "RELEASE", "CANCEL", "CANCELW", "HIT", "HITV", "VHEART", "VHEARTIN" }

function Fx.build(force: boolean?, opts)
	local folder = effectsFolder()
	local have = folder:FindFirstChild(Fx.KEY .. "-VERDICT")
	local study = opts ~= nil and opts.study == true
	if have and not force and have:GetAttribute("Build") == Fx.BUILD and not study then return have end
	STUDY = study
	local built = {}
	local function root(name: string): Model
		local r = Kit.root(Fx.KEY .. "-" .. name)
		table.insert(built, r)
		return r
	end

	-- the storm's body, shared by PENDING (thin, gathering) and LOCKED (full): k = density 0..1
	local function canopy(r: Model, k: number, full: boolean)
		for i = 1, SECTORS do
			local sec = Kit.carrier(r, "Sector" .. i, sectorCF(i, 12, CY), Vector3.new(17, 3, 17))
			E(sec, { Name = "Body", Role = "dark support", Tier = 1, Loop = true, Texture = CUMULUS, -- VOIDSTORM background clouds (LE -0.8, Br 5, life 1.95), at this storm's scale
				Rate = 6.5 * k, Life = { 1.9, 2.5 }, Size = { { 0, 5.5 }, { 0.4, 8.5 }, { 1, 10 } }, Speed = { 2.2, 3.6 }, Direction = "Front", Shape = "Box", ShapeStyle = "Volume",
				Rotation = { -180, 180 }, RotSpeed = { -8, 8 }, Transparency = { { 0, 1 }, { 0.22, 0.22 }, { 0.75, 0.3 }, { 1, 1 } },
				Color = { { 0, C.slate }, { 0.5, C.storm }, { 1, C.slateL } }, LE = -0.8, Brightness = 5 })
			E(sec, { Name = "Puff", Role = "dark support", Tier = i % 2 == 0 and 2 or 1, Loop = true, Texture = CLOUD, -- VOIDSTORM "Images/Cloud" (LE -0.7, Br 3.5)
				Rate = 4 * k, Life = { 1.5, 2.1 }, Size = { { 0, 4.5 }, { 0.5, 7 }, { 1, 8.5 } }, Speed = { 2.8, 4.4 }, Direction = "Front", Shape = "Box", ShapeStyle = "Volume",
				Rotation = { -180, 180 }, RotSpeed = { -14, 14 }, Transparency = { { 0, 1 }, { 0.25, 0.3 }, { 0.7, 0.42 }, { 1, 1 } },
				Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.7, Brightness = 3.5, ZOffset = 0.4 })
		end
		-- the dark heart: the body is a mass, not a wreath
		local heart = Kit.carrier(r, "Heart", CFrame.new(0, CY + 1, 0), Vector3.new(18, 2, 18))
		E(heart, { Name = "Heart", Role = "dark support", Tier = 1, Loop = true, Texture = CUMULUS,
			Rate = 9 * k, Life = { 1.8, 2.4 }, Size = { { 0, 6 }, { 0.5, 9 }, { 1, 10.5 } }, Speed = { 0.3, 0.9 }, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, RotSpeed = { -6, 6 }, Transparency = { { 0, 1 }, { 0.25, 0.18 }, { 0.75, 0.28 }, { 1, 1 } },
			Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.8, Brightness = 5, ZOffset = -1 })
		if not full then return end
		-- light edges and ragged wisps on the rim: the third scale of the body
		local rim = Kit.carrier(r, "CanopyRim", CFrame.new(0, CY - 1.5, 0), Vector3.new(RZ * 2.1, 1, RZ * 2.1))
		E(rim, { Name = "Highlights", Role = "secondary", Tier = 2, Loop = true, Texture = BLOBS, Flipbook = "4x4", FlipFps = 1.6, FlipRandomStart = true, -- VOIDSTORM "realistic clouds"
			Rate = 10, Life = { 1.2, 1.8 }, Size = { { 0, 4 }, { 1, 7.5 } }, Speed = { 1, 2.4 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", ShapeInOut = "Inward",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.3, 0.45 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.25, Brightness = 6.5, ZOffset = 0.8 })
		E(rim, { Name = "Wisps", Role = "secondary", Tier = 2, Loop = true, Texture = FOG, Flipbook = "4x4", FlipFps = 6, -- VOIDSTORM fog flipbook, thrown off the rim
			Rate = 12, Life = { 1.3, 1.8 }, Size = { { 0, 5 }, { 1, 9.5 } }, Speed = { 2, 4.5 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.7, Brightness = 2.5 })
		-- lit from inside: soft gold glows BEHIND the cloud sprites, and the arcs themselves
		local inner = Kit.carrier(r, "Inner", CFrame.new(0, CY + 0.5, 0), Vector3.new(26, 2, 26))
		E(inner, { Name = "InnerGlow", Role = "secondary", Tier = 1, Loop = true, Texture = GLOW, -- sheet lightning inside the body
			Rate = 11, Life = { 0.14, 0.34 }, Size = { { 0, 9 }, { 0.3, 15 }, { 1, 11 } }, Speed = 0.01, Direction = "Top", Shape = "Box", ShapeStyle = "Volume",
			Transparency = { { 0, 1 }, { 0.15, 0.35 }, { 0.5, 0.6 }, { 0.65, 0.4 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 2, ZOffset = 1 })
		E(inner, { Name = "Arcs", Role = "accent", Tier = 1, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true, -- VOIDSTORM storm arcs
			Rate = 22, Life = { 0.25, 0.5 }, Size = { { 0, 10, 2 } }, Speed = { 0.5, 1 }, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 9, ZOffset = 3.5 })
		E(inner, { Name = "Forks", Role = "accent", Tier = 2, Loop = true, Texture = PETIR, Flipbook = "4x4", FlipMode = "Random", FlipFps = 14, FlipRandomStart = true, -- LQ-THUND lightning frames, crawling under the belly
			Rate = 6, Life = { 0.12, 0.24 }, Size = { { 0, 14, 3 } }, Speed = 0.01, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.6, Brightness = 7, ZOffset = 4 })
		-- what reaches into the player's frame (16 back / 5 up, FOV 70 sees nothing above 23 degrees): rain shafts and a
		-- ragged skirt hanging from the rim, thin and translucent, well above head height
		local skirt = Kit.carrier(r, "Skirt", CFrame.new(0, 22.5, 0), Vector3.new(RZ * 2 - 2, 4, RZ * 2 - 2))
		E(skirt, { Name = "Skirt", Role = "dark support", Tier = 1, Loop = true, Texture = CLOUD,
			Rate = 26, Life = { 1.6, 2.2 }, Size = { { 0, 5 }, { 0.5, 8 }, { 1, 9 } }, Speed = { 0.4, 1.4 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Accel = Vector3.new(0, -1.2, 0),
			Rotation = { -180, 180 }, RotSpeed = { -10, 10 }, Transparency = { { 0, 1 }, { 0.3, 0.4 }, { 0.7, 0.52 }, { 1, 1 } },
			Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.7, Brightness = 3.5 })
		local eave = Kit.carrier(r, "Eave", CFrame.new(0, 29, 0), Vector3.new(RZ * 2 - 2, 1, RZ * 2 - 2))
		E(eave, { Name = "Rain", Role = "secondary", Tier = 1, Loop = true, Texture = SPINDLE, -- CARNAGE falling streaks, as rain shafts on the rim
			Rate = 120, Life = { 0.55, 0.68 }, Size = { { 0, 0.8 }, { 0.5, 1.5 }, { 1, 1.1 } }, Speed = 0.05, Accel = Vector3.new(0, -125, 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.2, 0.6 }, { 0.8, 0.72 }, { 1, 1 } }, Color = C.slateL, LE = 0, Brightness = 1 })
		E(eave, { Name = "RainGold", Role = "accent", Tier = 2, Loop = true, Texture = SPINDLE,
			Rate = 12, Life = { 0.5, 0.62 }, Size = { { 0, 0.9 }, { 0.5, 1.8 }, { 1, 1 } }, Speed = 0.05, Accel = Vector3.new(0, -150, 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.2, 0.25 }, { 0.8, 0.5 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.gold } }, LE = 1, Brightness = 2.2 })
		-- a thin rain over the whole court, well apart: the air under the storm is not empty
		local drizzle = Kit.carrier(r, "Drizzle", CFrame.new(0, 29, 0), Vector3.new(27, 1, 27))
		E(drizzle, { Name = "Drizzle", Role = "secondary", Tier = 2, Loop = true, Texture = SPINDLE,
			Rate = 40, Life = { 0.5, 0.6 }, Size = { { 0, 1 }, { 0.5, 1.7 }, { 1, 1.3 } }, Speed = { 44, 52 }, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.2, 0.55 }, { 0.8, 0.68 }, { 1, 1 } }, Color = C.slateL, LE = 0, Brightness = 1 })
		--[[ round 2 (the lead's fault 5: in the player's frames the storm was out of frame; the frame of a player standing at
			the zone sees nothing above y 19 over its centre and y 27 over its far rim).  The storm now has a low belly (a deck
			of cloud at y 23.5, its underside lit in patches by its own discharges), veils of rain hanging from it down to
			y 10, and forks that hang under it.  Nothing of it comes below y 9.5: the court at character height stays clear. ]]
		local deck = Kit.carrier(r, "Deck", CFrame.new(0, 23.5, 0), Vector3.new(31, 2, 31))
		E(deck, { Name = "Belly", Role = "dark support", Tier = 1, Loop = true, Texture = CUMULUS,
			Rate = 13, Life = { 1.9, 2.5 }, Size = { { 0, 5 }, { 0.5, 7.5 }, { 1, 8.5 } }, Speed = { 0.2, 0.8 }, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, RotSpeed = { -6, 6 }, Transparency = { { 0, 1 }, { 0.25, 0.22 }, { 0.75, 0.32 }, { 1, 1 } },
			Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.8, Brightness = 5, ZOffset = -0.5 })
		local under = Kit.carrier(r, "Under", CFrame.new(0, 21, 0), Vector3.new(27, 1.5, 27))
		--[[ round 3 (the lead's fault 6: in daylight the lit belly was flat yellow patches: cloud sprites in one gold at one
			strength, in front of the cloud).  The light now sits INSIDE the deck, behind the cloud's own puffs, as soft glows
			graded by radius (pale in the middle, gold round it, amber at the rim), and a few dark puffs of the same cloud hang
			in front of them, so a lit patch never shows a whole outline. ]]
		local lightC = Kit.carrier(r, "LightC", CFrame.new(0, 22.6, 0), Vector3.new(11, 1, 11))
		local lightM = Kit.carrier(r, "LightM", CFrame.new(0, 22.6, 0), Vector3.new(21, 1, 21))
		local lightR = Kit.carrier(r, "LightR", CFrame.new(0, 22.6, 0), Vector3.new(27, 1, 27))
		E(lightC, { Name = "BellyGlow", Role = "secondary", Tier = 1, Loop = true, Texture = GLOW, Rate = 4, Life = { 0.1, 0.24 }, Size = { { 0, 3.6 }, { 1, 5.2 } },
			Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume", Transparency = { { 0, 1 }, { 0.15, 0.45 }, { 0.5, 0.7 }, { 1, 1 } },
			Color = { { 0, C.core }, { 1, C.pale } }, LE = 1, Brightness = 1.1, ZOffset = 0.4 })
		E(lightM, { Name = "BellyGlowMid", Role = "secondary", Tier = 1, Loop = true, Texture = GLOW, Rate = 5, Life = { 0.12, 0.28 }, Size = { { 0, 3.4 }, { 1, 5 } },
			Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Surface", Transparency = { { 0, 1 }, { 0.15, 0.55 }, { 0.5, 0.76 }, { 1, 1 } },
			Color = { { 0, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 1, ZOffset = 0.4 })
		E(lightR, { Name = "BellyGlowRim", Role = "secondary", Tier = 2, Loop = true, Texture = GLOW, Rate = 6, Life = { 0.14, 0.32 }, Size = { { 0, 3 }, { 1, 4.4 } },
			Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Surface", Transparency = { { 0, 1 }, { 0.15, 0.6 }, { 0.5, 0.8 }, { 1, 1 } },
			Color = { { 0, C.hot }, { 1, C.amber } }, LE = 1, Brightness = 1, ZOffset = 0.4 })
		E(under, { Name = "BellyFront", Role = "dark support", Tier = 1, Loop = true, Texture = CLOUD, -- the cloud's own puffs, in front of its light (VOIDSTORM's puff: LE -0.7, Br 3.5)
			Rate = 8, Life = { 1.2, 1.8 }, Size = { { 0, 2.6 }, { 0.5, 3.8 }, { 1, 4.4 } }, Speed = { 0.2, 0.7 }, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, RotSpeed = { -8, 8 }, Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.75, 0.5 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.7, Brightness = 3.5, ZOffset = 1.5 })
		E(under, { Name = "Hang", Role = "accent", Tier = 1, Loop = true, Texture = PETIR, Flipbook = "4x4", FlipMode = "Random", FlipFps = 14, FlipRandomStart = true, -- forks hanging under the belly (y 14 .. 26)
			Rate = 4, Life = { 0.1, 0.2 }, Size = { { 0, 6, 1.5 } }, Speed = { 3, 7 }, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 0.05 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.6, Brightness = 6, ZOffset = 2.5 })
		E(deck, { Name = "VeilRain", Role = "secondary", Tier = 2, Loop = true, Texture = SPINDLE, -- streaks inside the veils: they fall from the deck and are gone by y 10
			Rate = 70, Life = { 0.44, 0.5 }, Size = { { 0, 1.1 }, { 0.5, 2.1 }, { 1, 1.4 } }, Speed = 0.05, Accel = Vector3.new(0, -108, 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Volume",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.75, 0.64 }, { 1, 1 } }, Color = C.slateL, LE = 0, Brightness = 1 })
		for i = 1, 9 do -- veils of rain: soft strips that face the camera, darkest under the deck and gone by y 10, drifting down
			local a = math.rad(i * 40 + 12)
			local rr = (i % 3 == 0) and 6.5 or 14.5
			local w = 8 + (i * 5) % 4
			local top = Kit.attachment(r.PrimaryPart, "VeilTop" .. i, CFrame.new(math.cos(a) * rr, 25 - (i % 2), math.sin(a) * rr))
			local bot = Kit.attachment(r.PrimaryPart, "VeilBot" .. i, CFrame.new(math.cos(a) * rr * 1.06 + 1.6, 9.5 + (i % 3) * 1.2, math.sin(a) * rr * 1.06))
			B(r.PrimaryPart, top, bot, { Name = "Veil" .. i, Role = "dark support", Tier = i % 2 == 0 and 2 or 1, Loop = true, Texture = FOGSTRIP,
				TextureMode = "Wrap", TextureLength = 24, TextureSpeed = 0.5, Width0 = w, Width1 = w * 1.3, WidthIn = 0.5, WidthOut = 0.1, FaceCamera = true,
				Transparency = { { 0, 1 }, { 0.14, 0.46 }, { 0.55, 0.64 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 1, C.slate } }, LE = 0, ZOffset = -0.6 })
		end
	end

	---------------------------------------------------------------- CALL (loop, at the Warden, 0 .. 1.0): who casts
	-- Energy gathers at her raised hand: sparks drawn in, small arcs, a glow with a dark partner; a thin jagged thread
	-- climbs from the hand into the sky and a faint rule runs across to the zone.  Thin on purpose: from her own camera
	-- it covers a few pixels of her view of the zone.
	do
		local r = root("CALL")
		local hand = Kit.attachment(r.PrimaryPart, "Hand", CFrame.new(0, 6.4, 0))
		local top = Kit.attachment(r.PrimaryPart, "Top", CFrame.new(0, HGT, 0))
		local arcEnd = Kit.attachment(r.PrimaryPart, "ArcEnd", CFrame.new(0, HGT, -30)) -- moved to the zone on start
		warm(r, Vector3.new(0, 6.6, 0))
		B(r.PrimaryPart, hand, top, { Name = "CallLineDark", Role = "dark support", Tier = 1, Loop = true, Texture = FOGSTRIP, -- GALACTIC-AURA "BeamWavey fog"
			TextureMode = "Stretch", TextureLength = 1, TextureSpeed = 0.6, Width = 3.4, WidthIn = 0.08, WidthOut = 0.1, FaceCamera = true,
			Transparency = { { 0, 0.45 }, { 1, 0.75 } }, Color = C.slateD, LE = 0, ZOffset = -0.5 })
		B(r.PrimaryPart, hand, top, { Name = "CallThread", Role = "primary", Tier = 1, Loop = true, Texture = JAGPAIR, -- GALACTIC jagged pair, scrolling up: a live thread, not a pole
			TextureMode = "Wrap", TextureLength = 12, TextureSpeed = -2.4, Width = 2.4, WidthIn = 0.06, WidthOut = 0.08, FaceCamera = true,
			Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 0.75 } }, Color = { { 0, C.core }, { 0.25, C.gold }, { 1, C.gold } }, LE = 1, Brightness = 3 })
		B(r.PrimaryPart, hand, top, { Name = "CallCore", Role = "primary", Tier = 1, Loop = true, Texture = SPINDLE, -- CARNAGE falling streak, as a strip
			TextureMode = "Stretch", TextureLength = 1, Width = 0.9, WidthIn = 0.06, WidthOut = 0.08, FaceCamera = true,
			Transparency = { { 0, 0.1 }, { 0.5, 0.45 }, { 1, 0.9 } }, Color = C.pale, LE = 1, Brightness = 2.5 })
		B(r.PrimaryPart, top, arcEnd, { Name = "CallRule", Role = "secondary", Tier = 1, Loop = true, Texture = JAGPAIR,
			TextureMode = "Wrap", TextureLength = 14, TextureSpeed = -3, Width = 1.8, WidthIn = 0.2, WidthOut = 0.08, FaceCamera = true,
			Transparency = { { 0, 0.35 }, { 1, 0.5 } }, Color = C.hot, LE = 0.8, Brightness = 2.5 })
		E(hand, { Name = "HandDark", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = GLOW,
			Rate = 6, Life = { 0.3, 0.4 }, Size = { { 0, 2.6 }, { 1, 3.4 } }, Transparency = { { 0, 1 }, { 0.3, 0.45 }, { 1, 1 } }, Color = C.slateD, LE = 0, ZOffset = -0.6 })
		E(hand, { Name = "HandGlow", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = GLOW, -- LOVE-SKILL soft glow, small
			Rate = 9, Life = { 0.22, 0.32 }, Size = { { 0, 1.2 }, { 0.5, 2.4 }, { 1, 1.6 } }, Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 1, 1 } },
			Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 2.2, ZOffset = 0.5 })
		E(hand, { Name = "HandStar", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = STAR4, -- CHARA-SLASH1 glint (LE 0, Br 4, size 4.4)
			Rate = 7, Life = { 0.25, 0.35 }, Size = { { 0, 1.2 }, { 0.3, 2.6 }, { 1, 1.4 } }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
			Rotation = { 0, 0 }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 4, ZOffset = 1 })
		E(hand, { Name = "HandStarIntro", Role = "primary", Tier = 1, Texture = STAR4, -- first frame body (a loop's first particle is late)
			Count = 1, Life = 0.3, Size = { { 0, 3.6 }, { 1, 1.6 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.core, LE = 1, Brightness = 5, ZOffset = 1 })
		E(hand, { Name = "HandArcs", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Rate = 12, Life = { 0.15, 0.28 }, Size = { { 0, 2.3, 0.6 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.6, Brightness = 6, ZOffset = 0.8 })
		-- sparks drawn in from a shell around the hand: the storm answers her
		local shell = Kit.carrier(r, "Shell", CFrame.new(0, 6.4, 0), Vector3.new(9, 9, 9))
		E(shell, { Name = "DrawIn", Role = "secondary", Tier = 1, Loop = true, Texture = DOT, -- ARZIE dots, flown inward
			Rate = 30, Life = { 0.26, 0.36 }, Size = { { 0, 0 }, { 0.4, 0.55 }, { 1, 0.15 } }, Speed = { 12, 16 }, Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward",
			Orientation = "VelocityParallel", Color = { { 0, C.gold }, { 1, C.core } }, LE = 1, Brightness = 7 })
		E(shell, { Name = "DrawInDark", Role = "dark support", Tier = 2, Loop = true, Texture = FOG, Flipbook = "4x4", FlipFps = 8,
			Rate = 8, Life = { 0.3, 0.4 }, Size = { { 0, 2.4 }, { 1, 0.8 } }, Speed = { 10, 13 }, Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.4, 0.5 }, { 1, 0.8 } }, Color = C.slate, LE = -0.5, Brightness = 2.5, ZOffset = -0.5 })
		L(hand, { Name = "CallLight", Tier = 1, Loop = true, Color = C.gold, Range = 14, Peak = 1.6, In = 0.1, Out = 0.1 })
	end

	---------------------------------------------------------------- CALLEND (burst, at the Warden, 1.0): the call left her hand
	do
		local r = root("CALLEND")
		local hand = Kit.attachment(r.PrimaryPart, "Hand", CFrame.new(0, 6.4, 0))
		bolt(r, "CallBolt", Vector3.new(0, HGT, 0), Vector3.new(0, 6.4, 0), 3.2, { order = { 4, 2, 4 }, dur = 0.16, haloTier = 1 })
		E(hand, { Name = "ReleaseFlare", Role = "primary", Tier = 1, Texture = FLARE8, Count = 1, Life = 0.12, Size = { { 0, 6 }, { 1, 0 } }, -- MAINEXP "Flares8"
			Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 1, 0.4 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 4, ZOffset = 1 })
		E(hand, { Name = "ReleaseStar", Role = "secondary", Tier = 1, Texture = STAR4, Count = 1, Life = 0.22, Size = { { 0, 5 }, { 1, 0.5 } },
			Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.core, LE = 1, Brightness = 5, ZOffset = 1 })
		E(hand, { Name = "ReleaseDots", Role = "accent", Tier = 2, Texture = DOT, Count = 12, Life = { 0.25, 0.45 }, Size = { { 0, 0.6 }, { 1, 0 } },
			Speed = { 14, 26 }, Drag = 7, Spread = 180, Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 8 })
		L(hand, { Name = "ReleaseLight", Tier = 1, Color = C.gold, Range = 16, Peak = 3, In = 0.02, Hold = 0.03, Out = 0.2 })
	end

	---------------------------------------------------------------- PENDING (loop, zone, 0 .. 1.0): the zone, still stoppable
	-- The true edge from the first frame, drawn thin and quiet; the storm starts to gather overhead.
	do
		local r = root("PENDING")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.2, 0))
		floorDecal(r, RZ, BAND_F, 0.06, { Name = "EdgeBandP", Tier = 1, Loop = true, FadeIn = 0.1, FadeOut = 0.2, Spin = { 0, 5, 0 } },
			{ Name = "Band", Role = "dark support", Texture = BAND, Color = C.slateD, Alpha = 0.45 })
		floorDecal(r, RZ, COURT_F, 0.10, { Name = "EdgeLineP", Tier = 1, Loop = true, FadeIn = 0.04, FadeOut = 0.2 },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.hot, Emissive = 2.5, Alpha = 0.3 })
		floorDecal(r, RZ, COURT_F, 0.12, { Name = "EdgeInk", Tier = 1, Duration = 0.28, FadeOut = 0.22 }, -- the edge on the first frame, bright for a few frames
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.pale, Emissive = 3 })
		canopy(r, 0.45, false)
		warm(r, Vector3.new(0, CY, 0))
		-- cloud drawn in at the top of the cylinder: born on a wide rim, flying inward (VOIDSTORM "Images/Cloud")
		local rim = Kit.carrier(r, "GatherRim", CFrame.new(0, CY, 0), Vector3.new(RZ * 3.2, 1, RZ * 3.2))
		E(rim, { Name = "Gather", Role = "dark support", Tier = 1, Loop = true, Texture = CLOUD,
			Rate = 30, Life = { 0.8, 1.0 }, Size = { { 0, 3 }, { 0.5, 6 }, { 1, 8 } }, Speed = { 14, 18 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward",
			Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Transparency = { { 0, 1 }, { 0.4, 0.4 }, { 0.8, 0.45 }, { 1, 1 } },
			Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.7, Brightness = 3.5 })
		local inner = Kit.carrier(r, "Inner", CFrame.new(0, CY, 0), Vector3.new(20, 2, 20))
		E(inner, { Name = "FirstArcs", Role = "accent", Tier = 1, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Rate = 4, Life = { 0.25, 0.4 }, Size = { { 0, 4.5, 1 } }, Speed = 0.01, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.2, 0.15 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 6, ZOffset = 3.5 })
		-- sparks creeping along the edge line: the ring is live, not painted
		local edge = Kit.carrier(r, "EdgeRun", CFrame.new(0, 0.35, 0), Vector3.new(RZ * 2 - 0.6, 0.2, RZ * 2 - 0.6))
		E(edge, { Name = "EdgeSparks", Role = "accent", Tier = 2, Loop = true, Texture = DOT,
			Rate = 22, Life = { 0.3, 0.5 }, Size = { { 0, 0.5 }, { 1, 0 } }, Speed = { 2, 5 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Accel = Vector3.new(0, 16, 0),
			Spread = 30, Orientation = "VelocityParallel", Color = { { 0, C.pale }, { 1, C.gold } }, LE = 1, Brightness = 6 })
	end

	---------------------------------------------------------------- LOCK (burst, zone, 1.0): it cannot be stopped any more
	do
		local r = root("LOCK")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.2, 0))
		floorDecal(r, RZ, COURT_F, 0.14, { Name = "LockRing", Tier = 1, Duration = 0.34, FadeOut = 0.28 },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.fill, Emissive = 3.5 })
		floorDecal(r, RZ, BAND_F, 0.16, { Name = "LockWave", Tier = 1, Duration = 0.2, FadeOut = 0.12, Scale0 = 0.72, Scale1 = 1, Ease = "outQuint" }, -- the ring snaps shut: a band closing outward onto the edge
			{ Name = "Band", Role = "secondary", Texture = BAND, Color = C.gold, Emissive = 2.5, Alpha = 0.2 })
		-- the cloud answers on the same frame: one sheet flash through the whole body, a first fork under the belly
		local inner = Kit.carrier(r, "Inner", CFrame.new(0, CY, 0), Vector3.new(28, 2, 28))
		E(inner, { Name = "SheetFlash", Role = "primary", Tier = 1, Texture = GLOW, Count = 7, Life = { 0.14, 0.24 }, Size = { { 0, 9 }, { 1, 13 } }, Speed = 0.01, Direction = "Top",
			Shape = "Box", ShapeStyle = "Volume", Transparency = { { 0, 0.3 }, { 0.5, 0.5 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 2, ZOffset = -3 })
		E(inner, { Name = "LockForks", Role = "accent", Tier = 1, Texture = PETIR, Flipbook = "4x4", FlipMode = "Random", FlipFps = 14, FlipRandomStart = true,
			Count = 5, Life = { 0.14, 0.24 }, Size = { { 0, 9, 1.5 } }, Speed = 0.01, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 },
			Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.7, Brightness = 6, ZOffset = 2 })
		-- a curtain of rain drops along the whole rim once: the walls of the court, for a quarter second
		local eave = Kit.carrier(r, "Eave", CFrame.new(0, 29, 0), Vector3.new(RZ * 2 - 1.2, 1, RZ * 2 - 1.2))
		E(eave, { Name = "Curtain", Role = "secondary", Tier = 1, Texture = SPINDLE, Count = 60, Life = { 0.3, 0.38 }, Size = { { 0, 2 }, { 0.5, 4.5 }, { 1, 2.5 } },
			Speed = 0.05, Accel = Vector3.new(0, -520, 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Orientation = "VelocityParallel", Rotation = UPRIGHT,
			Transparency = { { 0, 0.6 }, { 0.5, 0.3 }, { 1, 0.6 } }, Color = { { 0, C.hot }, { 1, C.pale } }, LE = 1, Brightness = 2.5 })
		local edge = Kit.carrier(r, "EdgeRun", CFrame.new(0, 0.4, 0), Vector3.new(RZ * 2 - 0.6, 0.2, RZ * 2 - 0.6))
		E(edge, { Name = "LockSparks", Role = "accent", Tier = 2, Texture = DOT, Count = 44, Delay = 0.03, Life = { 0.3, 0.6 }, Size = { { 0, 0.7 }, { 1, 0 } },
			Speed = { 3, 9 }, Drag = 2, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward", Accel = Vector3.new(0, 26, 0),
			Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 8 })
		L(Kit.attachment(r.PrimaryPart, "LightAt", CFrame.new(0, 7, 0)), { Name = "LockLight", Tier = 1, Color = C.gold, Range = RZ * 1.6, Peak = 2.2, In = 0.02, Hold = 0.03, Out = 0.25 })
	end

	---------------------------------------------------------------- LOCKED (loop, zone, 1.0 .. 4.40): the court under the storm
	do
		local r = root("LOCKED")
		-- the storm's shade: a slate tint over the whole floor of the zone (reads on pale sand, quiet on planks)
		if keep({ Role = "dark support" }) then
			Kit.mesh(r, "disc_planar", { Name = "Shade", Role = "dark support", Tier = 1, Loop = true, Scale = RZ, CFrame = CFrame.new(0, 0.04, 0),
				Material = "SmoothPlastic", Color = C.slateD, Alpha = 0.8, FadeIn = 0.25, FadeOut = 0.05 })
		end
		floorDecal(r, RZ, BAND_F, 0.07, { Name = "EdgeBand", Tier = 1, Loop = true, FadeIn = 0.08, FadeOut = 0.05, Spin = { 0, 5, 0 } },
			{ Name = "Band", Role = "dark support", Texture = BAND, Color = C.slateD, Alpha = 0.12 })
		floorDecal(r, RZ, COURT_F, 0.10, { Name = "EdgeLine", Tier = 1, Loop = true, FadeIn = 0.04, FadeOut = 0.05, Spin = { 0, -3, 0 } },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.hot, Emissive = 4 })
		-- round 2 (the lead's fault 2, hard shapes with no soft light round them): a soft halo under the court line
		floorDecal(r, RZ, HALO_F, 0.085, { Name = "EdgeHalo", Tier = 1, Loop = true, FadeIn = 0.2, FadeOut = 0.05 },
			{ Name = "Halo", Role = "secondary", Texture = HALO, Color = C.hot, Emissive = 2.5, Alpha = 0.6 })
		-- a faint discharge figure under the whole court: the floor is already charged (quiet: the marks must stay the brightest thing)
		floorDecal(r, RZ, LICHT_F, 0.09, { Name = "FloorCharge", Tier = 2, Loop = true, FadeIn = 0.5, FadeOut = 0.05, Spin = { 0, 2, 0 } },
			{ Name = "Figure", Role = "secondary", Texture = LICHT_A, Color = C.amber, Emissive = 2, Alpha = 0.78 })
		canopy(r, 1, true)
		warm(r, Vector3.new(0, CY, 0))
		local edge = Kit.carrier(r, "EdgeRun", CFrame.new(0, 0.35, 0), Vector3.new(RZ * 2 - 0.6, 0.2, RZ * 2 - 0.6))
		E(edge, { Name = "EdgeSparks", Role = "accent", Tier = 2, Loop = true, Texture = DOT,
			Rate = 30, Life = { 0.3, 0.55 }, Size = { { 0, 0.55 }, { 1, 0 } }, Speed = { 3, 7 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Accel = Vector3.new(0, 16, 0),
			Spread = 30, Orientation = "VelocityParallel", Color = { { 0, C.pale }, { 1, C.gold } }, LE = 1, Brightness = 6 })
		E(edge, { Name = "EdgeArcs", Role = "accent", Tier = 2, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Rate = 9, Life = { 0.2, 0.35 }, Size = { { 0, 2.2, 0.5 } }, Speed = 0.01, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Accel = Vector3.new(0, 16, 0),
			Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 6, ZOffset = 0.3 })
		-- the belly light: the storm's own gold on the floor and on whoever stands in the court
		L(Kit.attachment(r.PrimaryPart, "Belly", CFrame.new(0, 16, 0)), { Name = "BellyLight", Tier = 2, Loop = true, Color = C.gold, Range = 30, Peak = 0.55, In = 0.3, Out = 0.05 })
	end

	---------------------------------------------------------------- SEALWAIT (loop, zone, 1.0 .. 4.0): the storm's own ring, waiting at the top
	do
		local r = root("SEALWAIT")
		floorDecal(r, RZ, COURT_F, HGT, { Name = "SealWait", Tier = 1, Loop = true, FadeIn = 0.25, FadeOut = 0.03, Spin = { 0, 8, 0 } },
			{ Name = "Line", Role = "secondary", Texture = COURT, Color = C.hot, Emissive = 3, Alpha = 0.2, Faces = { "Top", "Bottom" } })
	end

	---------------------------------------------------------------- MARK (burst, strike point, 0.70 s): where, how wide, how long
	do
		local r = root("MARK")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.3, 0))
		local sky = Kit.attachment(r.PrimaryPart, "Sky", CFrame.new(0, HGT, 0))
		if keep({ Role = "dark support" }) then
			Kit.mesh(r, "disc_planar", { Name = "MarkShade", Role = "dark support", Tier = 1, Scale = RS, CFrame = CFrame.new(0, 0.15, 0),
				Material = "SmoothPlastic", Color = C.slateD, Alpha = 0.66, Duration = T.fuse, FadeIn = 0.05 })
		end
		floorDecal(r, RS, BAND_F, 0.17, { Name = "MarkBand", Tier = 1, Duration = T.fuse, FadeIn = 0.04 },
			{ Name = "Band", Role = "dark support", Texture = BAND, Color = C.slateD, Alpha = 0.1 })
		-- the charged patch: a discharge figure that creeps out from the centre and brightens toward the strike
		floorDecal(r, RS, LICHT_F, 0.19, { Name = "MarkCharge", Tier = 1, Duration = T.fuse, FadeIn = 0.5, Scale0 = 0.45, Scale1 = 1, Ease = "outCubic", Spin = { 0, 25, 0 } },
			{ Name = "Figure", Role = "secondary", Texture = LICHT_B, Color = C.hot, Emissive = 3.5, Alpha = 0.15 })
		floorDecal(r, RS, RING_F, 0.21, { Name = "MarkEdge", Tier = 1, Duration = T.fuse, FadeIn = 0.02 },
			{ Name = "Line", Role = "primary", Texture = RING, Color = C.hot, Emissive = 4 })
		-- the clock: a ring that grows from the centre and meets the edge on the strike frame
		floorDecal(r, RS, RING_F, 0.24, { Name = "MarkFill", Tier = 1, Duration = T.fuse, Scale0 = 0.04, Scale1 = 1 },
			{ Name = "Line", Role = "primary", Texture = RING, Color = C.pale, Emissive = 2.2 })
		floorDecal(r, RS, RING_F, 0.26, { Name = "MarkInk", Tier = 1, Duration = 0.2, FadeOut = 0.17 },
			{ Name = "Line", Role = "primary", Texture = RING, Color = C.core, Emissive = 4 })
		-- sparks crawling inward along the floor and small arcs standing on the patch
		local patch = Kit.carrier(r, "Patch", CFrame.new(0, 0.35, 0), Vector3.new(RS * 2 - 0.4, 0.2, RS * 2 - 0.4))
		E(patch, { Name = "Crawl", Role = "accent", Tier = 1, Texture = DOT, Delay = 0.03, Duration = T.fuse - 0.15, Rate = 44, Life = { 0.28, 0.42 }, Size = { { 0, 0 }, { 0.3, 0.6 }, { 1, 0.2 } },
			Speed = { 9, 13 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Orientation = "VelocityParallel",
			Color = { { 0, C.gold }, { 1, C.core } }, LE = 1, Brightness = 8 })
		E(patch, { Name = "PatchArcs", Role = "secondary", Tier = 1, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Delay = 0.05, Duration = T.fuse - 0.1, Rate = 14, Life = { 0.16, 0.28 }, Size = { { 0, 2.4, 0.6 } }, Speed = { 1, 3 }, Direction = "Top", Shape = "Box", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 7, ZOffset = 0.4 })
		E(patch, { Name = "PatchDark", Role = "dark support", Tier = 2, Texture = FOG, Flipbook = "4x4", FlipFps = 6, Delay = 0.05, Duration = T.fuse - 0.2, Rate = 9,
			Life = { 0.5, 0.7 }, Size = { { 0, 2 }, { 1, 4 } }, Speed = { 0.5, 1.5 }, Direction = "Top", Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 },
			Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 1, 1 } }, Color = C.slateD, LE = -0.5, Brightness = 2.5, ZOffset = -0.5 })
		-- the plumb line: a live thread from the cloud to the mark (findable above 5-stud cover) and a leader that
		-- falls at a constant speed, with its glow and its dark partner
		B(r.PrimaryPart, sky, floor, { Name = "Thread", Role = "secondary", Tier = 1, Texture = JAGPAIR, TextureMode = "Wrap", TextureLength = 13, TextureSpeed = 3,
			Width = 1.9, Duration = T.fuse, WidthIn = 0.05, FaceCamera = true, Transparency = { { 0, 0.3 }, { 1, 0.5 } }, Color = C.gold, LE = 1, Brightness = 2.2 })
		E(sky, { Name = "LeaderDark", Role = "dark support", Tier = 2, Texture = SPINDLE, Count = 1, Life = T.fuse, Size = 5.5, Speed = HGT / T.fuse, Direction = "Bottom",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 0.5 }, { 1, 0.3 } }, Color = C.slateD, LE = 0, ZOffset = -0.3 })
		E(sky, { Name = "LeaderGlow", Role = "secondary", Tier = 1, Texture = GLOW, Count = 1, Life = T.fuse, Size = { { 0, 2.2 }, { 1, 3.6 } }, Speed = HGT / T.fuse, Direction = "Bottom",
			Transparency = { { 0, 0.5 }, { 1, 0.25 } }, Color = C.hot, LE = 1, Brightness = 2, ZOffset = 0.2 })
		E(sky, { Name = "Leader", Role = "primary", Tier = 1, Texture = SPINDLE, Count = 1, Life = T.fuse, Size = 3.6, Speed = HGT / T.fuse, Direction = "Bottom",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 0.2 }, { 1, 0 } }, Color = { { 0, C.gold }, { 1, C.core } }, LE = 1, Brightness = 6 })
		L(floor, { Name = "MarkLight", Tier = 2, Color = C.gold, Range = 9, Peak = 1.4, In = 0.5, Hold = 0.15, Out = 0.05 })
	end

	---------------------------------------------------------------- STRIKE (burst, strike point): a drawn bolt and what it does to the floor
	do
		local r = root("STRIKE")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.3, 0))
		local foot = Kit.attachment(r.PrimaryPart, "FootAt", CFrame.new(0, 1.6, 0))
		bolt(r, "Bolt", Vector3.new(1.5, CY, -1), Vector3.new(0, 0.1, 0), 8.5, { order = { 1, 3, 2 }, dur = 0.2, haloTier = 1 })
		branch(r, "Branch1", Vector3.new(0.6, 17, -0.3), Vector3.new(5.5, 9, 2), 3.2, 0.01, 1)
		-- round 3 (fault 6): the belly flickers with the strike: a pale heart and an amber skirt of light inside the deck, above the bolt, twice
		local bellyAt = Kit.attachment(r.PrimaryPart, "BellyAt", CFrame.new(1.2, 22.4, -0.8))
		for k, w in ipairs({ { 0, 1 }, { 0.09, 0.8 } }) do
			E(bellyAt, { Name = "BellyFlash" .. k, Role = "secondary", Tier = k, Texture = GLOW, Count = 1, Delay = w[1], Life = { 0.09, 0.13 }, Size = { { 0, 4.5 * w[2] }, { 1, 6.5 * w[2] } }, Speed = 0.01,
				Transparency = { { 0, 0.3 }, { 0.5, 0.55 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.pale } }, LE = 1, Brightness = 1.5, ZOffset = 0.5 })
			E(bellyAt, { Name = "BellySkirt" .. k, Role = "secondary", Tier = 2, Texture = GLOW, Count = 1, Delay = w[1], Life = { 0.16, 0.22 }, Size = { { 0, 8 * w[2] }, { 1, 11 * w[2] } }, Speed = 0.01,
				Transparency = { { 0, 0.55 }, { 0.5, 0.75 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.amber } }, LE = 1, Brightness = 1, ZOffset = 0.3 })
		end
		branch(r, "Branch2", Vector3.new(-0.4, 10, 0.2), Vector3.new(-4.5, 4.5, -2.5), 2.6, 0.04, 2)
		floorDecal(r, RS, RING_F, 0.22, { Name = "HitEdge", Tier = 1, Duration = 0.4, FadeOut = 0.32 },
			{ Name = "Line", Role = "primary", Texture = RING, Color = C.pale, Emissive = 2.2 })
		if keep({ Role = "primary" }) then
			-- the filled footprint: the disc mesh itself, so its edge is the gameplay radius exactly
			Kit.mesh(r, "disc_planar", { Name = "HitDisc", Role = "primary", Tier = 1, Scale = RS, CFrame = CFrame.new(0, 0.19, 0),
				Material = "Neon", Color = C.neon, Alpha = 0.4, Duration = 0.14, FadeOut = 0.11 })
		end
		-- the floor's answer: the discharge figure burns gold for a third of a second, then stays as a dark scorch
		floorDecal(r, RS, LICHT_F, 0.27, { Name = "HitFigure", Tier = 1, Duration = 0.38, FadeOut = 0.32, Scale0 = 0.6, Scale1 = 1, Ease = "outQuint" },
			{ Name = "Figure", Role = "primary", Texture = LICHT_A, Color = C.hot, Emissive = 4 })
		floorDecal(r, RS, LICHT_F, 0.16, { Name = "HitScorch", Tier = 1, Duration = 1.7, FadeIn = 0.03, FadeOut = 1.3 },
			{ Name = "Scorch", Role = "dark support", Texture = LICHT_A, Color = C.slateD, Alpha = 0.12 })
		floorDecal(r, RS, 1, 0.15, { Name = "HitBurn", Tier = 2, Duration = 1.1, FadeIn = 0.03, FadeOut = 0.9 },
			{ Name = "Burn", Role = "dark support", Texture = BURSTRING, Color = C.slateD, Alpha = 0.35 }) -- ARZIE "darker one" (Impact21); clipped by the disc at r 5
		floorDecal(r, RS, 1, 0.25, { Name = "HitRays", Tier = 1, Duration = 0.3, FadeOut = 0.24, Scale0 = 0.5, Scale1 = 1, Ease = "outQuint" },
			{ Name = "Rays", Role = "secondary", Texture = SHARDS, Color = C.hot, Emissive = 5 }) -- LOVE-SKILL "Shockwave2", clipped by the disc at r 5
		-- the flash at the foot: a white-gold starburst for three frames, a soft glow behind it, a dark puff under it
		E(foot, { Name = "FootFlare", Role = "primary", Tier = 1, Texture = FLARE8, Count = 1, Life = 0.1, Size = { { 0, 7.5 }, { 1, 1 } }, Rotation = { -180, 180 }, -- MAINEXP "Flares8" (size 15 -> 0, life 0.1)
			Transparency = { { 0, 0 }, { 1, 0.5 } }, Color = { { 0, C.core }, { 1, C.fill } }, LE = 1, Brightness = 3.6, ZOffset = 1.5 })
		E(foot, { Name = "FootGlow", Role = "secondary", Tier = 1, Texture = GLOW, Count = 1, Life = 0.24, Size = { { 0, 4 }, { 1, 7 } }, -- LOVE-SKILL hit flash, at a third of its size
			Transparency = { { 0, 0.25 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 2, ZOffset = 0.5 })
		E(foot, { Name = "FootDark", Role = "dark support", Tier = 1, Texture = SMOKE4, Flipbook = "4x4", FlipFps = 8, FlipRandomStart = true, Count = 4, Delay = 0.04, Life = { 0.7, 1.1 }, -- LOVE-SKILL smoke, small
			Size = { { 0, 1.6 }, { 0.3, 3.2 }, { 1, 4.6 } }, Speed = { 2, 6 }, Spread = 50, Direction = "Top", Drag = 2, Rotation = { -180, 180 },
			Transparency = { { 0, 0.55 }, { 0.5, 0.72 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.3, Brightness = 3, ZOffset = -0.5 })
		local hub = Kit.carrier(r, "Hub", CFrame.new(0, 0.5, 0), Vector3.new(1.2, 0.3, 1.2))
		E(hub, { Name = "Spikes", Role = "secondary", Tier = 1, Texture = SPIKE, -- LOVE-SKILL "impat": life 0.08-0.165, size to 8.83, drag 12.1, speed 273-477 (cut so that it stops inside r 5)
			Count = 9, Life = { 0.09, 0.17 }, Size = { { 0, 0 }, { 0.38, 2.6 }, { 1, 0 } }, Speed = { 38, 58 }, Drag = 12, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface",
			ShapeInOut = "Outward", Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 5 })
		E(floor, { Name = "DotsDark", Role = "dark support", Tier = 2, Texture = DOT, Count = 8, Life = { 0.4, 0.8 }, Size = { { 0, 1.1 }, { 0.4, 0.5 }, { 1, 0 } },
			Speed = { 16, 30 }, Drag = 9, Spread = 65, Direction = "Top", Accel = Vector3.new(0, -20, 0), Orientation = "VelocityParallel", Color = C.slateD, LE = 0 })
		E(floor, { Name = "Dots", Role = "accent", Tier = 1, Texture = DOT, -- ARZIE dots: speed 40-81, drag 9, life 0.4-1, size 1.5 -> 0 (speed cut to stay inside r 5)
			Count = 16, Life = { 0.4, 0.8 }, Size = { { 0, 0.9 }, { 0.4, 0.45 }, { 1, 0 } }, Speed = { 16, 32 }, Drag = 9, Spread = 65, Direction = "Top",
			Accel = Vector3.new(0, -20, 0), Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 10 })
		E(floor, { Name = "Wisps", Role = "accent", Tier = 2, Texture = WISPS, Flipbook = "4x4", FlipFps = 12, FlipRandomStart = true, Count = 5, Delay = 0.05, Life = { 0.25, 0.45 }, -- VOIDSTORM spark sheet: the charge that did not go to ground
			Size = { { 0, 2.4, 0.6 } }, Speed = { 2, 6 }, Spread = 80, Direction = "Top", Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.4, Brightness = 9, ZOffset = 0.5 })
		E(floor, { Name = "Chips", Role = "dark support", Tier = 2, Texture = CHIPS, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, -- hard triangular chips, slate: the floor answers the bolt
			Count = 8, Life = { 0.35, 0.6 }, Size = { { 0, 1.0 }, { 0.6, 0.8 }, { 1, 0 } }, Speed = { 14, 26 }, Drag = 6, Spread = 28, Direction = "Top", Accel = Vector3.new(0, -60, 0),
			Rotation = { -180, 180 }, RotSpeed = { -260, 260 }, Color = C.slateD, LE = 0 })
		L(foot, { Name = "StrikeLight", Tier = 1, Color = C.gold, Range = 18, Peak = 3, In = 0.015, Hold = 0.04, Out = 0.22 })
	end

	---------------------------------------------------------------- URGE (burst, zone, 3.20 .. 4.40): the last chance
	do
		local r = root("URGE")
		local D = T.verdict - T.urge -- 1.2
		-- the same clock the marks taught, at zone scale: meets the edge on the Verdict frame
		--[[ round 2 (the lead's fault 6: in the player's view the last 0.3 s of the Urge were a flat yellow band: this toothed
			ring, the court's own toothed ring under it and the Seal's above it summed to one fill).  The clock is now a thin
			pale line that still meets the edge on the Verdict frame; the toothed wave turns as it grows (its teeth sweep) and
			dissolves before it reaches the court's ring; the band itself is energy: arcs crawling round it (new every
			frame), and sparks leaping off it, both faster toward the hit. ]]
		-- round 3 (the lead's fault 5: the band was still a broad yellow glow): the clock is an own hairline ring without any glow,
		-- drawn at full strength; the amber trail ring behind it (the ring texture with its own soft glow) is gone
		floorDecal(r, RZ, HAIR_F, 0.17, { Name = "FillLine", Tier = 1, Duration = D, Scale0 = 0.02, Scale1 = 1 },
			{ Name = "Line", Role = "primary", Texture = HAIR, Color = C.core, Emissive = 3 })
		floorDecal(r, RZ, COURT_F, 0.16, { Name = "Fill", Tier = 1, Duration = D, Scale0 = 0.02, Scale1 = 1, FadeOut = 0.42, Spin = { 0, 70, 0 } },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.fill, Emissive = 2.4, Alpha = 0.2 })
		local band = Kit.attachment(r.PrimaryPart, "Band", CFrame.new(0, 0.3, 0))
		local bandRun = Kit.carrier(r, "BandRun", CFrame.new(0, 0.35, 0), Vector3.new(RZ * 2 - 2.6, 0.2, RZ * 2 - 2.6))
		for k, w in ipairs({ { 0, 0.45, 6 }, { 0.45, 0.4, 10 }, { 0.85, D - 0.85, 16 } }) do
			-- the ring of arcs is drawn at 0.60 of the sprite: size 17.6 / 0.60 lays it on r 17.6, so its arcs stay between r 15.8 and r 19.9
			E(band, { Name = "BandArcs" .. k, Role = "primary", Tier = 1, Texture = ARCRING, Flipbook = "4x4", FlipMode = "Random", FlipFps = 18, FlipRandomStart = true,
				Delay = w[1], Duration = w[2], Rate = w[3], Life = { 0.1, 0.18 }, Size = { { 0, 17.6 / ARCRING_F } }, Speed = 0.01, Direction = "Top", Orientation = "VelocityPerpendicular",
				Rotation = { -180, 180 }, Transparency = { { 0, 0.15 }, { 0.6, 0.4 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 1, Brightness = 1.3, ZOffset = 0.4 }) -- (Br 5 .. 7 summed the sheet's soft glow into a white band: d6c07_urge.jpg)
			E(bandRun, { Name = "BandSparks" .. k, Role = "accent", Tier = k == 3 and 1 or 2, Texture = DOT, Delay = w[1], Duration = w[2], Rate = w[3] * 4, Life = { 0.25, 0.45 },
				Size = { { 0, 0.75 }, { 1, 0 } }, Speed = { 6, 15 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward", Accel = Vector3.new(0, -26, 0),
				Spread = 35, Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 8 })
		end
		if keep({ Role = "dark support" }) then
			Kit.mesh(r, "disc_planar", { Name = "ShadeDeep", Role = "dark support", Tier = 1, Scale = RZ, CFrame = CFrame.new(0, 0.05, 0),
				Material = "SmoothPlastic", Color = C.slateD, Alpha = 0.7, Duration = D, FadeIn = 1.0 })
		end
		-- the whole floor charges: the figure of the court brightens toward the hit
		floorDecal(r, RZ, LICHT_F, 0.11, { Name = "ChargeUp", Tier = 1, Duration = D, FadeIn = 1.05, Scale0 = 0.8, Scale1 = 1, Spin = { 0, 6, 0 } },
			{ Name = "Figure", Role = "secondary", Texture = LICHT_B, Color = C.hot, Emissive = 3, Alpha = 0.35 })
		-- the storm closes in: sheet flashes come faster, leaders start down from the belly and stop above head height
		local inner = Kit.carrier(r, "Inner", CFrame.new(0, CY - 1, 0), Vector3.new(28, 2, 28))
		for k, w in ipairs({ { 0, 0.3, 6 }, { 0.3, 0.3, 12 }, { 0.6, 0.2, 22 } }) do
			E(inner, { Name = "Sheet" .. k, Role = "secondary", Tier = 1, Texture = GLOW, Delay = w[1], Duration = w[2], Rate = w[3], Life = { 0.1, 0.2 }, Size = { { 0, 8 }, { 1, 13 } },
				Speed = 0.01, Direction = "Top", Shape = "Box", ShapeStyle = "Volume", Transparency = { { 0, 0.35 }, { 0.5, 0.55 }, { 1, 1 } },
				Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 1.8, ZOffset = -3 })
			E(inner, { Name = "Feelers" .. k, Role = "accent", Tier = 2, Texture = PETIR, Flipbook = "4x4", FlipMode = "Random", FlipFps = 14, FlipRandomStart = true,
				Delay = w[1], Duration = w[2], Rate = w[3] * 0.9, Life = { 0.1, 0.2 }, Size = { { 0, 9, 2 } }, Speed = { 6, 14 }, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
				Rotation = { -180, 180 }, Transparency = { { 0, 0.05 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.6, Brightness = 5.5, ZOffset = 2 })
		end
		-- light falling along the rim, faster and denser (ends before the hush at 4.0)
		local rim = Kit.carrier(r, "RainRim", CFrame.new(0, HGT, 0), Vector3.new(RZ * 2 - 1, 0.5, RZ * 2 - 1))
		for k, w in ipairs({ { 0, 0.3, 30 }, { 0.3, 0.45, 70 } }) do
			E(rim, { Name = "RimRain" .. k, Role = "secondary", Tier = 2, Texture = SPINDLE, Delay = w[1], Duration = w[2], Rate = w[3], -- CARNAGE falling streaks (accel 288 / 480 there)
				Life = 0.35, Size = { { 0, 0.9 }, { 1, 1.8 } }, Speed = 0.05, Accel = Vector3.new(0, -2 * HGT / (0.35 * 0.35), 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Inward",
				Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 0.7 }, { 1, 0.25 } }, Color = { { 0, C.hot }, { 1, C.pale } }, LE = 1, Brightness = 2.6 })
		end
		L(Kit.attachment(r.PrimaryPart, "LightAt", CFrame.new(0, 14, 0)), { Name = "UrgeLight", Tier = 2, Color = C.gold, Range = 34, Peak = 1.3, In = 0.75, Hold = 0.05, Out = 0.05 })
	end

	---------------------------------------------------------------- SEAL (loop, zone, 4.00 .. 4.40): the underside of the storm comes down
	-- Built at the template's origin; the runtime moves the whole instance down the cylinder on the cast clock
	-- (Cast:_step), so it lands on the Verdict frame at any playback speed and after a late start.  Thin and ragged:
	-- a ring line, a soft dark sheet with holes, arcs that hang under it and streaks it leaves behind in the air.
	do
		local r = root("SEAL")
		floorDecal(r, RZ, COURT_F, 0, { Name = "SealRing", Tier = 1, Loop = true, FadeIn = 0.02, FadeOut = 0.02, Spin = { 0, 40, 0 } },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.hot, Emissive = 4, Faces = { "Top", "Bottom" } })
		floorDecal(r, RZ, LICHT_F, 0, { Name = "SealFigure", Tier = 1, Loop = true, FadeIn = 0.05, FadeOut = 0.02, CFrame = CFrame.new(0, 0.1, 0), Spin = { 0, -60, 0 } },
			{ Name = "Figure", Role = "primary", Texture = LICHT_B, Color = C.fill, Emissive = 3, Alpha = 0.1, Faces = { "Top", "Bottom" } })
		if keep({ Role = "dark support" }) then
			Kit.mesh(r, "disc_planar", { Name = "SealSheet", Role = "dark support", Tier = 1, Loop = true, Scale = RZ, CFrame = CFrame.new(0, 0.3, 0),
				Material = "SmoothPlastic", Color = C.slateD, Alpha = 0.7, FadeIn = 0.05, FadeOut = 0.02 })
		end
		local sheet = Kit.carrier(r, "Sheet", CFrame.new(0, 0.5, 0), Vector3.new(RZ * 1.7, 0.4, RZ * 1.7))
		E(sheet, { Name = "Tail", Role = "secondary", Tier = 1, Loop = true, Texture = SPINDLE, -- left behind in the air as the sheet falls: the streaks ARE the fall
			Rate = 90, Life = { 0.16, 0.24 }, Size = { { 0, 2.2 }, { 1, 4 } }, Speed = { 3, 8 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume",
			Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 1, Brightness = 3.5 })
		E(sheet, { Name = "TailCloud", Role = "dark support", Tier = 2, Loop = true, Texture = CLOUD,
			Rate = 40, Life = { 0.25, 0.4 }, Size = { { 0, 4 }, { 1, 6.5 } }, Speed = { 1, 3 }, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", Rotation = { -180, 180 },
			Transparency = { { 0, 0.55 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.7, Brightness = 3.5, ZOffset = -0.5 })
		E(sheet, { Name = "SealArcs", Role = "accent", Tier = 1, Loop = true, Locked = true, Texture = ARCS8, Flipbook = "8x8", FlipMode = "Random", FlipFps = 20, FlipRandomStart = true, -- LOVE-SKILL arc frames, lying in the sheet
			Rate = 40, Life = { 0.08, 0.16 }, Size = { { 0, 7, 2 } }, Speed = 0.01, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", Orientation = "VelocityPerpendicular",
			Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 1, 0.6 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.7, Brightness = 5, ZOffset = 0.4 })
	end

	---------------------------------------------------------------- VERDICT (burst, zone, 4.40): the sky comes down inside the ring
	do
		local r = root("VERDICT")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.3, 0))
		local heart = Kit.attachment(r.PrimaryPart, "Heart", CFrame.new(0, 3.5, 0))
		if keep({ Role = "primary" }) then
			-- the hit volume's footprint: the disc mesh at Scale RZ, so the gold stops on the gameplay edge exactly
			Kit.mesh(r, "disc_planar", { Name = "Disc", Role = "primary", Tier = 1, Scale = RZ, CFrame = CFrame.new(0, 0.2, 0),
				Material = "Neon", Color = C.neon, Alpha = 0.5, Duration = 0.16, FadeOut = 0.12 })
		end
		-- the floor: the discharge figure of the whole court burns gold, then stays as a slate scorch for two seconds
		floorDecal(r, RZ, LICHT_F, 0.29, { Name = "Figure", Tier = 1, Duration = 0.55, FadeOut = 0.45, Scale0 = 0.5, Scale1 = 1, Ease = "outQuint" },
			{ Name = "Figure", Role = "primary", Texture = LICHT_A, Color = C.hot, Emissive = 4 })
		floorDecal(r, RZ * 0.6, LICHT_F, 0.31, { Name = "FigureCore", Tier = 1, Duration = 0.3, FadeOut = 0.24, Scale0 = 0.4, Scale1 = 1, Ease = "outQuint", CFrame = CFrame.new(0, 0.31, 0) * CFrame.Angles(0, 1.3, 0) },
			{ Name = "Figure", Role = "primary", Texture = LICHT_B, Color = C.fill, Emissive = 3 })
		floorDecal(r, RZ, LICHT_F, 0.13, { Name = "ScorchFigure", Tier = 1, Duration = 2.6, FadeIn = 0.04, FadeOut = 1.9 },
			{ Name = "Scorch", Role = "dark support", Texture = LICHT_A, Color = C.slateD, Alpha = 0.08 })
		floorDecal(r, RZ, 1, 0.14, { Name = "Scorch", Tier = 1, Duration = 2.2, FadeIn = 0.03, FadeOut = 1.7 },
			{ Name = "Scorch", Role = "dark support", Texture = BURSTRING, Color = C.slateD, Alpha = 0.45 }) -- the court stays burnt (dark = spent, not gold = live)
		floorDecal(r, RZ, 1, 0.26, { Name = "Rays", Tier = 1, Duration = 0.45, FadeOut = 0.36, Scale0 = 0.55, Scale1 = 1, Ease = "outQuint" },
			{ Name = "Rays", Role = "secondary", Texture = SHARDS, Color = C.hot, Emissive = 5 })
		floorDecal(r, RZ, COURT_F, 0.28, { Name = "EdgeFlash", Tier = 1, Duration = 0.34, FadeOut = 0.28 },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.fill, Emissive = 3.5 })
		floorDecal(r, RZ, HALO_F, 0.27, { Name = "EdgeHalo", Tier = 1, Duration = 0.5, FadeOut = 0.4 },
			{ Name = "Halo", Role = "secondary", Texture = HALO, Color = C.fill, Emissive = 4, Alpha = 0.15 }) -- round 2: the hit's ring ends in soft light, not on a cut edge
		-- the wave: a crisp band that runs from the centre to the edge in 0.12 s and stops there (to the edge and no further)
		floorDecal(r, RZ, BAND_F, 0.3, { Name = "Shock", Tier = 1, Duration = 0.22, FadeOut = 0.1, Scale0 = 0.3, Scale1 = 1, Ease = "outQuint" },
			{ Name = "Band", Role = "primary", Texture = BAND, Color = C.pale, Emissive = 2.2 })

		-- the sky coming down: one trunk into the centre and a dozen bolts at uneven places inside the ring, all of them
		-- leaning together into the heart of the cell, the first frames staggered over 0.12 s
		--[[ round 2 (the lead's fault 1: "every bolt is the same lemon-gold line of the same weight").  The bolts are graded:
			the trunk is the hottest and thickest thing (white through its whole length, a white column inside it and a
			soft pale aura round it); the side bolts are gold (the strip's white core is tinted) and turn white only at
			their feet; three grades of width, tint, brightness and length of life; every bolt cools through gold to amber. ]]
		local COOL = { { 0, C.gold }, { 1, C.hot } }
		local a0 = bolt(r, "Trunk", Vector3.new(1.5, CY + 3, -1), Vector3.new(0, 0.1, 0), 22, { order = { 2, 1, 3 }, dur = 0.36, haloTier = 1, halo = false, bright = 1.35,
			cool = { { 0, C.pale }, { 1, C.fill } }, coolT = 0.42, haloW = 0.7, haloT = { { 0, 0.8 }, { 0.5, 0.7 }, { 1, 0.6 } } }) -- (halo 1.1 wide was a slab across the frame of a player inside the zone: d6c13_inside.jpg)
		local trunkFoot = Kit.attachment(r.PrimaryPart, "TrunkFoot2", CFrame.new(0, 0.1, 0))
		B(r.PrimaryPart, a0, trunkFoot, { Name = "TrunkCore", Role = "primary", Tier = 1, Texture = SPINDLE, TextureMode = "Stretch", TextureLength = 1,
			Width = 9, Duration = 0.2, WidthIn = 0.008, WidthOut = 0.13, FaceCamera = true, Segments = 1, Transparency = { { 0, 0.3 }, { 0.5, 0.05 }, { 1, 0 } },
			Color = C.white, LE = 1, Brightness = 4, ZOffset = 0.8 }) -- the white-hot column inside the trunk: held, then narrowing
		branch(r, "TrunkBranch1", Vector3.new(0.9, 20, -0.5), Vector3.new(8, 10, 3.5), 5, 0.01, 1)
		branch(r, "TrunkBranch2", Vector3.new(0.5, 12, -0.3), Vector3.new(-6.5, 4.5, -4), 4, 0.05, 1)
		branch(r, "TrunkBranch3", Vector3.new(1.2, 26, -0.8), Vector3.new(-7, 18, 5), 4.5, 0.09, 2)
		local GRADE = { -- tint of the strokes (top .. foot), brightness, life
			{ color = { { 0, C.pale }, { 0.72, C.pale }, { 1, C.white } }, bright = 1.2, dur = 0.28, flash = C.pale },
			{ color = { { 0, C.fill }, { 0.8, C.fill }, { 1, C.white } }, bright = 1.05, dur = 0.22, flash = C.fill },
			{ color = { { 0, C.gold }, { 0.85, C.fill }, { 1, C.core } }, bright = 0.9, dur = 0.17, flash = false },
		}
		local SIDE = { -- x, z, width, delay, strip order, tier, grade
			-- round 3 (fault 2): the delays are now one bolt every 0.02 s or so from 0 to 0.22 s (they were bunched: four in
			-- the first 0.03 s), so the feet flash one after another round the court
			{ -12.5, 5.5, 10, 0.00, { 2, 4, 1 }, 1, 1 }, { 8.5, 12, 5.5, 0.04, { 3, 1, 4 }, 1, 2 }, { 15, -6, 8.5, 0.02, { 4, 2, 3 }, 1, 1 }, { -5, -15.5, 4.5, 0.07, { 1, 3, 2 }, 1, 3 },
			{ 4, 6.5, 7, 0.12, { 3, 4, 1 }, 1, 2 }, { -9.5, -5, 3.8, 0.05, { 4, 1, 2 }, 1, 3 }, { 11, 2, 4.2, 0.17, { 2, 3, 4 }, 2, 3 }, { -16, -4, 6.5, 0.11, { 1, 4, 3 }, 2, 2 },
			{ -2, 14, 9, 0.19, { 4, 3, 1 }, 2, 1 }, { 6, -11, 5, 0.09, { 2, 1, 4 }, 2, 2 }, { -7, 9.5, 3.5, 0.22, { 3, 2, 1 }, 3, 3 }, { 16.5, 7, 4, 0.15, { 1, 2, 3 }, 3, 3 },
		}
		for i, s in ipairs(SIDE) do
			local g = GRADE[s[7]]
			bolt(r, "Sky" .. i, Vector3.new(s[1] * 0.5, CY + (i % 3), s[2] * 0.5), Vector3.new(s[1], 0.1, s[2]), s[3], { order = s[5], delay = s[4], tier = s[6], dur = g.dur, shade = i % 2 == 1, halo = false, haloTier = math.max(2, s[6]),
				color = g.color, cool = COOL, bright = g.bright, flash = g.flash, haloW = 0.9, haloT = { { 0, 0.9 }, { 0.6, 0.8 }, { 1, 0.68 } } })
			-- each foot: white where the bolt lands (a flare and a soft glow), and a few sparks, so the floor is hit in a dozen places
			local f = Kit.attachment(r.PrimaryPart, "SkyFoot" .. i, CFrame.new(s[1], 1.2, s[2]))
			E(f, { Name = "FootFlare" .. i, Role = "secondary", Tier = s[6], Texture = FLARE8, Count = 1, Delay = s[4], Life = 0.09, Size = { { 0, s[3] * 0.8 }, { 1, 0.8 } }, Rotation = { -180, 180 },
				Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 0.6 } }, Color = { { 0, C.white }, { 0.5, C.core }, { 1, C.fill } }, LE = 1, Brightness = 3.5, ZOffset = 1.5 })
			-- round 3 (fault 2): each foot is its own brief event: a drawn spiky burst that opens into a ring (0.18 s of the book)
			-- and a jagged star two frames later
			E(f, { Name = "FootPop" .. i, Role = "secondary", Tier = s[6], Texture = SPIKYA, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Delay = s[4], Life = 0.24,
				Size = { { 0, s[3] * 0.4 }, { 1, s[3] * 0.85 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } },
				Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 0.8, Brightness = 4, ZOffset = 1.8 })
			E(f, { Name = "FootJag" .. i, Role = "accent", Tier = math.max(2, s[6]), Texture = JAGSTAR, Flipbook = "2x2", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, Count = 1, Delay = s[4] + 0.03,
				Life = 0.07, Size = { { 0, s[3] * 0.9 }, { 1, s[3] * 0.35 } }, Rotation = { -20, 20 }, Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } },
				Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 5, ZOffset = 2.2 })
			E(f, { Name = "FootGlow" .. i, Role = "secondary", Tier = math.max(2, s[6]), Texture = GLOW, Count = 1, Delay = s[4], Life = { 0.26, 0.34 }, Size = { { 0, s[3] * 0.45 }, { 1, s[3] * 0.8 } },
				Transparency = { { 0, 0.3 }, { 0.4, 0.55 }, { 1, 1 } }, Color = { { 0, C.pale }, { 0.4, C.fill }, { 1, C.neon } }, LE = 1, Brightness = 1.6, ZOffset = 0.8 }) -- soft light at the foot
			E(f, { Name = "FootDots" .. i, Role = "accent", Tier = math.max(2, s[6]), Texture = DOT, Count = 6, Delay = s[4], Life = { 0.35, 0.7 }, Size = { { 0, 0.9 }, { 0.4, 0.45 }, { 1, 0 } },
				Speed = { 18, 36 }, Drag = 8, Spread = 60, Direction = "Top", Accel = Vector3.new(0, -24, 0), Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 10 })
		end

		--[[ round 2, the heart (the lead's fault 1: white-hot area 2.8 % against LOVE-SKILL's 13.8 %; the heart lived 0.11-0.14 s).
			LOVE-SKILL's own heart, measured in the place: five soft glows of size 29 at Brightness 15 for 0.2 s, thirty floor rays
			of size 76 for 0.15 s, a lens ring of size 21 and a streak of size 73.  Ours keeps the brief's limits (no
			full-screen white, the white inside the court, the ground readable at 4.65): a white core with a falloff, white
			-> pale gold -> amber, held for about 0.2 s and then cooling, with rays in the first 0.1 s. ]]
		local hot = Kit.attachment(r.PrimaryPart, "Hot", CFrame.new(0, 4.5, 0))
		E(floor, { Name = "RaysFloor", Role = "secondary", Tier = 1, Texture = RAY, Count = 18, Life = { 0.09, 0.15 }, Size = { { 0, 8 }, { 1, 22 } }, Speed = 0.01, Direction = "Top", -- LOVE-SKILL floor rays (x30, size 76, life 0.15); drawn to 0.87: they end at r 19
			Orientation = "VelocityPerpendicular", Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.6, 0.25 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 3, ZOffset = 0.7 })
		--[[ round 3 (the lead's fault 1: "the heart is a soft white blob with nothing inside it").  The heart keeps its size and
			its white; in front of the white glow now sits a drawn body from the place's own explosion books: MAINEXP's faceted
			fireball (it holds as a ball for 0.13 s, then tears into curls) tinted so that the book's own shading runs white ->
			gold -> amber, a second ball with curls behind it, a spiky drawn edge that opens into a ring, and streaks that are
			born inside the body and leave it. ]]
		E(hot, { Name = "HeartStreaks", Role = "secondary", Tier = 1, Texture = WSTREAK, Flipbook = "4x4", FlipMode = "OneShot", Count = 9, Life = { 0.3, 0.5 },
			Size = { { 0, 0 }, { 0.2, 5.5, 1.5 }, { 0.7, 7.5, 2 }, { 1, 8 } }, Speed = { 100, 215 }, Drag = 11.5, Spread = 180, Shape = "Sphere", Orientation = "VelocityParallel",
			Transparency = { { 0, 0 }, { 0.6, 0.15 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 0.8, Brightness = 5, ZOffset = 3.2 })
		--[[ round 3 (the lead's fault 2: "the first 0.25 s is one held picture, the references' is many brief events").  The
			heart stays; round and above it, over the darker parts of the frame, separate shapes of two to six frames are
			staggered through the first 0.25 s: three bursts of jagged spikes thrown far beyond the heart (LOVE-SKILL's own
			recipe: speed 300-480, drag 12, life about 0.1 s; tips reach about 28 studs from the heart), long thin rays in two
			beats (to 38 studs), a dense starburst that re-flashes twice, jagged stars popping over the court's outer half,
			beyond the rim and against the slate cloud, drawn debris and shards thrown past the rim. ]]
		local jagAt = Kit.attachment(r.PrimaryPart, "JagAt", CFrame.new(0, 5.5, 0))
		for k, w in ipairs({ { 0.00, 14, 1 }, { 0.07, 11, 1 }, { 0.14, 9, 2 } }) do
			E(jagAt, { Name = "JagBurst" .. k, Role = "secondary", Tier = w[3], Texture = SPIKE, Count = w[2], Delay = w[1], -- (the bat-wing sheet JAGBAT read as white cotton blobs in daylight, d6d03_f2_zoom.jpg)
				Life = { 0.08, 0.15 }, Size = { { 0, 0 }, { 0.38, 6.5, 1.5 }, { 1, 0 } }, Speed = { 280, 470 }, Drag = 12, Spread = 105, Direction = "Top", Orientation = "VelocityParallel",
				Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.gold } }, LE = 1, Brightness = 3, ZOffset = 2.5 })
		end
		for k, w in ipairs({ { 30, 3, 0.03, 5.8 }, { 38, 8, 0.06, 7.4 }, { 34, 22, 0.02, 7 }, { 46, 13, 0.05, 6.5 }, { 24, 14, 0.09, 6 }, { 42, 4, 0.12, 6 } }) do -- rim circle (diameter), height, first star, size
			local pop = Kit.carrier(r, "Pop" .. k, CFrame.new(0, w[2], 0), Vector3.new(w[1], 0.4, w[1]))
			E(pop, { Name = "PopStars" .. k, Role = "accent", Tier = k <= 2 and 1 or 2, Texture = JAGSTAR, Flipbook = "2x2", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true,
				Delay = w[3], Duration = 0.24, Rate = 46, Life = { 0.06, 0.1 }, Size = { { 0, 0 }, { 0.3, w[4], 1.2 }, { 1, 0 } }, Speed = { 2, 14 }, Direction = "Top",
				Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -25, 25 }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 7, ZOffset = 2 })
		end
		local thrown = Kit.carrier(r, "Thrown", CFrame.new(0, 0.8, 0), Vector3.new(18, 0.3, 18))
		E(thrown, { Name = "DebrisOut", Role = "dark support", Tier = 1, Texture = BLOBS16, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, Count = 22, -- drawn blobs of sixteen shapes, slate (spent)
			Life = { 0.45, 0.75 }, Size = { { 0, 1.7, 0.5 }, { 0.7, 1.3, 0.4 }, { 1, 0 } }, Speed = { 62, 112 }, Drag = 3, Spread = 68, Direction = "Top", Shape = "Box",
			Accel = Vector3.new(0, -90, 0), Rotation = { -180, 180 }, RotSpeed = { -260, 260 }, Color = { { 0, C.slateD }, { 1, C.slate } }, LE = 0, ZOffset = 0.5 })
		E(thrown, { Name = "DebrisHot", Role = "accent", Tier = 2, Texture = BLOBS16, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, Count = 12,
			Life = { 0.35, 0.6 }, Size = { { 0, 1.4, 0.4 }, { 0.7, 1.0, 0.3 }, { 1, 0 } }, Speed = { 70, 120 }, Drag = 3, Spread = 68, Direction = "Top", Shape = "Box",
			Accel = Vector3.new(0, -90, 0), Rotation = { -180, 180 }, RotSpeed = { -260, 260 }, Color = { { 0, C.core }, { 0.4, C.gold }, { 1, C.amber } }, LE = 0.7, Brightness = 3, ZOffset = 0.6 })
		-- soft light (the lead's fault 2): a gold volume behind the bolt cluster and a pool on the floor that falls off past the hard edge
		E(floor, { Name = "FloorStar", Role = "secondary", Tier = 1, Texture = IMPSTAR, Count = 1, Life = 0.14, Size = { { 0, 9 }, { 1, RZ * 0.95 } }, Speed = 0.01, Direction = "Top", -- LOVE-SKILL "Impact ring" (size 29.4, life 0.04-0.14)
			Orientation = "VelocityPerpendicular", Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 1, 0.7 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 2.4, ZOffset = 0.6 })
		E(floor, { Name = "SoftWave", Role = "secondary", Tier = 2, Texture = SOFTRING, Count = 1, Life = 0.2, Size = { { 0, 5 }, { 0.5, RZ * 0.86 }, { 1, RZ * 0.98 } }, Speed = 0.01, Direction = "Top", -- reference shockwave (size 21, life 0.06-0.12)
			Orientation = "VelocityPerpendicular", Transparency = { { 0, 0.1 }, { 0.6, 0.4 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 2.5, ZOffset = 0.5 })
		--[[ round 3 (the lead's fault 3: "from inside the zone the frame is white").  The heart's big soft layers (the glows, the
			drawn body, the long rays, the cluster glow, the floor pool, the bolts' halos) live in their own template, in two
			versions.  The runtime picks one on the Verdict frame from the local camera's distance to the heart (Fx.INSIDE):
			VHEART for a camera outside (the picture the pair shots measure), VHEARTIN for a camera inside the court: the same
			layers at about 0.6 of the size, shorter and more transparent, without the halos, the far rays and the cluster
			glow, and drawn behind the characters instead of in front of them. ]]
		local function soft(R: Model, inside: boolean)
			local r = R
			local k = inside and 0.6 or 1
			local hot = Kit.attachment(r.PrimaryPart, "Hot", CFrame.new(0, 4.5, 0))
			local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.3, 0))
			if inside then
				E(hot, { Name = "CoreWhite", Role = "primary", Tier = 1, Texture = GLOW, Count = 2, Life = { 0.14, 0.18 }, Size = { { 0, 4 }, { 0.12, 6 }, { 1, 7 } },
					Transparency = { { 0, 0.15 }, { 0.4, 0.35 }, { 1, 1 } }, Color = { { 0, C.white }, { 0.5, C.white }, { 1, C.pale } }, LE = 1, Brightness = 3, ZOffset = 0.5 })
				E(hot, { Name = "CoreGold", Role = "primary", Tier = 1, Texture = BIGGLOW, Count = 1, Life = 0.22, Size = { { 0, 6 }, { 0.2, 11 }, { 1, 13 } }, -- VOIDSTORM centre glow (size 0 -> 60, life 0.29-0.5), kept inside the court
					Transparency = { { 0, 0.45 }, { 0.5, 0.75 }, { 1, 1 } }, Color = { { 0, C.pale }, { 0.35, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 2.2, ZOffset = 0 })
				E(hot, { Name = "CoreFlare", Role = "primary", Tier = 1, Texture = FLARE8, Count = 1, Life = 0.12, Size = { { 0, 11 }, { 1, 2 } }, Rotation = { -180, 180 }, -- MAINEXP "Flares8" (LE 1, size 15 -> 0, life 0.1)
					Transparency = { { 0, 0.2 }, { 0.6, 0.4 }, { 1, 0.8 } }, Color = { { 0, C.white }, { 0.4, C.core }, { 1, C.fill } }, LE = 1, Brightness = 6, ZOffset = 1 })
				E(hot, { Name = "RaysAir", Role = "secondary", Tier = 1, Texture = RAY, Count = 7, Life = { 0.08, 0.13 }, Size = { { 0, 5 }, { 1, 13 } }, Rotation = { -180, 180 }, -- rays in the air round the heart, three frames
					Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.pale } }, LE = 1, Brightness = 5, ZOffset = 0.8 })
				E(hot, { Name = "HeartBody", Role = "primary", Tier = 1, Texture = FIREB, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.4,
					Size = { { 0, 3.4 }, { 0.12, 5.9 }, { 1, 7.8 } }, Rotation = { -180, 180 }, RotSpeed = { -25, 25 },
					Transparency = { { 0, 0 }, { 0.55, 0.05 }, { 0.8, 0.45 }, { 1, 1 } }, Color = { { 0, "#ff9a2e" }, { 0.5, "#ff8c1f" }, { 1, "#e87c0c" } }, LE = 0.15, Brightness = 9, ZOffset = 1.4 }) -- (d6d01: at Brightness 3.2 with a pale tint the book's grey shading came out olive; MAINEXP's own recipe is a deep tint at Brightness 15, so that only the creases stay under white)
				E(hot, { Name = "HeartCurls", Role = "primary", Tier = 1, Texture = FIREC, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.46,
					Size = { { 0, 3.7 }, { 0.12, 6.8 }, { 1, 9.6 } }, Rotation = { -180, 180 }, RotSpeed = { -20, 20 },
					Transparency = { { 0, 0.05 }, { 0.5, 0.1 }, { 0.8, 0.5 }, { 1, 1 } }, Color = { { 0, "#ffa836" }, { 0.5, "#ff9420" }, { 1, "#e88408" } }, LE = 0.2, Brightness = 7.5, ZOffset = 1.1 })
				E(hot, { Name = "HeartEdge", Role = "secondary", Tier = 1, Texture = STARHOLE, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.44, -- content in the first six frames: 0.16 s
					Size = { { 0, 5 }, { 0.36, 11.5 }, { 1, 12 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.3, 0.15 }, { 0.4, 0.6 }, { 1, 1 } },
					Color = { { 0, "#ffb648" }, { 0.3, "#ffa52e" }, { 1, C.hot } }, LE = 0.4, Brightness = 5.5, ZOffset = 1.6 })
				E(floor, { Name = "Pool", Role = "secondary", Tier = 1, Texture = BIGGLOW, Count = 1, Life = 0.3, Size = { { 0, 26 }, { 0.3, 40 }, { 1, 42 } }, Speed = 0.01, Direction = "Top", -- drawn to 0.6: the light ends softly near r 24
					Orientation = "VelocityPerpendicular", Transparency = { { 0, 0.6 }, { 0.5, 0.8 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.neon } }, LE = 1, Brightness = 1.3, ZOffset = 0.2 })
				return
			end
			E(hot, { Name = "CoreWhite", Role = "primary", Tier = 1, Texture = GLOW, Count = 3, Life = { 0.22, 0.26 }, Size = { { 0, 8 }, { 0.12, 12 }, { 1, 13 } },
				Transparency = { { 0, 0 }, { 0.42, 0.1 }, { 0.75, 0.55 }, { 1, 1 } }, Color = { { 0, C.white }, { 0.5, C.white }, { 1, C.pale } }, LE = 1, Brightness = 3, ZOffset = 2.5 })
			E(hot, { Name = "CoreGold", Role = "primary", Tier = 1, Texture = BIGGLOW, Count = 2, Life = 0.32, Size = { { 0, 10 }, { 0.2, 22 }, { 1, 26 } }, -- VOIDSTORM centre glow (size 0 -> 60, life 0.29-0.5), kept inside the court
				Transparency = { { 0, 0.1 }, { 0.3, 0.45 }, { 0.6, 0.8 }, { 1, 1 } }, Color = { { 0, C.pale }, { 0.35, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 2.2, ZOffset = 1.5 })
			E(hot, { Name = "CoreAmber", Role = "secondary", Tier = 1, Texture = BIGGLOW, Count = 2, Life = 0.45, Size = { { 0, 16 }, { 0.3, 30 }, { 1, 35 } }, -- the amber edge of the falloff, behind everything
				Transparency = { { 0, 0.5 }, { 0.4, 0.72 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.neon } }, LE = 1, Brightness = 1, ZOffset = -3 })
			E(hot, { Name = "CoreFlare", Role = "primary", Tier = 1, Texture = FLARE8, Count = 1, Life = 0.18, Size = { { 0, 21 }, { 1, 2 } }, Rotation = { -180, 180 }, -- MAINEXP "Flares8" (LE 1, size 15 -> 0, life 0.1)
				Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 0.7 } }, Color = { { 0, C.white }, { 0.4, C.core }, { 1, C.fill } }, LE = 1, Brightness = 6, ZOffset = 3 })
			E(hot, { Name = "LensRing", Role = "secondary", Tier = 2, Texture = LENS, Count = 1, Life = 0.14, Size = { { 0, 7 }, { 1, 17 } }, Rotation = { -180, 180 }, -- LOVE-SKILL lens ring (x8, size 21, life 0.08-0.14, Br 15)
				Transparency = { { 0, 0.1 }, { 0.5, 0.3 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.pale } }, LE = 1, Brightness = 4, ZOffset = 3.2 })
			E(hot, { Name = "RaysAir", Role = "secondary", Tier = 1, Texture = RAY, Count = 14, Life = { 0.08, 0.13 }, Size = { { 0, 8 }, { 1, 22 } }, Rotation = { -180, 180 }, -- rays in the air round the heart, three frames
				Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.pale } }, LE = 1, Brightness = 5, ZOffset = 2.8 })
			E(hot, { Name = "HeartBody", Role = "primary", Tier = 1, Texture = FIREB, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.4,
				Size = { { 0, 5.5 }, { 0.12, 9.5 }, { 1, 12.5 } }, Rotation = { -180, 180 }, RotSpeed = { -25, 25 },
				Transparency = { { 0, 0 }, { 0.55, 0.05 }, { 0.8, 0.45 }, { 1, 1 } }, Color = { { 0, "#ff9a2e" }, { 0.5, "#ff8c1f" }, { 1, "#e87c0c" } }, LE = 0.15, Brightness = 13, ZOffset = 3.4 }) -- (d6d01: at Brightness 3.2 with a pale tint the book's grey shading came out olive; MAINEXP's own recipe is a deep tint at Brightness 15, so that only the creases stay under white)
			E(hot, { Name = "HeartCurls", Role = "primary", Tier = 1, Texture = FIREC, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.46,
				Size = { { 0, 6 }, { 0.12, 11 }, { 1, 15.5 } }, Rotation = { -180, 180 }, RotSpeed = { -20, 20 },
				Transparency = { { 0, 0.05 }, { 0.5, 0.1 }, { 0.8, 0.5 }, { 1, 1 } }, Color = { { 0, "#ffa836" }, { 0.5, "#ff9420" }, { 1, "#e88408" } }, LE = 0.2, Brightness = 11, ZOffset = 3.1 })
			E(hot, { Name = "HeartEdge", Role = "secondary", Tier = 1, Texture = STARHOLE, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Life = 0.44, -- content in the first six frames: 0.16 s
				Size = { { 0, 8 }, { 0.36, 19 }, { 1, 20 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.3, 0.15 }, { 0.4, 0.6 }, { 1, 1 } },
				Color = { { 0, "#ffb648" }, { 0.3, "#ffa52e" }, { 1, C.hot } }, LE = 0.4, Brightness = 10, ZOffset = 3.6 })
			for k, w in ipairs({ { 0.02, 5, 44 }, { 0.06, 5, 40 }, { 0.10, 4, 38 }, { 0.15, 5, 42 }, { 0.20, 4, 36 } }) do
				E(hot, { Name = "RaysFar" .. k, Role = "secondary", Tier = k == 1 and 1 or 2, Texture = RAY, Count = w[2], Delay = w[1], Life = { 0.07, 0.1 }, Size = { { 0, 14 }, { 1, w[3] } }, Rotation = { -180, 180 },
					Transparency = { { 0, 0.15 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.pale } }, LE = 1, Brightness = 3, ZOffset = 2.8 })
			end
			for k, w in ipairs({ { 0.05, 30 }, { 0.16, 22 } }) do
				E(hot, { Name = "StarBurst" .. k, Role = "secondary", Tier = k, Texture = STARBURST, Count = 1, Delay = w[1], Life = 0.1, Size = { { 0, w[2] * 0.4 }, { 0.5, w[2] }, { 1, w[2] * 0.8 } }, Rotation = { -180, 180 },
					Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.fill } }, LE = 1, Brightness = 3, ZOffset = 3 })
			end
			local cluster = Kit.carrier(r, "Cluster", CFrame.new(0, 13, 0), Vector3.new(22, 16, 22))
			E(cluster, { Name = "ClusterGlow", Role = "secondary", Tier = 1, Texture = BIGGLOW, Count = 7, Life = { 0.22, 0.36 }, Size = { { 0, 10 }, { 1, 18 } }, -- VOIDSTORM haze (BIGGLOW size 0 -> 60, life 0.5, Br 0.2-0.5, Z -3)
				Speed = 0.01, Shape = "Box", ShapeStyle = "Volume", Transparency = { { 0, 0.6 }, { 0.5, 0.76 }, { 1, 1 } }, Color = { { 0, C.fill }, { 0.4, C.hot }, { 1, C.neon } }, LE = 1, Brightness = 0.9, ZOffset = -4 })
			E(floor, { Name = "Pool", Role = "secondary", Tier = 1, Texture = BIGGLOW, Count = 2, Life = 0.55, Size = { { 0, 26 }, { 0.3, 40 }, { 1, 42 } }, Speed = 0.01, Direction = "Top", -- drawn to 0.6: the light ends softly near r 24
				Orientation = "VelocityPerpendicular", Transparency = { { 0, 0.3 }, { 0.5, 0.6 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.neon } }, LE = 1, Brightness = 1.3, ZOffset = 0.2 })
			local tTop = Kit.attachment(r.PrimaryPart, "TrunkTop", CFrame.new(1.5, CY + 3, -1))
			local tFoot = Kit.attachment(r.PrimaryPart, "TrunkFoot", CFrame.new(0, 0.1, 0))
			B(r.PrimaryPart, tTop, tFoot, { Name = "TrunkHalo", Role = "secondary", Tier = 1, Texture = SOFTBAND, TextureMode = "Stretch", TextureLength = 1,
				Width = 22 * 0.7, Duration = 0.36 * 1.15, WidthIn = 0.015, WidthOut = 0.16, FaceCamera = true, Segments = 1,
				Transparency = { { 0, 0.8 }, { 0.5, 0.7 }, { 1, 0.6 } }, Color = C.hot, LE = 1, Brightness = 1.4, ZOffset = -0.4 })
			B(r.PrimaryPart, tTop, tFoot, { Name = "TrunkAura", Role = "secondary", Tier = 1, Texture = SOFTBAND, TextureMode = "Stretch", TextureLength = 1,
				Width = 22, Duration = 0.24, WidthIn = 0.02, WidthOut = 0.18, FaceCamera = true, Segments = 1, Transparency = { { 0, 0.84 }, { 0.5, 0.72 }, { 1, 0.56 } },
				Color = { { 0, C.hot }, { 1, C.pale } }, LE = 1, Brightness = 1.3, ZOffset = -1.5 }) -- soft light round the trunk (the lead's fault 2)
			for i, s in ipairs(SIDE) do
				local g = GRADE[s[7]]
				local h0 = Kit.attachment(r.PrimaryPart, "Sky" .. i .. "Top", CFrame.new(s[1] * 0.5, CY + (i % 3), s[2] * 0.5))
				local h1 = Kit.attachment(r.PrimaryPart, "Sky" .. i .. "Foot", CFrame.new(s[1], 0.1, s[2]))
				B(r.PrimaryPart, h0, h1, { Name = "Sky" .. i .. "Halo", Role = "secondary", Tier = math.max(2, s[6]), Texture = SOFTBAND, TextureMode = "Stretch", TextureLength = 1,
					Width = s[3] * 0.9, Delay = s[4], Duration = g.dur * 1.15, WidthIn = 0.015, WidthOut = 0.16, FaceCamera = true, Segments = 1,
					Transparency = { { 0, 0.9 }, { 0.6, 0.8 }, { 1, 0.68 } }, Color = C.hot, LE = 1, Brightness = 1.4, ZOffset = -0.4 })
			end
		end
		soft(root("VHEART"), false)
		soft(root("VHEARTIN"), true)
		-- the dark partner of the flash: a slate bloom of smoke in the middle, born on the hit frame behind the light
		E(heart, { Name = "CoreDark", Role = "dark support", Tier = 1, Texture = SMOKE8, Flipbook = "8x8", FlipFps = 14, Count = 6, Life = { 0.6, 1.0 }, -- MAINEXP smoke (size 3 -> 17.4, life 1.2-2.4)
			Size = { { 0, 3 }, { 0.25, 6 }, { 1, 8 } }, Speed = { 4, 12 }, Drag = 4, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -20, 20 },
			Transparency = { { 0, 0.45 }, { 0.3, 0.68 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.3, Brightness = 3, ZOffset = -2 })

		-- streaks, sparks and debris: three sizes of detail thrown from the middle and from every foot
		local hub = Kit.carrier(r, "Hub", CFrame.new(0, 0.9, 0), Vector3.new(4, 0.3, 4))
		E(hub, { Name = "Streaks", Role = "secondary", Tier = 1, Texture = STREAKS, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, -- MAINEXP "Flares1": speed 90-180, drag 8 (cut to stop inside r 20)
			Count = 48, Life = { 0.2, 0.34 }, Size = { { 0, 1.6 }, { 0.3, 5.4 }, { 1, 0.8 } }, Speed = { 60, 118 }, Drag = 8, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward",
			Orientation = "VelocityParallel", Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.5, C.gold }, { 1, C.amber } }, LE = 1, Brightness = 5 })
		E(hub, { Name = "DustWave", Role = "residue", Tier = 1, Texture = SMOKE8, Flipbook = "8x8", FlipFps = 16, Count = 30, Delay = 0.02, Life = { 0.5, 0.85 }, -- the air the shock pushes off the floor: low, pale, out to the edge and gone
			Size = { { 0, 2 }, { 0.4, 5 }, { 1, 6.5 } }, Speed = { 55, 88 }, Drag = 5, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -180, 180 },
			Transparency = { { 0, 0.5 }, { 0.5, 0.7 }, { 1, 1 } }, Color = { { 0, C.slateL }, { 1, C.ash } }, LE = -0.2, Brightness = 2.5, ZOffset = -0.8 })
		local slab = Kit.carrier(r, "Slab", CFrame.new(0, 0.5, 0), Vector3.new(RZ * 1.38, 0.3, RZ * 1.38)) -- a square inside the circle
		-- r6 (pair d6b12 vs LOVE-SKILL: NO SPARKLE 10 % against 35 %): glints that live for two or three frames, low over the
		-- floor on every quality and up the height of the bolts from quality 2
		--[[ round 2 (the lead's fault 3: twinkle 6.5 % against LOVE-SKILL's 41.1 %; round 1's 100+ glints of size 1.9-2.3 and
			0.05-0.13 s cannot be seen from 60 studs).  LOVE-SKILL's own sparkle, measured in the place: a flipbook of sparkle
			clusters (x100, size 9, life 1.1-2.6, Br 15), scattered dots (x50, size 9), single dots wandering (x44, size 12.4,
			life 1.3-3.8, Br 25), a glint sheet of size 44.  Ours, built to be seen: glints 6 to 8 studs wide that live 0.14-0.26 s,
			popping over the court and up the height of the bolts for 0.7 s; sparkle clusters and wandering dots that stay
			for one to two seconds (additive and fine: they hide nothing on the ground). ]]
		E(slab, { Name = "Glints", Role = "accent", Tier = 1, Texture = STAR4, Delay = 0.02, Duration = 0.6, Rate = 40, Life = { 0.14, 0.24 }, Size = { { 0, 0 }, { 0.35, 2.7 }, { 1, 0 } },
			Speed = { 6, 40 }, Drag = 7, Spread = 25, Direction = "Top", Shape = "Box", Rotation = { -180, 180 }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 8, ZOffset = 2 })
		local glintBox = Kit.carrier(r, "GlintBox", CFrame.new(0, 12, 0), Vector3.new(RZ * 1.3, 20, RZ * 1.3))
		E(glintBox, { Name = "GlintsHigh", Role = "accent", Tier = 1, Texture = STAR4, -- (LOVE-SKILL's own glint sheet 18450033579 holds crescent and crossed-ring frames: off theme here, so the four-point star)
			Delay = 0.03, Duration = 0.7, Rate = 36, Life = { 0.14, 0.26 }, Size = { { 0, 0 }, { 0.3, 3.8 }, { 1, 0 } },
			Speed = 0.5, Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 8, ZOffset = 2 })
		-- (tried and undone, d6c12: a burst of 29 glints of two to four frames in the hit window did not move the pair metric's
		-- twinkle there, 5.8 % against 6.2 % before: white glints over the held heart and over daylight sky gain less than 0.25)
		E(glintBox, { Name = "Sparkle", Role = "accent", Tier = 1, Texture = SPARKLE8, Flipbook = "8x8", FlipMode = "OneShot", Count = 14, Delay = 0.04, -- LOVE-SKILL sparkle clusters
			Life = { 0.8, 1.6 }, Size = { { 0, 2.5 }, { 1, 4.8 } }, Speed = { 2, 9 }, Drag = 2, Spread = 180, Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 },
			Transparency = { { 0, 0.25 }, { 1, 0.5 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 4, ZOffset = 1 })
		E(slab, { Name = "SparkleLow", Role = "accent", Tier = 2, Texture = SPARKLE8, Flipbook = "8x8", FlipMode = "OneShot", Count = 12, Delay = 0.02,
			Life = { 0.7, 1.4 }, Size = { { 0, 2.2 }, { 1, 4.5 } }, Speed = { 4, 22 }, Drag = 4, Spread = 50, Direction = "Top", Shape = "Box", Rotation = { -180, 180 },
			Transparency = { { 0, 0.25 }, { 1, 0.5 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 4, ZOffset = 1 })
		E(hub, { Name = "Motes", Role = "accent", Tier = 1, Texture = DOT1, Count = 40, Life = { 1.0, 2.4 }, Size = 9, Speed = { 30, 110 }, Drag = 4, Spread = 180, -- LOVE-SKILL wandering dots
			Shape = "Box", Rotation = { -180, 180 }, RotSpeed = { -140, 140 }, Accel = Vector3.new(0, 5, 0), Transparency = { { 0, 0 }, { 0.7, 0 }, { 1, 1 } },
			Color = { { 0, C.core }, { 0.5, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 22, ZOffset = 1 })
		E(glintBox, { Name = "DotField", Role = "accent", Tier = 2, Texture = DOTS5, Count = 18, Delay = 0.05, Life = { 0.9, 2.0 }, Size = 7, Speed = { 3, 14 }, Drag = 2, Spread = 180, -- LOVE-SKILL scattered dots
			Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, RotSpeed = { -60, 60 }, Transparency = { { 0, 0 }, { 0.6, 0.1 }, { 1, 1 } },
			Color = { { 0, C.core }, { 0.5, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 10, ZOffset = 1 })
		E(slab, { Name = "Sparks", Role = "accent", Tier = 1, Texture = DOT, Count = 70, Life = { 0.45, 0.95 }, Size = { { 0, 1.5 }, { 0.4, 0.7 }, { 1, 0 } },
			Speed = { 26, 58 }, Drag = 6, Spread = 12, Direction = "Top", Shape = "Box", Accel = Vector3.new(0, -34, 0), Orientation = "VelocityParallel",
			Color = { { 0, C.core }, { 0.4, C.gold }, { 1, C.amber } }, LE = 1, Brightness = 10 })
		E(slab, { Name = "UpSpikes", Role = "secondary", Tier = 2, Texture = SPIKE, Count = 16, Life = { 0.12, 0.2 }, Size = { { 0, 0 }, { 0.38, 5 }, { 1, 0 } },
			Speed = { 70, 120 }, Drag = 12, Direction = "Top", Shape = "Box", Orientation = "VelocityParallel", Color = { { 0, C.fill }, { 1, C.gold } }, LE = 1, Brightness = 2 })
		E(slab, { Name = "Crackle", Role = "accent", Tier = 1, Texture = WISPS, Flipbook = "4x4", FlipFps = 12, FlipRandomStart = true, Delay = 0.06, Duration = 0.7, Rate = 46, -- VOIDSTORM spark sheet: charge crawling over the floor after the hit
			Life = { 0.2, 0.4 }, Size = { { 0, 3.2, 1 } }, Speed = { 1, 5 }, Direction = "Top", Shape = "Box", Rotation = { -180, 180 }, Transparency = { { 0, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.4, Brightness = 9, ZOffset = 0.5 })
		-- the floor answers: hard triangular chips and rock thrown up, slate first (dark partner), a few gold
		E(slab, { Name = "Chips", Role = "dark support", Tier = 1, Texture = CHIPS, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true,
			Count = 30, Life = { 0.5, 0.9 }, Size = { { 0, 1.5 }, { 0.6, 1.1 }, { 1, 0 } }, Speed = { 30, 58 }, Drag = 5, Spread = 14, Direction = "Top", Shape = "Box",
			Accel = Vector3.new(0, -75, 0), Rotation = { -180, 180 }, RotSpeed = { -300, 300 }, Color = C.slateD, LE = 0 })
		E(slab, { Name = "Rocks", Role = "dark support", Tier = 2, Texture = ROCKS, Flipbook = "2x2", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, -- LOVE-SKILL rocks (LE 0, size 0.8), tinted slate
			Count = 12, Life = { 0.6, 1.0 }, Size = { { 0, 0.55 }, { 0.8, 0.5 }, { 1, 0 } }, Speed = { 26, 50 }, Drag = 3, Spread = 22, Direction = "Top", Shape = "Box",
			Accel = Vector3.new(0, -80, 0), Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Color = C.slate, LE = 0, LI = 0.3 })
		E(slab, { Name = "ChipsGold", Role = "accent", Tier = 2, Texture = CHIPS, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true,
			Count = 16, Life = { 0.4, 0.75 }, Size = { { 0, 1.2 }, { 0.6, 0.8 }, { 1, 0 } }, Speed = { 34, 64 }, Drag = 5, Spread = 14, Direction = "Top", Shape = "Box",
			Accel = Vector3.new(0, -75, 0), Rotation = { -180, 180 }, RotSpeed = { -300, 300 }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.6, Brightness = 2.5 })

		-- the cloud: lit through on the hit frame, torn open, then two seconds of thinning with its last arcs dying
		local lit = Kit.carrier(r, "CanopyLit", CFrame.new(0, CY, 0), Vector3.new(RZ * 1.6, 2, RZ * 1.6))
		-- round 2 (left open by round 1: the lit cloud's round glow showed outside the cloud's outline in daylight): the glows
		-- are born in a smaller box and are smaller, so they stay inside the body, and the belly is lit with the cloud's own
		-- sprites in gold (a cloud shape, never a round glow, wherever it shows)
		local litIn = Kit.carrier(r, "CanopyLitIn", CFrame.new(0, CY, 0), Vector3.new(RZ, 2, RZ))
		E(litIn, { Name = "CanopyLit", Role = "secondary", Tier = 1, Texture = GLOW, Count = 12, Life = { 0.18, 0.3 }, Size = { { 0, 8 }, { 1, 11.5 } }, -- the whole body lights up from inside on the hit frame
			Speed = 0.01, Direction = "Top", Shape = "Box", ShapeStyle = "Volume", Transparency = { { 0, 0.2 }, { 0.5, 0.45 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 1.6, ZOffset = -3 })
		-- round 3 (fault 6): graded by radius like the ambient belly light, inside the deck, with dark puffs in front; it flickers twice after the stroke
		local bellyC = Kit.carrier(r, "BellyLitC", CFrame.new(0, CY - 6.5, 0), Vector3.new(RZ * 0.5, 1.5, RZ * 0.5))
		local belly = Kit.carrier(r, "BellyLit", CFrame.new(0, CY - 6.5, 0), Vector3.new(RZ * 0.95, 1.5, RZ * 0.95))
		local bellyR = Kit.carrier(r, "BellyLitR", CFrame.new(0, CY - 6.5, 0), Vector3.new(RZ * 1.35, 1.5, RZ * 1.35))
		local bellyF = Kit.carrier(r, "BellyLitF", CFrame.new(0, CY - 8.5, 0), Vector3.new(RZ * 1.3, 1.5, RZ * 1.3))
		for k, w in ipairs({ { 0, 1, 0 }, { 0.13, 0.75, 0.2 }, { 0.24, 0.6, 0.35 } }) do
			E(bellyC, { Name = "BellyLitCore" .. k, Role = "secondary", Tier = k == 1 and 1 or 2, Texture = GLOW, Count = k == 1 and 4 or 2, Delay = w[1], Life = { 0.1, 0.16 }, Size = { { 0, 5.5 * w[2] }, { 1, 8 * w[2] } },
				Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume", Transparency = { { 0, 0.3 + w[3] }, { 0.5, 0.55 + w[3] * 0.6 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.pale } }, LE = 1, Brightness = 1.4, ZOffset = 0.5 })
			E(belly, { Name = "BellyLit" .. k, Role = "secondary", Tier = k == 1 and 1 or 2, Texture = GLOW, Count = k == 1 and 7 or 4, Delay = w[1], Life = { 0.14, 0.22 }, Size = { { 0, 4.6 * w[2] }, { 1, 6.8 * w[2] } },
				Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Surface", Transparency = { { 0, 0.45 + w[3] }, { 0.5, 0.65 + w[3] * 0.6 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 1.1, ZOffset = 0.4 })
			E(bellyR, { Name = "BellyLitRim" .. k, Role = "secondary", Tier = 2, Texture = GLOW, Count = k == 1 and 9 or 5, Delay = w[1], Life = { 0.18, 0.3 }, Size = { { 0, 4 * w[2] }, { 1, 6 * w[2] } },
				Speed = 0.01, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Surface", Transparency = { { 0, 0.55 + w[3] }, { 0.5, 0.72 + w[3] * 0.5 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.amber } }, LE = 1, Brightness = 1, ZOffset = 0.3 })
		end
		E(bellyF, { Name = "BellyLitFront", Role = "dark support", Tier = 1, Texture = CLOUD, Count = 12, Life = { 0.5, 0.8 }, Size = { { 0, 3 }, { 1, 4.6 } }, Speed = { 0.3, 1 }, Direction = "Bottom", Shape = "Disc", ShapeStyle = "Volume",
			Rotation = { -180, 180 }, Transparency = { { 0, 0.35 }, { 0.6, 0.5 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 1, C.slate } }, LE = -0.7, Brightness = 3.5, ZOffset = 1.5 })
		E(lit, { Name = "CanopyHold", Role = "dark support", Tier = 1, Texture = CUMULUS, Count = 22, Life = { 0.5, 0.9 }, Size = { { 0, 8 }, { 1, 11 } }, -- the body stays for the hit frame (the loop was cut on it)
			Speed = { 1, 3 }, Direction = "Top", Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, Transparency = { { 0, 0.25 }, { 0.5, 0.4 }, { 1, 1 } },
			Color = { { 0, C.slate }, { 0.5, C.storm }, { 1, C.slateL } }, LE = -0.8, Brightness = 5 })
		local rim = Kit.carrier(r, "CanopyRim", CFrame.new(0, CY, 0), Vector3.new(RZ * 1.9, 1, RZ * 1.9))
		E(rim, { Name = "CanopyBreak", Role = "residue", Tier = 1, Texture = CLOUD, Count = 34, Life = { 0.9, 1.5 }, Size = { { 0, 5 }, { 1, 10.5 } },
			Speed = { 14, 26 }, Drag = 3, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -180, 180 },
			Transparency = { { 0, 0.25 }, { 0.5, 0.5 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 0.4, C.slate }, { 1, C.slateL } }, LE = -0.7, Brightness = 3.5 })
		-- round 2: the low belly (the LOCKED loop's deck at y 23.5 is cut on this frame) is torn off downward and outward, lit gold underneath for a moment
		local deckB = Kit.carrier(r, "DeckBreak", CFrame.new(0, 23.5, 0), Vector3.new(29, 2, 29))
		E(deckB, { Name = "DeckBreak", Role = "residue", Tier = 1, Texture = CUMULUS, Count = 14, Life = { 0.6, 1.0 }, Size = { { 0, 7 }, { 1, 10 } },
			Speed = { 3, 9 }, Drag = 2, Spread = 180, Shape = "Disc", ShapeStyle = "Volume", Rotation = { -180, 180 }, Transparency = { { 0, 0.3 }, { 0.5, 0.55 }, { 1, 1 } },
			Color = { { 0, C.slateD }, { 0.5, C.slate }, { 1, C.slateL } }, LE = -0.8, Brightness = 5, ZOffset = -0.5 })
		--[[ round 2 (the lead's fault 4, the picture thinning 0.35 s after the hit): what the storm had left falls out of it.
			A gold rain from the spent cloud (three windows, each thinner; streaks burn out above y 9) and a column of fine
			sparkle over the charged ground (inside r 10.5, y 2 .. 15), which lasts until the last after-strike. ]]
		local shed = Kit.carrier(r, "Shed", CFrame.new(0, HGT - 1.5, 0), Vector3.new(RZ * 1.5, 1, RZ * 1.5))
		for k, w in ipairs({ { 0.14, 0.5, 80 }, { 0.64, 0.6, 46 }, { 1.24, 0.6, 20 } }) do
			E(shed, { Name = "ShedRain" .. k, Role = "secondary", Tier = k == 1 and 1 or 2, Texture = SPINDLE, Delay = w[1], Duration = w[2], Rate = w[3],
				Life = { 0.5, 0.6 }, Size = { { 0, 1.3 }, { 0.5, 2.6 }, { 1, 1.4 } }, Speed = 0.05, Accel = Vector3.new(0, -112, 0), Direction = "Top", Shape = "Disc", ShapeStyle = "Volume",
				Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.15, 0.15 + k * 0.1 }, { 0.75, 0.4 + k * 0.08 }, { 1, 1 } },
				Color = { { 0, C.pale }, { 0.5, C.gold }, { 1, C.amber } }, LE = 1, Brightness = 3.4 - k * 0.5 })
		end
		local chargeCol = Kit.carrier(r, "ChargeCol", CFrame.new(0, 8.5, 0), Vector3.new(RG * 2 - 3, 13, RG * 2 - 3))
		E(chargeCol, { Name = "SparkleLate", Role = "accent", Tier = 1, Texture = SPARKLE8, Flipbook = "8x8", FlipMode = "OneShot", Delay = 0.3, Duration = 1.5, Rate = 13,
			Life = { 0.6, 1.1 }, Size = { { 0, 2.2 }, { 1, 4.2 } }, Speed = { 1, 5 }, Spread = 180, Shape = "Cylinder", ShapeStyle = "Volume", Rotation = { -180, 180 },
			Transparency = { { 0, 0.25 }, { 1, 0.5 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 4, ZOffset = 1 })
		E(chargeCol, { Name = "GlintsLate", Role = "accent", Tier = 2, Texture = STAR4, Delay = 0.6, Duration = 1.3, Rate = 9, Life = { 0.14, 0.24 }, Size = { { 0, 0 }, { 0.35, 2.8 }, { 1, 0 } },
			Speed = 0.5, Shape = "Cylinder", ShapeStyle = "Volume", Rotation = { -180, 180 }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 8, ZOffset = 2 })
		for k, w in ipairs({ { 0.1, 0.7, 16, 0.3 }, { 0.8, 0.7, 9, 0.45 }, { 1.5, 0.6, 4, 0.6 } }) do -- thinning: three windows, each sparser and paler
			E(lit, { Name = "Thinning" .. k, Role = "residue", Tier = k == 3 and 2 or 1, Texture = CUMULUS, Delay = w[1], Duration = w[2], Rate = w[3], Life = { 1.0, 1.5 }, Size = { { 0, 6 }, { 1, 10.5 } },
				Speed = { 1.5, 4 }, Direction = "Top", Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, RotSpeed = { -8, 8 },
				Transparency = { { 0, 1 }, { 0.3, w[4] }, { 0.7, w[4] + 0.15 }, { 1, 1 } }, Color = { { 0, C.slate }, { 0.5, C.storm }, { 1, C.slateL } }, LE = -0.8, Brightness = 5 })
			E(lit, { Name = "DyingArcs" .. k, Role = "residue", Tier = 2, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
				Delay = w[1], Duration = w[2], Rate = w[3] * 0.45, Life = { 0.2, 0.35 }, Size = { { 0, 9 - k * 1.5, 2 } }, Speed = 0.01, Direction = "Bottom", Shape = "Box", ShapeStyle = "Volume",
				Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.2, 0.1 + k * 0.12 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.5, Brightness = 6, ZOffset = 3.5 })
		end
		-- what the hit leaves for about two seconds, all of it either above head height or low at the rim, so the
		-- charged ground inside stays readable: embers shed by the broken cloud, low smoke pushed off the edge
		local emberBox = Kit.carrier(r, "EmberBox", CFrame.new(0, HGT - 1, 0), Vector3.new(RZ * 1.3, 0.5, RZ * 1.3))
		E(emberBox, { Name = "Embers", Role = "accent", Tier = 2, Texture = CHIPS, Flipbook = "4x4", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true, -- they burn out above y 8
			Delay = 0.06, Duration = 1.3, Rate = 34, Life = { 0.7, 1.1 }, Size = { { 0, 1.9 }, { 0.7, 1.2 }, { 1, 0 } }, Speed = { 2, 8 }, Spread = 10, Direction = "Bottom", Shape = "Box",
			Accel = Vector3.new(0, -22, 0), Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Color = { { 0, C.pale }, { 0.3, C.gold }, { 1, C.amber } }, LE = 0.6, Brightness = 2.5 })
		E(emberBox, { Name = "EmberDots", Role = "accent", Tier = 1, Texture = DOT, Delay = 0.1, Duration = 2.0, Rate = 55, Life = { 0.9, 1.5 }, Size = { { 0, 1.2 }, { 1, 0 } },
			Speed = { 3, 9 }, Spread = 25, Direction = "Bottom", Shape = "Box", Accel = Vector3.new(0, -9, 0), Drag = 1, Color = { { 0, C.pale }, { 0.5, C.gold }, { 1, C.amber } }, LE = 1, Brightness = 5 })
		local floorRim = Kit.carrier(r, "FloorRim", CFrame.new(0, 0.8, 0), Vector3.new(RZ * 1.9, 0.4, RZ * 1.9))
		E(floorRim, { Name = "RimSmoke", Role = "residue", Tier = 1, Texture = SMOKE8, Flipbook = "8x8", FlipFps = 12, Count = 32, Delay = 0.04, Life = { 1.4, 2.4 }, -- MAINEXP smoke, low and slate, pushed off the edge
			Size = { { 0, 2.5 }, { 0.3, 5 }, { 1, 7 } }, Speed = { 5, 11 }, Drag = 3, Direction = "Top", Shape = "Disc", ShapeStyle = "Surface", ShapeInOut = "Outward", Rotation = { -180, 180 },
			Transparency = { { 0, 0.4 }, { 0.5, 0.6 }, { 1, 1 } }, Color = { { 0, C.slateD }, { 0.5, C.slate }, { 1, C.slateL } }, LE = -0.5, Brightness = 3, ZOffset = -0.5 })
		local column = Kit.carrier(r, "Column", CFrame.new(0, 13, 0), Vector3.new(5, 12, 5))
		E(column, { Name = "HangSmoke", Role = "residue", Tier = 2, Texture = SMOKE4, Flipbook = "4x4", FlipFps = 5, FlipRandomStart = true, Delay = 0.12, Duration = 0.5, Rate = 10, -- LOVE-SKILL smoke: the trunk's channel, hanging above head height
			Life = { 1.4, 2.0 }, Size = { { 0, 2.5 }, { 0.4, 5 }, { 1, 6.5 } }, Speed = { 0.5, 2 }, Spread = 180, Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, RotSpeed = { -10, 10 },
			Transparency = { { 0, 1 }, { 0.2, 0.74 }, { 0.6, 0.84 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.3, Brightness = 3, ZOffset = -1 })
		--[[ r5, from the dark line-up (d6b07): from +0.3 s the references still throw detail and ours only showed the charged
			ground.  The spent cloud now drops its last discharges into the charged ground (inside r 12 only: that ground is
			still live, so a bolt there tells the truth), each thinner and later than the one before. ]]
		--[[ round 2 (the lead's fault 4: "make each of the five after-strikes a small proper strike, not a line"): each one is
			now a graded bolt with its halo, a white foot flare, a soft glow, a star flat on the floor, sparks, glints and its
			own short light.  Still inside r 12 only, each later one smaller. ]]
		local AFTER = { -- x, z, width, delay, strip order, tier, grade
			{ -6, 3, 6.2, 0.34, { 4, 1, 4 }, 1, 1 }, { 5, -5.5, 5.2, 0.58, { 3, 4, 2 }, 1, 2 }, { 2, 7, 5.6, 0.86, { 4, 2, 4 }, 1, 1 },
			{ -3.5, -6.5, 4.4, 1.2, { 1, 4, 3 }, 2, 2 }, { 7.5, 1.5, 3.8, 1.6, { 4, 3, 4 }, 2, 2 },
		}
		for i, s in ipairs(AFTER) do
			local g = GRADE[s[7]]
			bolt(r, "After" .. i, Vector3.new(s[1] * 0.4, CY, s[2] * 0.4), Vector3.new(s[1], 0.1, s[2]), s[3], { order = s[5], delay = s[4], tier = s[6], dur = 0.2, shade = false, haloTier = 2,
				color = g.color, cool = COOL, bright = g.bright, flash = g.flash, haloW = 1.2, haloT = { { 0, 0.86 }, { 0.6, 0.74 }, { 1, 0.6 } } })
			local f = Kit.attachment(r.PrimaryPart, "AfterFoot" .. i, CFrame.new(s[1], 1, s[2]))
			local ff = Kit.attachment(r.PrimaryPart, "AfterFloor" .. i, CFrame.new(s[1], 0.3, s[2]))
			E(f, { Name = "AfterFlare" .. i, Role = "secondary", Tier = s[6], Texture = FLARE8, Count = 1, Delay = s[4], Life = 0.16, Size = { { 0, s[3] * 0.9 }, { 1, 0.8 } }, Rotation = { -180, 180 },
				Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 0.6 } }, Color = { { 0, C.white }, { 0.5, C.core }, { 1, C.fill } }, LE = 1, Brightness = 4, ZOffset = 1.5 })
			E(f, { Name = "AfterGlow" .. i, Role = "secondary", Tier = s[6], Texture = GLOW, Count = 1, Delay = s[4], Life = { 0.3, 0.4 }, Size = { { 0, s[3] * 0.6 }, { 1, s[3] * 1.1 } },
				Transparency = { { 0, 0.25 }, { 0.4, 0.55 }, { 1, 1 } }, Color = { { 0, C.pale }, { 0.4, C.fill }, { 1, C.neon } }, LE = 1, Brightness = 1.8, ZOffset = 0.8 })
			E(ff, { Name = "AfterStar" .. i, Role = "secondary", Tier = s[6], Texture = IMPSTAR, Count = 1, Delay = s[4], Life = 0.16, Size = { { 0, 1.5 }, { 1, s[3] * 1.1 } }, Speed = 0.01, Direction = "Top",
				Orientation = "VelocityPerpendicular", Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 1, 0.7 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 2.4, ZOffset = 0.6 })
			E(f, { Name = "AfterDots" .. i, Role = "accent", Tier = math.max(2, s[6]), Texture = DOT, Count = 9, Delay = s[4], Life = { 0.3, 0.6 }, Size = { { 0, 0.8 }, { 0.4, 0.4 }, { 1, 0 } },
				Speed = { 16, 38 }, Drag = 8, Spread = 60, Direction = "Top", Accel = Vector3.new(0, -24, 0), Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 10 })
			E(f, { Name = "AfterGlints" .. i, Role = "accent", Tier = math.max(2, s[6]), Texture = STAR4, Count = 3, Delay = s[4] + 0.02,
				Life = { 0.16, 0.26 }, Size = { { 0, 0 }, { 0.3, 2.6 }, { 1, 0 } }, Speed = { 6, 18 }, Spread = 180, Rotation = { -180, 180 }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 8, ZOffset = 2 })
			L(f, { Name = "AfterLight" .. i, Tier = 2, Color = C.gold, Range = 18, Peak = 1.6, Delay = s[4], In = 0.015, Hold = 0.04, Out = 0.22 })
		end
		-- the afterglow: the charged disc (r 12; BIGGLOW is drawn to 0.6) stays warm and cools for two seconds
		E(floor, { Name = "Afterglow", Role = "residue", Tier = 1, Texture = BIGGLOW, Count = 2, Delay = 0.1, Life = { 1.6, 2.0 }, Size = { { 0, 19 }, { 1, 20 } }, Speed = 0.01, Direction = "Top",
			Orientation = "VelocityPerpendicular", Transparency = { { 0, 1 }, { 0.1, 0.35 }, { 0.5, 0.6 }, { 1, 1 } }, Color = { { 0, C.fill }, { 0.3, C.hot }, { 1, C.neon } }, LE = 1, Brightness = 1.2, ZOffset = 0.15 })
		-- light on the floor and on whoever stands in the court: one strong pulse at the foot, a longer one from above
		L(Kit.attachment(r.PrimaryPart, "LightLow", CFrame.new(0, 5, 0)), { Name = "VerdictLight", Tier = 1, Color = C.gold, Range = 38, Peak = 3, In = 0.015, Hold = 0.05, Out = 0.28 })
		L(Kit.attachment(r.PrimaryPart, "LightHigh", CFrame.new(0, 22, 0)), { Name = "VerdictSky", Tier = 2, Color = C.gold, Range = 50, Peak = 1.2, In = 0.02, Hold = 0.1, Out = 0.7 })
	end

	---------------------------------------------------------------- GROUND (loop, zone, 4.40 .. 7.40): charged ground, r 12
	do
		local r = root("GROUND")
		if keep({ Role = "dark support" }) then
			Kit.mesh(r, "disc_planar", { Name = "GShade", Role = "dark support", Tier = 1, Loop = true, Scale = RG, CFrame = CFrame.new(0, 0.08, 0),
				Material = "SmoothPlastic", Color = C.slateD, Alpha = 0.66, FadeIn = 0.2, FadeOut = 0.08 })
		end
		floorDecal(r, RG, BAND_F, 0.11, { Name = "GBand", Tier = 1, Loop = true, FadeIn = 0.15, FadeOut = 0.08, Spin = { 0, -6, 0 } },
			{ Name = "Band", Role = "dark support", Texture = BAND, Color = C.slateD, Alpha = 0.15 })
		-- the live discharge figure: two drawings turning against each other, so the branches cross and flicker; scaled on
		-- the longest arm (0.94), so nothing gold lies outside r 12
		floorDecal(r, RG, LICHT_F, 0.13, { Name = "GFigure", Tier = 1, Loop = true, FadeIn = 0.1, FadeOut = 0.08, Spin = { 0, 9, 0 } },
			{ Name = "Figure", Role = "primary", Texture = LICHT_B, Color = C.hot, Emissive = 4, Alpha = 0.1 })
		floorDecal(r, RG * 0.92, LICHT_F, 0.14, { Name = "GFigure2", Tier = 2, Loop = true, FadeIn = 0.2, FadeOut = 0.08, Spin = { 0, -14, 0 } },
			{ Name = "Figure", Role = "secondary", Texture = LICHT_A, Color = C.amber, Emissive = 3, Alpha = 0.45 })
		floorDecal(r, RG, COURT_F, 0.16, { Name = "GEdge", Tier = 1, Loop = true, FadeIn = 0.1, FadeOut = 0.06, Spin = { 0, 12, 0 } },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.hot, Emissive = 3.5 })
		floorDecal(r, RG, HALO_F, 0.15, { Name = "GHalo", Tier = 1, Loop = true, FadeIn = 0.15, FadeOut = 0.08 },
			{ Name = "Halo", Role = "secondary", Texture = HALO, Color = C.hot, Emissive = 2.5, Alpha = 0.52 }) -- round 2: soft light round the hard ring
		-- round 2: the whole disc glows (BIGGLOW is drawn to 0.6: size 20 ends on r 12), so the ground reads as charged between the branches
		E(Kit.attachment(r.PrimaryPart, "GlowAt", CFrame.new(0, 0.25, 0)), { Name = "GGlow", Role = "secondary", Tier = 1, Loop = true, Texture = BIGGLOW, Rate = 2.5, Life = 1.0, Size = { { 0, 20 }, { 1, 20 } },
			Speed = 0.01, Direction = "Top", Orientation = "VelocityPerpendicular", Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 0.7, 0.6 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.neon } }, LE = 1, Brightness = 0.8, ZOffset = 0.1 })
		L(Kit.attachment(r.PrimaryPart, "LightAt", CFrame.new(0, 3, 0)), { Name = "GroundLight", Tier = 1, Loop = true, Color = C.gold, Range = RG * 1.6, Peak = 1.0, In = 0.2, Out = 0.1 })
	end

	---------------------------------------------------------------- GARCS (loop, zone, 4.40 .. 6.80): what is dangerous about the ground
	do
		local r = root("GARCS")
		local slab = Kit.carrier(r, "Slab", CFrame.new(0, 0.3, 0), Vector3.new(RG * 1.3, 0.2, RG * 1.3))
		E(slab, { Name = "ArcsDark", Role = "dark support", Tier = 2, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Rate = 8, Life = { 0.35, 0.55 }, Size = { { 0, 3.8, 0.6 } }, Speed = 0.01, Direction = "Top", Shape = "Box", Orientation = "VelocityPerpendicular",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 1, 1 } }, Color = C.slateD, LE = 0, ZOffset = 0.2 })
		E(slab, { Name = "Arcs", Role = "primary", Tier = 1, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true, -- VOIDSTORM arcs: Loop 10 fps random start, LE 0.5, Br 25, size 4.46
			Rate = 16, Life = { 0.3, 0.5 }, Size = { { 0, 3, 0.6 } }, Speed = 0.01, Direction = "Top", Shape = "Box", Orientation = "VelocityPerpendicular",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.15, 0 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 9, ZOffset = 0.3 })
		E(slab, { Name = "Standing", Role = "primary", Tier = 1, Loop = true, Texture = PETIR, Flipbook = "4x4", FlipMode = "Random", FlipFps = 14, FlipRandomStart = true, -- LQ-THUND frames standing up from the floor: knee-high forks
			Rate = 10, Life = { 0.1, 0.18 }, Size = { { 0, 4, 0.8 } }, Speed = { 8, 14 }, Direction = "Top", Shape = "Box", Rotation = { -25, 25 },
			Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.6, Brightness = 6, ZOffset = 0.5 })
		E(slab, { Name = "Risers", Role = "accent", Tier = 2, Loop = true, Texture = SPINDLE, Rate = 7, Life = { 0.3, 0.5 }, Size = { { 0, 0.5 }, { 0.5, 1.1 }, { 1, 0.3 } },
			Speed = { 5, 9 }, Direction = "Top", Shape = "Box", Orientation = "VelocityParallel", Rotation = UPRIGHT, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 1 } },
			Color = C.gold, LE = 1, Brightness = 5 })
		E(slab, { Name = "Pops", Role = "accent", Tier = 2, Loop = true, Texture = DOT, Rate = 16, Life = { 0.3, 0.55 }, Size = { { 0, 0.55 }, { 1, 0 } }, Speed = { 6, 14 }, Spread = 40, Direction = "Top",
			Shape = "Box", Accel = Vector3.new(0, -30, 0), Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 8 })
		--[[ round 2 (the lead's fault 4: "make it look charged over its whole disc: crawling arcs, rising embers, smoke lit from
			inside").  Born in a disc of radius 10.5, so that nothing gold lies outside r 12. ]]
		local disc = Kit.carrier(r, "Disc", CFrame.new(0, 0.3, 0), Vector3.new(RG * 2 - 3, 0.2, RG * 2 - 3))
		E(disc, { Name = "Crawl", Role = "primary", Tier = 1, Loop = true, Texture = WISPS, Flipbook = "4x4", FlipFps = 12, FlipRandomStart = true, -- VOIDSTORM spark sheet, lying on the floor
			Rate = 26, Life = { 0.25, 0.45 }, Size = { { 0, 4.2, 1 } }, Speed = 0.01, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", Orientation = "VelocityPerpendicular",
			Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.15, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.pale }, { 1, C.gold } }, LE = 0.4, Brightness = 9, ZOffset = 0.3 })
		E(disc, { Name = "EmbersUp", Role = "accent", Tier = 1, Loop = true, Texture = DOT, Rate = 40, Life = { 0.8, 1.5 }, Size = { { 0, 0.95 }, { 1, 0 } }, Speed = 0.3, Direction = "Top",
			Shape = "Disc", ShapeStyle = "Volume", Accel = Vector3.new(0, 8, 0), Color = { { 0, C.core }, { 0.4, C.gold }, { 1, C.amber } }, LE = 1, Brightness = 7 })
		E(disc, { Name = "MotesUp", Role = "accent", Tier = 2, Loop = true, Texture = DOT1, Rate = 8, Life = { 1.2, 2.0 }, Size = 7, Speed = 0.3, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume",
			Accel = Vector3.new(0, 4, 0), Rotation = { -180, 180 }, RotSpeed = { -120, 120 }, Transparency = { { 0, 0 }, { 0.7, 0 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.5, C.fill }, { 1, C.hot } }, LE = 1, Brightness = 20 })
		local low = Kit.carrier(r, "Low", CFrame.new(0, 1.6, 0), Vector3.new(RG * 2 - 6, 1.2, RG * 2 - 6))
		E(low, { Name = "SmokeLit", Role = "residue", Tier = 1, Loop = true, Texture = SMOKE4, Flipbook = "4x4", FlipFps = 5, FlipRandomStart = true, Rate = 6, Life = { 1.0, 1.6 }, -- LOVE-SKILL smoke, low and thin
			Size = { { 0, 2.5 }, { 1, 5 } }, Speed = 0.3, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", Accel = Vector3.new(0, 2.5, 0), Rotation = { -180, 180 }, RotSpeed = { -12, 12 },
			Transparency = { { 0, 1 }, { 0.25, 0.7 }, { 0.6, 0.8 }, { 1, 1 } }, Color = { { 0, C.slate }, { 1, C.slateL } }, LE = -0.3, Brightness = 3, ZOffset = -0.5 })
		E(low, { Name = "SmokeGlow", Role = "secondary", Tier = 1, Loop = true, Texture = GLOW, Rate = 9, Life = { 0.15, 0.4 }, Size = { { 0, 3 }, { 1, 6 } }, Speed = 0.01, Direction = "Top", -- the smoke is lit from inside by the arcs under it
			Shape = "Disc", ShapeStyle = "Volume", Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.neon } }, LE = 1, Brightness = 1.2, ZOffset = -1.2 })
		E(slab, { Name = "Mist", Role = "residue", Tier = 3, Loop = true, Texture = FOG, Flipbook = "4x4", FlipFps = 6, Rate = 5, Life = { 0.8, 1.1 },
			Size = { { 0, 3 }, { 1, 5.5 } }, Speed = { 0.3, 0.8 }, Direction = "Top", Shape = "Box", Rotation = { -180, 180 },
			Transparency = { { 0, 1 }, { 0.3, 0.7 }, { 1, 1 } }, Color = C.slate, LE = -0.7, Brightness = 2.5, ZOffset = -0.5 })
	end

	---------------------------------------------------------------- GEND (burst, zone, 6.80 .. 7.40): ending
	do
		local r = root("GEND")
		local D = T.groundEnd - T.endTell -- 0.6
		-- the clock run backward: a ring drains from the edge to the centre and is gone on the safe frame
		floorDecal(r, RG, RING_F, 0.2, { Name = "Drain", Tier = 1, Duration = D, Scale0 = 1, Scale1 = 0.03 },
			{ Name = "Line", Role = "primary", Texture = RING, Color = C.ash, Emissive = 6 })
		local slab = Kit.carrier(r, "Slab", CFrame.new(0, 0.3, 0), Vector3.new(RG * 1.3, 0.2, RG * 1.3))
		E(slab, { Name = "LastArcs", Role = "secondary", Tier = 1, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10, FlipRandomStart = true,
			Delay = 0, Duration = D - 0.3, Rate = 5, Life = { 0.2, 0.28 }, Size = { { 0, 2.5, 0.5 } }, Speed = 0.01, Direction = "Top", Shape = "Box",
			Orientation = "VelocityPerpendicular", Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 1, 1 } },
			Color = C.gold, LE = 0.5, Brightness = 6, ZOffset = 0.3 })
	end

	---------------------------------------------------------------- RELEASE (burst, zone, 7.40): safe
	do
		local r = root("RELEASE")
		floorDecal(r, RG, COURT_F, 0.2, { Name = "Exhale", Tier = 1, Duration = 0.4, FadeOut = 0.38, Drift = { 0, 5, 0 }, Scale0 = 1, Scale1 = 1.0 },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.ash, Alpha = 0.25, Faces = { "Top", "Bottom" } })
		floorDecal(r, RG, LICHT_F, 0.12, { Name = "Spent", Tier = 1, Duration = 0.7, FadeOut = 0.65 }, -- the figure, cold: slate where it was gold
			{ Name = "Figure", Role = "dark support", Texture = LICHT_B, Color = C.slateD, Alpha = 0.3 })
		local slab = Kit.carrier(r, "Slab", CFrame.new(0, 0.3, 0), Vector3.new(RG * 1.3, 0.2, RG * 1.3))
		E(slab, { Name = "Motes", Role = "residue", Tier = 2, Texture = DOT, Count = 14, Life = { 0.3, 0.55 }, Size = { { 0, 0.5 }, { 1, 0 } }, Speed = { 4, 8 },
			Direction = "Top", Shape = "Box", Color = C.ash, LE = 0.3, Brightness = 2 })
		E(slab, { Name = "LastSmoke", Role = "residue", Tier = 2, Texture = FOG, Flipbook = "4x4", FlipFps = 6, Count = 6, Life = { 0.45, 0.7 }, Size = { { 0, 2.5 }, { 1, 5 } },
			Speed = { 1, 3 }, Direction = "Top", Shape = "Box", Rotation = { -180, 180 }, Transparency = { { 0, 0.6 }, { 1, 1 } }, Color = C.ash, LE = -0.3, Brightness = 2 })
	end

	---------------------------------------------------------------- CANCEL (burst, zone): stopped, nothing is coming
	do
		local r = root("CANCEL")
		local floor = Kit.attachment(r.PrimaryPart, "Floor", CFrame.new(0, 0.2, 0))
		-- the gold drains to ash on the frame of the cancel and the ring comes apart: no light, no gold, nothing falling
		floorDecal(r, RZ, COURT_F, 0.1, { Name = "DeadLine", Tier = 1, Duration = 0.3, FadeOut = 0.28 },
			{ Name = "Line", Role = "primary", Texture = COURT, Color = C.ash, Alpha = 0.2 })
		E(floor, { Name = "Break", Role = "primary", Tier = 1, Texture = BROKEN, Count = 3, Life = { 0.4, 0.6 }, Size = { { 0, RZ * 1.02 }, { 1, RZ * 1.06 } },
			Rotation = { -180, 180 }, RotSpeed = { -50, 50 }, Speed = 0.01, Direction = "Top", Orientation = "VelocityPerpendicular",
			Transparency = { { 0, 0.1 }, { 0.5, 0.5 }, { 1, 1 } }, Color = C.ash, LE = 0, Brightness = 1.5, ZOffset = 0.3 })
		local rim = Kit.carrier(r, "CanopyRim", CFrame.new(0, CY, 0), Vector3.new(RZ * 1.6, 1, RZ * 1.6))
		E(rim, { Name = "Disperse", Role = "secondary", Tier = 1, Texture = CLOUD, Count = 16, Life = { 0.45, 0.7 }, Size = { { 0, 5 }, { 1, 9 } },
			Speed = { 8, 14 }, Drag = 3, Direction = "Top", Shape = "Disc", ShapeStyle = "Volume", ShapeInOut = "Outward", Rotation = { -180, 180 },
			Transparency = { { 0, 0.5 }, { 1, 1 } }, Color = C.ash, LE = -0.3, Brightness = 2 })
	end

	---------------------------------------------------------------- CANCELW (burst, at the Warden): the thread snaps
	do
		local r = root("CANCELW")
		local hand = Kit.attachment(r.PrimaryPart, "Hand", CFrame.new(0, 6.4, 0))
		local up = Kit.carrier(r, "Line", CFrame.new(0, 16, 0), Vector3.new(0.4, 18, 0.4))
		E(up, { Name = "Shards", Role = "primary", Tier = 1, Texture = SPINDLE, Count = 9, Life = { 0.35, 0.55 }, Size = { { 0, 1.6 }, { 1, 0.6 } },
			Speed = { 1, 5 }, Spread = 180, Shape = "Box", Accel = Vector3.new(0, -60, 0), Orientation = "VelocityParallel", Rotation = UPRIGHT,
			Transparency = { { 0, 0.1 }, { 0.6, 0.5 }, { 1, 1 } }, Color = C.ash, LE = 0.3, Brightness = 2 })
		E(hand, { Name = "Fizzle", Role = "secondary", Tier = 1, Texture = FOG, Flipbook = "4x4", FlipFps = 8, Count = 3, Life = { 0.4, 0.55 },
			Size = { { 0, 1 }, { 1, 3.2 } }, Speed = { 1, 3 }, Spread = 180, Rotation = { -180, 180 }, Transparency = { { 0, 0.4 }, { 1, 1 } },
			Color = C.ash, LE = -0.3, Brightness = 2 })
	end

	---------------------------------------------------------------- HIT / HITV (burst, welded to a hit character): you were hit
	for _, v in ipairs({ { "HIT", 1 }, { "HITV", 1.5 } }) do
		local r = root(v[1])
		local k = v[2]
		local at = Kit.attachment(r.PrimaryPart, "At", CFrame.new(0, 0, 0))
		E(at, { Name = "HitStar", Role = "primary", Tier = 1, Texture = STAR4, Count = 1, Life = 0.2, Size = { { 0, 4.2 * k }, { 1, 1 } },
			Transparency = { { 0, 0 }, { 1, 1 } }, Color = C.core, LE = 1, Brightness = 4, ZOffset = 2 })
		E(at, { Name = "HitRing", Role = "primary", Tier = 1, Texture = RING, Count = 1, Life = 0.26, Size = { { 0, 1.2 }, { 0.3, 3.2 * k }, { 1, 3.8 * k } },
			Transparency = { { 0, 0.2 }, { 0.5, 0.45 }, { 1, 1 } }, Color = { { 0, C.fill }, { 1, C.gold } }, LE = 1, Brightness = 2, ZOffset = 2 })
		E(at, { Name = "HitDots", Role = "accent", Tier = 1, Texture = DOT, Count = math.floor(8 * k), Life = { 0.25, 0.42 }, Size = { { 0, 0.7 }, { 1, 0 } },
			Speed = { 12, 24 }, Drag = 8, Spread = 180, Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.gold } }, LE = 1, Brightness = 8, ZOffset = 2 })
		E(at, { Name = "HitCrawl", Role = "secondary", Tier = 1, Locked = true, Texture = WISPS, Flipbook = "4x4", FlipFps = 12, FlipRandomStart = true, -- the charge crawling over the body for a third of a second
			Delay = 0.04, Duration = 0.3, Rate = 22 * k, Life = { 0.12, 0.22 }, Size = { { 0, 1.8 * k, 0.5 } }, Speed = { 1, 4 }, Spread = 180, Rotation = { -180, 180 },
			Transparency = { { 0, 0.1 }, { 1, 0.7 } }, Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 8, ZOffset = 1.5 })
		-- round 3 (fault 4): the crackle has a dark partner (it reads on a body washed pale by the heart) and it goes on in
		-- slate after the gold has gone: gold = live, slate = spent, to about +0.55 s
		E(at, { Name = "HitCrawlInk", Role = "dark support", Tier = 1, Locked = true, Texture = WISPS, Flipbook = "4x4", FlipFps = 12, FlipRandomStart = true,
			Delay = 0.02, Duration = 0.3, Rate = 20 * k, Life = { 0.12, 0.22 }, Size = { { 0, 2.3 * k, 0.5 } }, Speed = { 1, 4 }, Spread = 180, Rotation = { -180, 180 },
			Transparency = { { 0, 0.05 }, { 1, 0.6 } }, Color = C.slateD, LE = 0, ZOffset = 1.3 })
		E(at, { Name = "HitCrawlSpent", Role = "residue", Tier = 1, Locked = true, Texture = WISPS, Flipbook = "4x4", FlipFps = 10, FlipRandomStart = true,
			Delay = 0.3, Duration = 0.25 * k, Rate = 16 * k, Life = { 0.14, 0.24 }, Size = { { 0, 2 * k, 0.5 } }, Speed = { 0.5, 3 }, Spread = 180, Rotation = { -180, 180 },
			Transparency = { { 0, 0.15 }, { 1, 0.8 } }, Color = { { 0, C.slate }, { 1, C.slateD } }, LE = 0, ZOffset = 1.4 })
		L(at, { Name = "HitLight", Tier = 1, Color = C.gold, Range = 8 * k, Peak = 3.5, In = 0.015, Hold = 0.04, Out = 0.2 })
		if k > 1 then
			local a0 = Kit.attachment(r.PrimaryPart, "Up", CFrame.new(0, 7, 0))
			local a1 = Kit.attachment(r.PrimaryPart, "Down", CFrame.new(0, -3, 0))
			B(r.PrimaryPart, a0, a1, { Name = "HitLine", Role = "primary", Tier = 1, Texture = BOLT[4], TextureMode = "Stretch", TextureLength = 1,
				Width = 3.2, Duration = 0.16, WidthOut = 0.1, FaceCamera = true, Segments = 1, Transparency = 0, Color = C.white, LE = 0.4, Brightness = 1.5, ZOffset = 2 })
			-- round 3 (fault 4): the bolt struck through the body leaves its shape in slate (a dark line holds on the white
			-- heart and on the pale floor), and a cooling gold stroke of another shape; both outlast the heart
			B(r.PrimaryPart, a0, a1, { Name = "HitLineInk", Role = "dark support", Tier = 1, Texture = BOLT[4], TextureMode = "Stretch", TextureLength = 1,
				Width = 5, Duration = 0.5, WidthIn = 0.01, WidthOut = 0.3, FaceCamera = true, Segments = 1, Transparency = { { 0, 0.1 }, { 1, 0.2 } }, Color = C.slateD, LE = 0, ZOffset = 1.6 })
			B(r.PrimaryPart, a0, a1, { Name = "HitLineCool", Role = "secondary", Tier = 1, Texture = BOLT[2], TextureMode = "Stretch", TextureLength = 1,
				Width = 3.4, Delay = 0.16, Duration = 0.26, WidthIn = 0.01, WidthOut = 0.2, FaceCamera = true, Segments = 1, Transparency = 0.15, Color = { { 0, C.fill }, { 1, C.hot } }, LE = 0.4, Brightness = 1.2, ZOffset = 2 })
		end
	end

	for _, r in ipairs(built) do
		r:SetAttribute("Study", STUDY)
		r:SetAttribute("Build", Fx.BUILD)
		store(folder, r)
	end
	STUDY = false
	return folder:FindFirstChild(Fx.KEY .. "-VERDICT")
end

----------------------------------------------------------------------------------------------------
-- runtime
----------------------------------------------------------------------------------------------------
local running = {} -- casts that still own instances

local function floorPoint(p, y: number): Vector3
	if typeof(p) == "CFrame" then p = p.Position end
	return Vector3.new(p.X, y, p.Z)
end

local function hitPart(target): BasePart?
	if typeof(target) ~= "Instance" then return nil end
	if target:IsA("BasePart") then return target end
	if target:IsA("Model") then
		local p = target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart
		return p and p:IsA("BasePart") and p or nil
	end
	return nil
end

local Cast = {}
Cast.__index = Cast

function Cast:time(): number
	return (os.clock() - self.t0) * self.speed
end

function Cast:_at(t: number, fn, skipIfLate: number?)
	-- skipIfLate: seconds; an event that is older than this when the clock first reaches it is dropped (opening one-shots)
	local ev = { t = t, fn = fn, late = skipIfLate, seq = #self.events }
	table.insert(self.events, ev)
	table.sort(self.events, function(a, b)
		if a.t == b.t then return a.seq < b.seq end
		return a.t < b.t
	end)
end

function Cast:_loop(name: string, key: string, cf: CFrame, intro: boolean?, prep)
	local template = tpl(key)
	if not template then return end
	local inst = template:Clone()
	inst:PivotTo(cf)
	if prep then prep(inst) end
	inst.Parent = Kit.container()
	local handle = Kit.loop(inst, { quality = self.quality, intro = intro ~= false, onDone = function()
		if inst.Parent then inst:Destroy() end
	end })
	local rec = { handle = handle, inst = inst }
	self.loops[name] = rec
	table.insert(self.all, rec)
end

function Cast:_stop(name: string, hard: boolean?)
	local rec = self.loops[name]
	if not rec then return end
	self.loops[name] = nil
	rec.handle:Stop(hard)
	if hard and rec.inst.Parent then rec.inst:Destroy() end
end

function Cast:_burst(key: string, cf: CFrame, speedMul: number?, weldTo: BasePart?)
	local template = tpl(key)
	if not template then return end
	local h = Kit.spawn(template, cf, { quality = self.quality, speed = self.speed * (speedMul or 1), weldTo = weldTo })
	table.insert(self.bursts, h)
	return h
end

function Cast:_confirm(list, key: string)
	if type(list) ~= "table" then return end
	for _, target in ipairs(list) do
		local p = hitPart(target)
		if p and p.Parent then
			self:_burst(key, p.CFrame, 1, p)
			self:_struck(target, p, key == "HITV")
		end
	end
end

--[[ round 3 (the lead's fault 4: "hit and no hit look the same on the hit frame").  The read "I was hit" sits on the
	character itself, where the heart cannot swallow it: for the first frames the struck character is a dark slate
	silhouette with a pale outline (it reads against the white heart, as a figure caught in a lightning flash), then
	the fill flashes gold and fades while the outline cools from gold to slate (gold = live, slate = spent) and is gone
	by about +0.65 s (strikes: +0.45 s).  One Highlight per hit character, driven by tweens (nothing per frame), removed
	with the cast.  A target that was not hit gets none of this. ]]
function Cast:_struck(target, part: BasePart, big: boolean)
	if not RunService:IsClient() then return end
	local adornee = (target:IsA("Model") and target) or part:FindFirstAncestorWhichIsA("Model") or part
	local h = Instance.new("Highlight")
	h.Name = "TempestStruck"
	h.DepthMode = Enum.HighlightDepthMode.Occluded
	h.FillColor, h.FillTransparency = Color3.fromHex(C.slateD), 0.1
	h.OutlineColor, h.OutlineTransparency = Color3.fromHex(C.core), 0
	h.Adornee = adornee
	h.Parent = Kit.container()
	table.insert(self.marksOn, h)
	local s = self.speed
	local k = big and 1 or 0.7
	task.delay(0.085 * k / s, function()
		if not h.Parent then return end
		h.FillColor, h.FillTransparency = Color3.fromHex(C.fill), 0.3
		h.OutlineColor = Color3.fromHex(C.fill)
		TweenService:Create(h, TweenInfo.new(0.24 * k / s, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FillTransparency = 1 }):Play()
		TweenService:Create(h, TweenInfo.new(0.36 * k / s, Enum.EasingStyle.Sine, Enum.EasingDirection.In), { OutlineColor = Color3.fromHex(C.slate) }):Play()
		local out = TweenService:Create(h, TweenInfo.new(0.2 * k / s, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.36 * k / s), { OutlineTransparency = 1 })
		out.Completed:Once(function()
			h:Destroy()
		end)
		out:Play()
	end)
end

-- round 3 (fault 3): is the local camera inside the court, near the heart?  (The camera, not the character: the wash is a
-- matter of where the lens is.)  Fx.INSIDE = distance in studs from the heart (4.5 above the centre); a camera above the
-- storm or at the rim is outside.
function Cast:_inside(): boolean
	if self.heart ~= nil then return self.heart == "in" end -- a game or a test may force it: cast args heart = "in" | "out"
	if not RunService:IsClient() then return false end
	local cam = workspace.CurrentCamera
	return cam ~= nil and (cam.CFrame.Position - (self.centre + Vector3.new(0, 4.5, 0))).Magnitude < Fx.INSIDE
end

function Cast:_cue(name: string)
	self.stage = name
	if self.onCue then task.spawn(self.onCue, name, self:time()) end
end

function Cast:_feel()
	if not self.feel or self.speed < 1 or not RunService:IsClient() then return end
	local near = self.feel == "force"
	if not near then
		local plr = Players.LocalPlayer
		local char = plr and plr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		near = hrp ~= nil and (floorPoint(hrp.Position, self.centre.Y) - self.centre).Magnitude <= 30
	end
	if near then
		Kit.shake(0.22, 0.3, 20, 0.004) -- under 0.35 s, gentle: 0.22 studs at most, decaying
		Kit.flash({ Brightness = 0.1, Tint = C.core, In = 0.02, Out = 0.1 }) -- 0.12 s in all, a lift, not a white screen
	end
end

function Cast:_strikeNow(i: number, pos: Vector3)
	if self.struck[i] then return end
	self.struck[i] = true
	self:_cue("strike" .. i)
	self:_burst("STRIKE", CFrame.new(pos))
	if self.pendingHits[i] then
		self:_confirm(self.pendingHits[i], "HIT")
		self.pendingHits[i] = nil
	end
end

--[[ The server marked strike i (1..3) at `position`.  Call it when the event arrives; the strike lands at
	T.marks[i] + 0.70 s on the cast clock, so a late mark plays its 0.70 s compressed and the hit does not move. ]]
function Cast:mark(i: number, position)
	if self.dead or self.cancelled or not T.marks[i] or position == nil then return end -- an index outside 1..3 is ignored, not an error
	local pos = floorPoint(position, self.centre.Y)
	self.markPos[i] = pos
	local strikeT = T.marks[i] + T.fuse
	local left = strikeT - self:time()
	if left > 0.04 then
		self:_cue("mark" .. i)
		self:_burst("MARK", CFrame.new(pos), T.fuse / left)
	end
	self:_at(strikeT, function(late)
		if late > 0.25 then -- joined long after this strike (a reconnect): the bolt is history, only keep the bookkeeping
			self.struck[i] = true
			return
		end
		self:_strikeNow(i, pos)
	end)
end

--[[ Strike i landed; `hits` is the list of characters (Models or parts) it hit, possibly empty.  The bolt itself is
	on the clock; this call only adds the confirmation on each hit character.  If mark(i) never arrived, the bolt plays
	now at `position`. ]]
function Cast:strike(i: number, hits, position)
	if self.dead or self.cancelled then return end
	if self.struck[i] then
		self:_confirm(hits, "HIT")
	elseif self.markPos[i] then
		self.pendingHits[i] = hits
	elseif position then
		self.pendingHits[i] = hits
		self:_strikeNow(i, floorPoint(position, self.centre.Y))
	end
end

-- The Verdict landed; `hits` is the list of characters it hit.  The Verdict itself is on the clock (4.40 s).
function Cast:verdict(hits)
	if self.dead or self.cancelled then return end
	if self.verdictDone then
		self:_confirm(hits, "HITV")
	else
		self.verdictHits = hits
	end
end

function Cast:_clear()
	for name in pairs(table.clone(self.loops)) do self:_stop(name, true) end
	for _, rec in ipairs(self.all) do
		pcall(function() rec.handle:Stop(true) end)
		if rec.inst.Parent then rec.inst:Destroy() end
	end
	for _, b in ipairs(self.bursts) do pcall(function() b:Cancel(true) end) end
	for _, h in ipairs(self.marksOn) do h:Destroy() end
	table.clear(self.marksOn)
	table.clear(self.all)
	table.clear(self.bursts)
	if self.anim then
		pcall(function() self.anim:Stop(true) end)
		self.anim = nil
	end
end

function Cast:_end()
	if self.dead then return end
	self.dead = true
	if self.conn then
		self.conn:Disconnect()
		self.conn = nil
	end
	self:_clear()
	local i = table.find(running, self)
	if i then table.remove(running, i) end
	if #running == 0 and Fx._idle then Fx._idle() end
end

--[[ The call was interrupted.  Everything of the ability goes on this frame; a short ash fizzle says "stopped" and is
	gone within 0.8 s.  Meant for 0 .. 1.0 s; called later it still removes the ability. ]]
function Cast:cancel()
	if self.dead or self.cancelled then return end
	self.cancelled = true
	local callActive = self.loops.call ~= nil
	self:_clear()
	table.clear(self.events)
	self:_cue("cancelled")
	self:_burst("CANCEL", self.cf)
	if callActive and self.originCF then self:_burst("CANCELW", self.originCF) end
	local t = self:time()
	self:_at(t + 0.85, function() self:_end() end)
end

-- Removes this copy at once, with nothing left (Fx.reset does this for every copy).
function Cast:destroy()
	self:_end()
end
-- kit handle convention: Cancel() during the call is the ability's own cancel (the fizzle); later, or hard, it is removed
function Cast:Cancel(hard: boolean?)
	if not hard and not self.dead and not self.cancelled and self:time() < T.callEnd then
		self:cancel()
	else
		self:_end()
	end
end

-- Height of the falling seal above the floor: at rest at the top until 4.00, then y = 30 - 29.4 u^2 (u = 0..1 over
-- 0.40 s): the only accelerating thing in the effect.  It reaches the floor on the Verdict frame.
function Cast:_sealY(): number
	local u = math.clamp((self:time() - T.seal) / (T.verdict - T.seal), 0, 1)
	return HGT - (HGT - 0.6) * u * u
end

function Cast:_step()
	if self.dead then return end
	local seal = self.loops.seal
	if seal and seal.inst.Parent then seal.inst:PivotTo(self.cf * CFrame.new(0, self:_sealY(), 0)) end
	local t = self:time()
	while true do
		local ev = self.events[1]
		if not ev or ev.t > t then break end
		table.remove(self.events, 1)
		if not (ev.late and t - ev.t > ev.late) then ev.fn(t - ev.t) end
		if self.dead then return end
	end
end

--[[ Cast accepted.  args: centre, origin?, caster?, elapsed?, quality?, feel?, speed? (review only), onCue?(name, t) ]]
function Fx.cast(args)
	Fx.build()
	local centre = args.centre
	if typeof(centre) == "CFrame" then centre = centre.Position end
	local self = setmetatable({
		centre = centre, cf = CFrame.new(centre), speed = args.speed or 1, quality = args.quality, feel = args.feel == nil and true or args.feel,
		onCue = args.onCue, events = {}, loops = {}, all = {}, bursts = {}, markPos = {}, struck = {}, pendingHits = {}, stage = "call",
		marksOn = {}, heart = args.heart,
	}, Cast)
	local elapsed = math.max(args.elapsed or 0, 0)
	self.t0 = os.clock() - elapsed / self.speed
	if args.origin then
		local o = floorPoint(args.origin, typeof(args.origin) == "CFrame" and args.origin.Position.Y or args.origin.Y)
		local flat = Vector3.new(centre.X, o.Y, centre.Z)
		self.originCF = (flat - o).Magnitude > 0.5 and CFrame.lookAt(o, flat) or CFrame.new(o)
	end
	table.insert(running, self)

	-- 0.00  the zone (always: its edge must be there for the whole 4.4 s) and the call
	self:_at(0, function(late)
		if self:time() < T.callEnd then
			self:_loop("pending", "PENDING", self.cf, late < 0.12)
			if self.originCF then
				self:_loop("call", "CALL", self.originCF, late < 0.12, function(inst)
					local a = inst:FindFirstChild("ArcEnd", true)
					if a then a.WorldPosition = centre + Vector3.new(0, HGT, 0) end
				end)
			end
		end
	end)
	self:_at(T.callEnd, function(late)
		self:_cue("locked")
		self:_stop("call", true)
		self:_stop("pending", false)
		if late < 0.12 then
			self:_burst("LOCK", self.cf)
			if self.originCF then self:_burst("CALLEND", self.originCF) end
		end
		self:_loop("locked", "LOCKED", self.cf)
		if self:time() < T.seal then self:_loop("sealwait", "SEALWAIT", self.cf) end
	end)
	self:_at(T.urge, function()
		self:_cue("urge")
		local left = T.verdict - self:time()
		if left > 0.05 then self:_burst("URGE", self.cf, (T.verdict - T.urge) / left) end
	end)
	self:_at(T.seal, function()
		self:_cue("seal")
		self:_stop("sealwait", true)
		if self:time() < T.verdict - 0.03 then
			self:_loop("seal", "SEAL", self.cf * CFrame.new(0, self:_sealY(), 0))
		end
	end)
	self:_at(T.verdict, function(late)
		self:_cue("verdict")
		self:_stop("seal", true)
		self:_stop("locked", true)
		self:_stop("pending", true)
		if late < 0.25 then
			self:_burst("VERDICT", self.cf)
			self:_burst(self:_inside() and "VHEARTIN" or "VHEART", self.cf) -- round 3: the heart's soft layers by the local camera's distance
			self:_feel()
		end
		self.verdictDone = true
		if self.verdictHits then
			self:_confirm(self.verdictHits, "HITV")
			self.verdictHits = nil
		end
		if self:time() < T.groundEnd then
			self:_loop("ground", "GROUND", self.cf)
			if self:time() < T.endTell then self:_loop("garcs", "GARCS", self.cf) end
		end
	end)
	self:_at(T.endTell, function()
		self:_cue("endTell")
		self:_stop("garcs", false)
		local left = T.groundEnd - self:time()
		if left > 0.05 then self:_burst("GEND", self.cf, (T.groundEnd - T.endTell) / left) end
	end)
	self:_at(T.groundEnd, function(late)
		self:_cue("safe")
		self:_stop("ground", true)
		if late < 0.2 then self:_burst("RELEASE", self.cf) end
	end)
	self:_at(T.clear, function()
		self:_cue("done")
		self:_end()
	end)

	-- the hand-keyed cast gesture on the caster (decoration: a game's own animator may replace it)
	if args.caster and elapsed < Fx.GESTURE_LENGTH then
		local ok, Anim = pcall(require, VFXSkill.VFXAnim)
		if ok then
			local okp, h = pcall(Anim.play, args.caster, Fx.gesture(), { speed = self.speed, startAt = elapsed, holdLast = false })
			if okp then self.anim = h end
		end
	end

	local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
	self.conn = signal:Connect(function() self:_step() end)
	self:_step()
	return self
end


function Fx.active(): number
	return #running
end

--[[ The cast gesture: a hand-keyed clip (VFXAnim.clipFromPoses; no generated or catalogue animation).
	Beats on the cast clock:
	  0.00 .. 0.13  anticipation: she sinks, coils away, the right arm drawn down and back
	  0.13 .. 0.25  the snap: the arm drives straight up past its mark (overshoot), the body rises with it
	  0.25 .. 1.00  the rooted call: settle, strain, one breath (the thread starts at the hand, 6.4 studs above her feet)
	  0.94 .. 1.04  a short dip and a second punch upward on the lock frame (1.00)
	  1.20 .. 4.00  the hold: the arm stays up; a small chop on each strike (1.80, 2.50, 3.20), as if she threw them
	  4.00 .. 4.30  wind-up: both arms to full stretch, the back arched, up on her legs
	  4.30 .. 4.40  the release: both arms come down on the Verdict frame, the body folds over bent knees
	  4.40 .. 4.52  follow-through past the pose, then the weight settles (4.9) and she comes back up (5.7)
	The legs bend by a hip / knee / ankle triple (t, -2t, t) with the pelvis lowered by the height that triple loses,
	so the feet stay planted: she is rooted for the whole cast. ]]
local LEG_LEN = 0.965 -- studs, mean of thigh (0.92) and shin (1.01) of the stage rig (measured on VFXDemoStage.Caster)
local LEG_SIGN = 1 -- sign of a forward thigh swing about X on this rig
local function crouch(pose, deg: number, lift: number?)
	local s = LEG_SIGN * deg
	local drop = 2 * LEG_LEN * (1 - math.cos(math.rad(deg)))
	pose.LowerTorso = { 0, 0, 0, 0, -drop + (lift or 0), 0 }
	for _, side in ipairs({ "Right", "Left" }) do
		pose[side .. "UpperLeg"] = { s, 0, 0 }
		pose[side .. "LowerLeg"] = { -2 * s, 0, 0 }
		pose[side .. "Foot"] = { s, 0, 0 }
	end
	return pose
end
local gestureClip
Fx.GESTURE_LENGTH = 5.7
function Fx.gesture()
	if gestureClip then return gestureClip end
	local Anim = require(VFXSkill.VFXAnim)
	local hold = { UpperTorso = { -6, 0, 0 }, Head = { 12, 0, 0 }, RightUpperArm = { 176, 0, 8 }, RightLowerArm = { 5, 0, 0 }, RightHand = { -82, 0, 0 }, -- the blade stands straight up out of the raised hand
		LeftUpperArm = { -10, 0, -24 }, LeftLowerArm = { 30, 0, 0 } }
	local function with(base, over)
		local p = table.clone(base)
		for k, v in pairs(over) do p[k] = v end
		return p
	end
	local poses = {
		crouch({ t = 0, ease = "Sine", dir = "InOut", UpperTorso = { 0, 0, 0 }, Head = { 0, 0, 0 }, RightUpperArm = { 0, 0, 0 }, RightLowerArm = { 0, 0, 0 }, RightHand = { 0, 0, 0 },
			LeftUpperArm = { 0, 0, 0 }, LeftLowerArm = { 0, 0, 0 } }, 0),
		crouch({ t = 0.13, ease = "Quint", dir = "Out", UpperTorso = { 10, -14, 0 }, Head = { -8, 8, 0 }, RightUpperArm = { -28, 0, 12 }, RightLowerArm = { 30, 0, 0 },
			LeftUpperArm = { 12, 0, -14 }, LeftLowerArm = { 20, 0, 0 } }, 30),
		crouch({ t = 0.25, ease = "Sine", dir = "Out", UpperTorso = { -10, 6, 0 }, Head = { 16, 0, 0 }, RightUpperArm = { 186, 0, 4 }, RightLowerArm = { 0, 0, 0 }, RightHand = { -98, 0, 0 },
			LeftUpperArm = { -18, 0, -30 }, LeftLowerArm = { 35, 0, 0 } }, 0, 0.05),
		crouch(with(hold, { t = 0.38, ease = "Sine", dir = "InOut", UpperTorso = { -6, 2, 0 }, RightUpperArm = { 174, 0, 8 }, RightLowerArm = { 8, 0, 0 }, LeftUpperArm = { -8, 0, -22 }, LeftLowerArm = { 25, 0, 0 } }), 0),
		with(hold, { t = 0.68, ease = "Sine", dir = "InOut", UpperTorso = { -7, -2, 0 }, Head = { 13, 0, 0 }, RightUpperArm = { 178, 0, 10 }, RightLowerArm = { 4, 0, 0 }, LeftLowerArm = { 28, 0, 0 } }),
		crouch(with(hold, { t = 0.94, ease = "Quint", dir = "Out", UpperTorso = { -3, 0, 0 }, Head = { 8, 0, 0 }, RightUpperArm = { 168, 0, 8 }, RightLowerArm = { 16, 0, 0 } }), 12),
		crouch(with(hold, { t = 1.04, ease = "Sine", dir = "InOut", UpperTorso = { -9, 0, 0 }, Head = { 15, 0, 0 }, RightUpperArm = { 182, 0, 6 }, RightLowerArm = { 0, 0, 0 }, LeftUpperArm = { -14, 0, -30 }, LeftLowerArm = { 40, 0, 0 } }), 0),
		with(hold, { t = 1.2, ease = "Sine", dir = "InOut" }),
	}
	for _, ts in ipairs({ 1.80, 2.50, 3.20 }) do -- she throws each strike: lift, chop on the frame, back to the hold
		table.insert(poses, with(hold, { t = ts - 0.1, ease = "Quint", dir = "In", RightUpperArm = { 181, 0, 8 }, RightLowerArm = { 2, 0, 0 }, UpperTorso = { -8, 0, 0 } }))
		table.insert(poses, with(hold, { t = ts + 0.01, ease = "Sine", dir = "Out", RightUpperArm = { 156, 0, 8 }, RightLowerArm = { 24, 0, 0 }, UpperTorso = { 2, 0, 0 }, Head = { 4, 0, 0 } }))
		table.insert(poses, with(hold, { t = ts + 0.32, ease = "Sine", dir = "InOut" }))
	end
	local tail = {
		crouch(with(hold, { t = 3.9, ease = "Sine", dir = "InOut" }), 0),
		crouch({ t = 4.3, ease = "Quint", dir = "In", UpperTorso = { -16, 0, 0 }, Head = { 20, 0, 0 }, RightUpperArm = { 190, 0, 6 }, RightLowerArm = { 0, 0, 0 }, RightHand = { -100, 0, 0 },
			LeftUpperArm = { 186, 0, -6 }, LeftLowerArm = { 0, 0, 0 } }, 0, 0.05),
		crouch({ t = 4.4, ease = "Sine", dir = "Out", UpperTorso = { 26, 0, 0 }, Head = { -10, 0, 0 }, RightUpperArm = { 40, 0, 6 }, RightLowerArm = { 10, 0, 0 }, RightHand = { -52, 0, 0 },
			LeftUpperArm = { 40, 0, -6 }, LeftLowerArm = { 10, 0, 0 } }, 34),
		crouch({ t = 4.52, ease = "Sine", dir = "InOut", UpperTorso = { 32, 0, 0 }, Head = { -14, 0, 0 }, RightUpperArm = { 22, 0, 8 }, RightLowerArm = { 14, 0, 0 }, RightHand = { -40, 0, 0 },
			LeftUpperArm = { 22, 0, -8 }, LeftLowerArm = { 14, 0, 0 } }, 38),
		crouch({ t = 4.9, ease = "Sine", dir = "InOut", UpperTorso = { 24, 0, 0 }, Head = { -6, 0, 0 }, RightUpperArm = { 28, 0, 8 }, RightLowerArm = { 12, 0, 0 }, RightHand = { -30, 0, 0 },
			LeftUpperArm = { 28, 0, -8 }, LeftLowerArm = { 12, 0, 0 } }, 32),
		crouch({ t = 5.7, UpperTorso = { 0, 0, 0 }, Head = { 0, 0, 0 }, RightUpperArm = { 0, 0, 0 }, RightLowerArm = { 0, 0, 0 }, RightHand = { 0, 0, 0 },
			LeftUpperArm = { 0, 0, 0 }, LeftLowerArm = { 0, 0, 0 } }, 0),
	}
	for _, p in ipairs(tail) do table.insert(poses, p) end
	gestureClip = Anim.clipFromPoses({
		length = Fx.GESTURE_LENGTH, loop = false, poses = poses,
		markers = { { t = 0.25, name = "HandUp" }, { t = 1.0, name = "CallEnd" }, { t = 4.4, name = "Verdict" } },
	})
	return gestureClip
end

----------------------------------------------------------------------------------------------------
-- the demo: Workspace.VFXDemoStage, test data, the contract of the demo runner
----------------------------------------------------------------------------------------------------
--[[ Where the zone lies on the stage: its centre is 36 studs straight in front of the stage's Caster (the Warden), so
	the court runs from 16 to 56 studs in front of her.  Why there: the ability is thrown at range (she stands outside
	her own zone), a player who spawns at the stage looks along the same lane the other five demos use and has the
	whole court and the storm above it in frame from the Caster's side, and the stage's own Target (14 studs out) stays
	2 studs outside the edge: it is not hit and no other demo's rig is touched.  The module brings its own targets
	(clones of the stage's Target) and two covers, in its own model, and takes them away again. ]]
Fx.PROPS_NAME = "TempestVerdictProps"
Fx.ZONE_AHEAD = 36
Fx.TEST = { -- studs from the zone centre, in the stage's frame (+Z is toward the Warden)
	marks = { Vector3.new(7, 0, 5), Vector3.new(-9, 0, -4), Vector3.new(3, 0, -12) },
	dummies = { Vector3.new(7, 0, 5), Vector3.new(-9, 0, -4), Vector3.new(3, 0, -12), Vector3.new(-4, 0, 9), Vector3.new(13, 0, -6), Vector3.new(-25, 0, 6) },
	covers = { { Vector3.new(14, 2.5, 12), Vector3.new(9, 5, 1.5), 35 }, { Vector3.new(-13, 2, -13), Vector3.new(4, 4, 4), 10 } },
}

-- the stage's frame on the floor (CFrame) and the stage, or nil
local function stageFrame(): (CFrame?, Instance?)
	local st = workspace:FindFirstChild("VFXDemoStage")
	if not st then return nil, nil end
	local o = st:GetAttribute("Origin")
	if typeof(o) == "CFrame" then return o, st end
	local c = st:FindFirstChild("Caster")
	if c and (c:IsA("Model") or c:IsA("BasePart")) then
		local p = c:GetPivot()
		local look = Vector3.new(p.LookVector.X, 0, p.LookVector.Z)
		local at = Vector3.new(p.Position.X, p.Position.Y - 3, p.Position.Z)
		return CFrame.lookAt(at, at + (look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1))), st
	end
	return nil, st
end
Fx.stageFrame = stageFrame

local function removeProps()
	local old = workspace:FindFirstChild(Fx.PROPS_NAME)
	if old then old:Destroy() end
end

local function props(Z: CFrame, st: Instance): Model
	local old = workspace:FindFirstChild(Fx.PROPS_NAME)
	if old then return old end
	local m = Instance.new("Model")
	m.Name = Fx.PROPS_NAME
	local targets = Instance.new("Folder")
	targets.Name = "Targets"
	targets.Parent = m
	local src = st:FindFirstChild("Target")
	if src and src:IsA("Model") then
		local y = src:GetPivot().Position.Y
		local warden = Z * Vector3.new(0, 0, Fx.ZONE_AHEAD)
		for i, p in ipairs(Fx.TEST.dummies) do
			local d = src:Clone()
			d.Name = "Target" .. i
			for _, x in ipairs(d:GetDescendants()) do
				if x:IsA("BasePart") then
					x.Anchored = true
					x.CanCollide, x.CanTouch, x.CanQuery = false, false, false
				elseif x:IsA("LuaSourceContainer") then
					x:Destroy()
				end
			end
			local g = Z * p
			d:PivotTo(CFrame.lookAt(Vector3.new(g.X, y, g.Z), Vector3.new(warden.X, y, warden.Z)))
			d.Parent = targets
		end
	end
	local cover = Instance.new("Folder")
	cover.Name = "Cover"
	cover.Parent = m
	for i, c in ipairs(Fx.TEST.covers) do
		local p = Instance.new("Part")
		p.Name = "Cover" .. i
		p.Anchored = true
		p.CanCollide = false
		p.Size = c[2]
		p.CFrame = Z * CFrame.new(c[1]) * CFrame.Angles(0, math.rad(c[3]), 0)
		p.Color = Color3.fromRGB(128, 120, 104)
		p.Material = Enum.Material.SmoothPlastic
		p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
		p.Parent = cover
	end
	m.Parent = workspace
	return m
end

-- when the last copy has ended the props go too (a little later, so that a replay keeps them)
Fx._idle = function()
	task.delay(1.2, function()
		if #running == 0 then removeProps() end
	end)
end

--[[ Runs the whole ability with test data on VFXDemoStage (or anywhere: opts.centre / opts.origin).
	opts: quality, speed, feel, elapsed (late start), cancelAt (seconds: interrupt the call), noHits (empty hit lists),
	      noMarks (the mark events never arrive), markLate (seconds every mark event arrives late), offset (Vector3: a
	      second copy somewhere else), caster = false (no gesture), props = false (no targets / covers), onCue.
	Returns the cast, or nil when there is no stage and no opts.centre. ]]
function Fx.demo(opts)
	opts = opts or {}
	local t = Fx.TEST
	local O, st = stageFrame()
	local off = opts.offset or Vector3.zero
	local Z
	if opts.centre then
		local c = typeof(opts.centre) == "CFrame" and opts.centre.Position or opts.centre
		Z = O and (O.Rotation + c) or CFrame.new(c)
	elseif O then
		Z = O * CFrame.new(0, 0, -Fx.ZONE_AHEAD)
	else
		return nil
	end
	local useStage = O ~= nil and st ~= nil and opts.centre == nil and off.Magnitude < 0.1
	local centre = Z.Position + off
	local origin = nil
	if opts.origin ~= false then
		origin = opts.origin or (opts.centre == nil and O and O.Position) or nil
		if origin then origin += off end
	end
	local caster = (useStage and opts.caster ~= false) and st:FindFirstChild("Caster") or nil
	local stageProps = (useStage and opts.props ~= false) and props(Z, st) or nil
	local targets = stageProps and stageProps:FindFirstChild("Targets")
	local cast = Fx.cast({
		centre = centre, origin = origin, caster = caster, elapsed = opts.elapsed, quality = opts.quality, feel = opts.feel,
		speed = opts.speed, onCue = opts.onCue, heart = opts.heart,
	})
	local function near(pos: Vector3, r: number)
		local list = {}
		if targets and not opts.noHits then
			for _, m in ipairs(targets:GetChildren()) do
				local p = m:IsA("Model") and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
				if p and (Vector3.new(p.Position.X, pos.Y, p.Position.Z) - pos).Magnitude <= r then table.insert(list, m) end
			end
		end
		return list
	end
	-- the "server": events on the cast clock, as the game's remotes would deliver them
	-- a remote that is older than `late` when this client joins the cast (opts.elapsed) was never sent to it
	local function serverAt(time: number, fn, late: number?)
		cast:_at(time, function()
			if not cast.cancelled then fn() end
		end, late)
	end
	if opts.cancelAt then
		cast:_at(opts.cancelAt, function() cast:cancel() end)
	end
	for i, tm in ipairs(T.marks) do
		local pos = (opts.marks and opts.marks[i] or (Z * t.marks[i])) + off
		if not opts.noMarks then
			serverAt(tm + (opts.markLate or 0), function() cast:mark(i, pos) end, T.fuse)
		end
		serverAt(tm + T.fuse + 0.001, function() cast:strike(i, near(pos, RS), pos) end, 0.25)
	end
	serverAt(T.verdict + 0.001, function() cast:verdict(near(centre, RZ)) end, 0.25)
	return cast
end

local function deadHandle()
	local none = function() end
	return { duration = 0, dead = true, Cancel = none, cancel = none, destroy = none, mark = none, strike = none, verdict = none, time = function() return 0 end }
end

local preloaded = false
function Fx.preload()
	if preloaded then return end
	preloaded = true
	Fx.build()
	local list = {}
	for _, name in ipairs(Fx.TEMPLATES) do
		local t = tpl(name)
		if t then table.insert(list, t) end
	end
	Kit.preload(list)
end

--[[ The demo runner's call: the whole ability with test data.  opts as Fx.demo, plus `from` (= elapsed).
	Returns a handle with `duration` (seconds of wall time until nothing is left) and Cancel(self, hard):
	Cancel() during the call (before 1.0 s) is the ability's own cancel (the ash fizzle, gone within 0.8 s);
	later, or with hard = true, the copy is removed at once.
	Soft failure: no stage (and no opts.centre) or no templates gives a warning and a dead handle, never an error. ]]
function Fx.play(opts)
	if typeof(opts) == "CFrame" then opts = { centre = opts.Position } end
	opts = table.clone(opts or {})
	opts.elapsed = opts.elapsed or opts.from
	local ok, built = pcall(Fx.build)
	if not ok or not built then
		warn("[DemoUltimate] the templates could not be built: " .. tostring(built))
		return deadHandle()
	end
	if not preloaded then task.spawn(Fx.preload) end
	local okc, cast = pcall(Fx.demo, opts)
	if not okc then
		warn("[DemoUltimate] " .. tostring(cast))
		return deadHandle()
	end
	if not cast then
		warn("[DemoUltimate] Workspace.VFXDemoStage (attribute Origin or a Caster) was not found and no opts.centre was given: nothing played")
		return deadHandle()
	end
	cast.duration = math.max(0, T.clear - (opts.elapsed or 0)) / (opts.speed or 1)
	return cast
end

-- Round reset: removes every copy of the ability at once, the module's props, and puts the camera feel back.
function Fx.reset()
	for _, c in ipairs(table.clone(running)) do c:_end() end
	removeProps()
	Kit.resetFeel()
end

-- Kit.estimate per stage template at a quality level (for the record's cost table)
function Fx.estimate(quality: number?)
	local out = {}
	for _, name in ipairs(Fx.TEMPLATES) do
		local t = tpl(name)
		if t then out[name] = Kit.estimate(t, quality or 3) end
	end
	return out
end

-- for VFXCapture (testing/capture-workflow.md)
Fx.capture = {
	centre = function()
		local O = stageFrame()
		return O and (O * CFrame.new(0, 6, -Fx.ZONE_AHEAD)).Position or Vector3.new(0, 6, 0)
	end,
	radius = RZ + 4, duration = T.clear, hit = T.verdict,
	frame = (function()
		local O = stageFrame()
		return O or CFrame.identity
	end)(),
}

return Fx
