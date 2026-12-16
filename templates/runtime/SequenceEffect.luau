--!nonstrict
--[[
	Runtime template: MULTI-STAGE SEQUENCE (ultimate, charged attack, summon, transformation, finisher).
	Part of the roblox-high-end-vfx-creator skill.  Copy, rename, replace the stages and their layers.
	Every number is a starting value; take real ones from categories/ultimates.md, categories/charge-ups.md,
	cinematic-sequences.md and your own timing table.

	Contract:
		Fx.KEY
		Fx.STAGES                          the timing table in code: one row per stage (name, start, what the player reads)
		Fx.build(force?)                   one template per stage under ReplicatedStorage.VFXSkill.Effects:
		                                   <KEY>-GATHER (loop), <KEY>-RELEASE (burst), <KEY>-SUSTAIN (loop), <KEY>-FINISH (burst)
		Fx.play(cf, opts) -> handle        client.  cf = centre on the ground, -Z = the way the caster faces.
		                                   opts.speed     below 1 = slow-motion review (see the note on loops below)
		                                   opts.quality   1..3
		                                   opts.feel      false = no camera feel
		                                   opts.onStage(name)   gameplay / sound hook, fired when a stage starts
		                                   handle.stage   name of the running stage
		                                   handle:Cancel()   stops at any stage and leaves nothing behind
		Fx.reset()                         cancels every running sequence and puts the camera feel back

	Why one template per stage: each stage can be reviewed, captured and scored alone, a stage can be cancelled without
	touching the next, and a later stage never inherits half-dead particles from an earlier one.

	Each stage must change at least two of: shape, scale, direction of motion, value, hue.  Here the stages are told
	apart by SHAPE first, so they still differ in a grey frame:
		GATHER   a low disc that closes: a tinted floor, rings that shrink, wisps flying in to a seed    ("get out")
		RELEASE  one frame of a white star, one ring out to the zone's edge                              ("it fired")
		SUSTAIN  a tall column: a coloured strip, puffs and streaks going up, the zone's floor lit       ("the zone is live")
		FINISH   the scale jump: a body 2.4 R wide and more, rings to 2.6 R, spray, then ember clouds    ("it is over")

	Rendering language (SKILL.md, "The references are the look as well as the bar"):
		textures     every particle layer and every beam draws a texture of the reference place, by id
		             (references/reference-textures.md).  The beams use beam strips of the place (their length runs
		             along the image's Y axis, which is what a Beam needs).
		own library  ONE own-library texture is left: A.T.caustic_strip on the FINISH dome.  A SurfaceAppearance needs a
		             colour map made for the mesh's UVs, and the place's textures did not work as one in our tests.
		numbers      each layer started from the reference layer named at the end of its first line, scaled by R, with
		             Brightness from the sprite-size table (particle-systems.md): the big FINISH sprites sit at 3 to 5.
		floor        every floor layer is a flat sprite (Direction Top, next to no speed, VelocityPerpendicular).  The
		             zone's edge is the same thin ring in GATHER and SUSTAIN, drawn at radius R: the warning shows the
		             true area.  (16877946118 draws its ring at 0.65 of the sprite's half-width, hence Size R / 0.65.)
		colour       the layers that ARE each stage (GATHER: MarkFill, InPuffs, InWisps, SeedMass; SUSTAIN: RisePuffs, ZoneFill;
		             FINISH: Blast, Billow, Tongues, Embers, Glitter) draw with a NEGATIVE LightEmission and a
		             saturated tint: colour with a dark rim on a daylight sky instead of white (particle-systems.md,
		             headline rule).  Two or three copies alive per spot.  A Beam cannot go below LightEmission 0
		             (the engine clamps it): the column strip draws at 0 with a saturated tint, and the puffs give it
		             its body.  Floor rings draw at 0 as tinted lines.  At LightEmission 0 keep Brightness LOW (1.5 to 4):
		             it multiplies the tint, and at 10 a violet ring is a white one.  Additive is kept for the thin and brief.
		dark         a dark partner per stage, on the floor or behind the core, 3 copies alive at most.
		neutral      no magic circle, no glyph, no theme prop.  Eleven reference effects, none gives more than a sixth.

	Clock: Kit.timeline drives the stages from Fx.STAGES.  To drive them from an animation instead, replace the
	timeline with VFXAnim.play(rig, clip, { onMarker = function(name) ... end }) (or Kit.syncToTrack for an
	AnimationTrack) and call the same stage functions from the marker names: the effect then survives hit-stop,
	speed changes and a cancelled animation.

	Slow-motion review: opts.speed slows the timeline, the burst stages and the loop stages (GATHER, SUSTAIN): since
	1.1.0 every stage loop is started with the cast's speed, so its particles, mesh elements and fades run at that
	speed too (1.0.0 ran the loop stages at real speed; self-test "SequenceEffect runs its stage loops at the cast's
	speed").  Above 1 the schedule of every stage runs faster and the particles stay at real speed (Kit.loop).

	Use and reactions (references/use-and-context.md): a staged effect is information for everyone near it.  The
	warning stage shows the true area and the release lands where and when the warning said.  Decide from the use
	card what varies and add it to opts.  Usual ones:
		interrupted   handle:Cancel() during GATHER needs its own short fizzle, never a warning without a release
		radius        the danger area is a build parameter; the ground mark and the release edge sit on it
		targets hit   a contact template spawned at each target that game code reports (opts.onStage tells you when)
		viewer        camera feel for the caster only; the target's view must show the warning clearly
	Film every reaction in both states from the same view (testing/visual-review.md section 2b).
]]
local RunService = game:GetService("RunService")
local VFXSkill = script:FindFirstAncestor("VFXSkill") or game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)

local Fx = { KEY = "TEMPLATE-SEQUENCE" }

-- the timing table.  Keep it the single source of truth: the code below reads its times from here.
Fx.STAGES = {
	{ name = "gather", t = 0.00, read = "it is charging: a low disc that closes inward" },
	{ name = "release", t = 0.90, read = "it fired: white star, ring out to the zone's edge" },
	{ name = "sustain", t = 0.96, read = "the zone is live: tall column, everything goes up" },
	{ name = "finish", t = 2.10, read = "it is over: the scale jump, then ember clouds that cool and thin" },
	{ name = "done", t = 4.40, read = "nothing left on screen" },
}

local R = 10 -- studs: radius of the zone on the ground; sizes below are ratios of it
local HGT = 26 -- studs: height of the sustain column
local CORE = 2.5 -- studs above the ground: where the charge gathers and the blast starts
-- Saturated on purpose: a negative LightEmission layer shows its tint as it is, a pale tint gives a pale effect.
local C = { core = "#fbf3ff", body = "#a84dff", edge = "#5a1fe6", deep = "#3a12b0", dark = "#0c0518", accent = "#ffd98a", smoke = "#2a2036" }
local RING = 1 / 0.65 -- Size factor that puts the thin ring texture (16877946118) at a given radius

local function tex(id: number): string
	return "rbxassetid://" .. id
end

local running = {} -- handles of sequences that have not finished

local function stageTime(name: string): number
	for _, s in ipairs(Fx.STAGES) do
		if s.name == name then return s.t end
	end
	error("SequenceEffect: no stage named " .. name)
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

function Fx.build(force: boolean?)
	local folder = effectsFolder()
	local have = folder:FindFirstChild(Fx.KEY .. "-GATHER")
	if have and not force then return have end

	---------------------------------------------------------------- GATHER (loop): low, inward.  Colour, but no bright fill yet.
	local gather = Kit.root(Fx.KEY .. "-GATHER")
	local gCore = Kit.attachment(gather.PrimaryPart, "Core", CFrame.new(0, CORE, 0))
	local gFloor = Kit.attachment(gather.PrimaryPart, "Floor", CFrame.new(0, 0.12, 0))
	-- A loop emitter shows its first particle 1 / Rate seconds after it starts (0.25 s at Rate 4): too late for a
	-- warning.  These three one-shots (no Loop key = fired by Kit.loop as the intro) put the zone's edge, a tinted
	-- floor and the first inward rings on screen on the first frame, so the warning has a body before the loops fill.
	Kit.emitter(gFloor, { Name = "Mark", Role = "primary", Tier = 1, Texture = tex(16877946118), -- thin ring; from LQ-FLAMECROWN "Circle12" (LightEmission 0 there too)
		Count = 2, Life = 0.7, Size = { { 0, R * RING * 0.6 }, { 0.25, R * RING }, { 1, R * RING } }, Transparency = { { 0, 0 }, { 0.5, 0.2 }, { 1, 1 } },
		Speed = 0.01, Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 3, ZOffset = 0.3 })
	Kit.emitter(gFloor, { Name = "MarkFill", Role = "primary", Tier = 1, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Count = 2, Life = { 0.95, 1.05 }, Size = { { 0, R * 1.2 }, { 0.2, R * 2.0 }, { 1, R * 2.2 } }, Transparency = { { 0, 0.25 }, { 0.7, 0.4 }, { 1, 1 } },
		Speed = 0.01, Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 4, ZOffset = 0.15 })
	Kit.emitter(gFloor, { Name = "MarkIn", Role = "primary", Tier = 1, Texture = tex(16877853821), Flipbook = "4x4", -- dotted arc rings; from R6-AURA floor "Circle1"
		Count = 3, Life = { 0.3, 0.5 }, Size = { { 0, R * 1.5 }, { 1, R * 0.15 } }, Transparency = { { 0, 0.2 }, { 0.85, 0.1 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Orientation = "VelocityPerpendicular",
		Color = { { 0, C.edge }, { 1, C.body } }, LE = 0, Brightness = 4, ZOffset = 0.35 })
	Kit.emitter(gFloor, { Name = "DarkFloor", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = tex(7216852031), -- textured smoke puff; from R6-AURA floor "Dark"
		Rate = 3, Life = 1, Size = { { 0, 0 }, { 0.2, R * 0.5 }, { 0.7, R * 1.0 }, { 1, R * 1.3 } }, Transparency = { { 0, 1 }, { 0.25, 0.55 }, { 0.6, 0.55 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -60, 60 }, Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0, ZOffset = 0.1 })
	Kit.emitter(gFloor, { Name = "ZoneEdge", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(16877946118), -- thin ring; from LQ-FLAMECROWN "Circle12"
		Rate = 4, Life = 0.8, Size = R * RING, Transparency = { { 0, 1 }, { 0.08, 0.1 }, { 0.5, 0.2 }, { 1, 1 } }, Speed = 0.01, RotSpeed = 40,
		Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 3, ZOffset = 0.3 })
	-- rings that SHRINK: the same sprite a reference grows, played backward, is the cheapest "inward" there is
	Kit.emitter(gFloor, { Name = "InRings", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(16877853821), Flipbook = "4x4", -- dotted arc rings; from R6-AURA floor "Circle1"
		Rate = 8, Life = { 0.4, 0.6 }, Size = { { 0, R * 1.5 }, { 1, R * 0.15 } }, Transparency = { { 0, 1 }, { 0.2, 0.15 }, { 0.85, 0.1 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Orientation = "VelocityPerpendicular",
		Color = { { 0, C.edge }, { 1, C.body } }, LE = 0, Brightness = 4, ZOffset = 0.35 })
	-- an emitter uses Shape only under a part: a sphere shell, particles born on it and sent inward
	local shell = Kit.carrier(gather, "GatherShell", CFrame.new(0, CORE, 0), Vector3.new(R * 1.4, R * 1.4, R * 1.4))
	Kit.emitter(shell, { Name = "InWisps", Role = "secondary", Tier = 1, Loop = true, Texture = tex(9732664178), Flipbook = "4x4", -- curly wisp flipbook; from LOVE-SKILL charge "lightning spark sprite sheet"
		Rate = 32, Life = { 0.3, 0.45 }, Size = { { 0, 0 }, { 0.3, R * 0.42 }, { 1, R * 0.12 } }, Speed = { R * 1.4, R * 2 },
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward", Orientation = "VelocityParallel", Rotation = 80,
		Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 1, 0.4 } }, Color = { { 0, C.edge }, { 1, C.body } }, LE = -0.5, Brightness = 8 })
	-- the inward BODY: puffs born on the shell that fly to the centre and shrink.  The wisps above are line work and
	-- too thin to read from 44 studs on their own; these give the warning its mass in the first half second.
	Kit.emitter(shell, { Name = "InPuffs", Role = "primary", Tier = 1, Loop = true, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-SAIYAN torso puffs
		Rate = 18, Life = { 0.35, 0.5 }, Size = { { 0, R * 0.1 }, { 0.3, R * 0.3 }, { 1, R * 0.1 } }, Speed = { R * 1.2, R * 1.8 },
		Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward", Rotation = { -180, 180 },
		Transparency = { { 0, 1 }, { 0.2, 0.1 }, { 0.8, 0.2 }, { 1, 1 } }, Color = { { 0, C.edge }, { 1, C.body } }, LE = -0.75, Brightness = 5 })
	Kit.emitter(shell, { Name = "InSquiggles", Role = "accent", Tier = 2, Loop = true, Texture = tex(13390196434), Flipbook = "4x4", FlipMode = "Loop", FlipFps = 26.5, FlipRandomStart = true, -- squiggle flipbook; from LOVE-SKILL charge "11613913346"
		Rate = 9, Life = { 0.35, 0.6 }, Size = R * 0.14, Speed = { R * 0.9, R * 1.4 }, Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward",
		Orientation = "VelocityParallel", Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.5, 0.38 }, { 1, 1 } }, Color = C.body, LE = 0.5, Brightness = 20 })
	Kit.emitter(shell, { Name = "InDots", Role = "accent", Tier = 1, Loop = true, Texture = tex(18450596124), -- tiny dot cluster; from LOVE-SKILL charge "Debrisflock"
		Rate = 14, Life = { 0.4, 0.55 }, Size = R * 0.12, Speed = { R * 0.9, R * 1.5 }, Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Inward",
		Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.3, 0.1 }, { 0.75, 0.4 }, { 1, 1 } }, Color = { { 0, C.body }, { 1, C.core } }, LE = 1, Brightness = 30 })
	-- what gathers: a smoke mass in the zone's colour (the reference draws this texture at LightEmission -4 and -10).
	-- Three copies alive; it grows over the stage because every copy grows.
	Kit.emitter(gCore, { Name = "SeedMass", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(7216852031), -- textured smoke puff; from ORB "Dark"
		Rate = 3, Life = 0.9, Size = { { 0, R * 0.2 }, { 0.4, R * 0.5 }, { 1, R * 0.9 } }, Transparency = { { 0, 1 }, { 0.25, 0.25 }, { 0.5, 0.15 }, { 0.8, 0.6 }, { 1, 1 } },
		Rotation = { -180, 180 }, RotSpeed = { -90, 90 }, Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.8, Brightness = 6, ZOffset = -1 })
	Kit.emitter(gCore, { Name = "Seed", Role = "accent", Tier = 1, Loop = true, Locked = true, Texture = tex(3052949762), -- horizontal lens flare; from ORB "Glare"
		Rate = 6, Life = { 0.3, 0.45 }, Size = { { 0, R * 0.25 }, { 1, R * 0.5 } }, Transparency = { { 0, 1 }, { 0.5, 0.35 }, { 1, 1 } },
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 5, ZOffset = 1 })
	Kit.light(gCore, { Name = "GatherLight", Tier = 2, Loop = true, Color = C.body, Range = R * 1.6, Peak = 1.5, In = 0.8, Out = 0.08 })

	---------------------------------------------------------------- RELEASE (burst): the readable "it fired" frame
	local release = Kit.root(Fx.KEY .. "-RELEASE")
	local rCore = Kit.attachment(release.PrimaryPart, "Core", CFrame.new(0, CORE, 0))
	local rFloor = Kit.attachment(release.PrimaryPart, "Floor", CFrame.new(0, 0.18, 0))
	Kit.emitter(rCore, { Name = "WhiteFrame", Role = "primary", Tier = 1, Texture = tex(107202748597502), -- spiky star flash; from MAINEXP "Flares8"
		Count = 2, Life = 0.1, Size = { { 0, R * 1.5 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0.5 } }, Rotation = { -180, 180 }, Color = C.core,
		LE = 1, Brightness = 5, ZOffset = 3 })
	Kit.emitter(rFloor, { Name = "ReleaseRing", Role = "secondary", Tier = 1, Texture = tex(88437270828540), -- soft ring with fringe; from ICESHOT-1 "particle10"
		Count = 2, Life = { 0.18, 0.28 }, Size = { { 0, 0 }, { 0.2, R * 0.65 }, { 0.4, R * 0.85 }, { 0.7, R * 1.0 }, { 1, R * 1.15 } },
		Transparency = { { 0, 0.1 }, { 0.3, 0.4 }, { 0.7, 0.75 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -136, 136 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 5, ZOffset = 0.4 })
	Kit.emitter(rFloor, { Name = "ReleaseShards", Role = "secondary", Tier = 2, Texture = tex(12043778355), -- radial shard streaks; from LOVE-SKILL "Shockwave2"
		Count = 3, Life = { 0.1, 0.3 }, Size = { { 0, 0 }, { 0.2, R * 0.75 }, { 0.4, R * 1.05 }, { 1, R * 1.35 } }, Transparency = { { 0, 0 }, { 0.8, 0.2 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } },
		LE = -0.4, Brightness = 5, ZOffset = 0.45 })
	Kit.light(rCore, { Name = "ReleaseLight", Tier = 2, Color = C.core, Range = R * 3, Peak = 6, In = 0.02, Hold = 0.03, Out = 0.2 })

	---------------------------------------------------------------- SUSTAIN (loop): a column.  Strips hold the shape, particles carry the motion.
	local sustain = Kit.root(Fx.KEY .. "-SUSTAIN")
	local base = Kit.attachment(sustain.PrimaryPart, "Base", CFrame.new(0, 0.2, 0))
	local top = Kit.attachment(sustain.PrimaryPart, "Top", CFrame.new(0, HGT, 0))
	local sFloor = Kit.attachment(sustain.PrimaryPart, "Floor", CFrame.new(0, 0.12, 0))
	Kit.beam(sustain.PrimaryPart, base, top, { Name = "ColumnDark", Role = "dark support", Tier = 1, Loop = true, Texture = tex(12251461261), -- soft fog strip; from GALACTIC-AURA "BeamWavey fog"
		TextureMode = "Stretch", TextureLength = 0.5, TextureSpeed = 1, Width0 = R * 1.8, Width1 = R * 1.3, WidthIn = 0.12, WidthOut = 0.2, FaceCamera = true,
		Transparency = { { 0, 0.5 }, { 0.6, 0.65 }, { 1, 1 } }, Color = C.dark, LE = 0, ZOffset = -1 })
	-- the column's colour: LightEmission 0 (a Beam cannot go lower) with a saturated tint, so it is violet on a
	-- daylight sky and still bright on a dark one
	Kit.beam(sustain.PrimaryPart, base, top, { Name = "Column", Role = "primary", Tier = 1, Loop = true, Texture = tex(1246346065), -- flowing strands strip; from AQUA-AURA "BeamWater greyscaled"
		TextureMode = "Stretch", TextureLength = 1, TextureSpeed = 1.6, Width0 = R * 2.0, Width1 = R * 1.4, WidthIn = 0.1, WidthOut = 0.18, FaceCamera = true,
		Transparency = { { 0, 0 }, { 0.67, 0.4 }, { 0.9, 1 }, { 1, 1 } }, Color = { { 0, C.body }, { 0.5, C.body }, { 1, C.edge } },
		LE = 0, Brightness = 1.5 })
	-- a thin hot core inside it: additive, narrow
	Kit.beam(sustain.PrimaryPart, base, top, { Name = "ColumnFlow", Role = "secondary", Tier = 2, Loop = true, Texture = tex(107728113301604), -- wavy streak tile (no alpha: additive only); from R6-AURA "steam beam"
		TextureMode = "Stretch", TextureLength = 0.5, TextureSpeed = 1.1, Width0 = R * 0.5, Width1 = R * 0.3, WidthIn = 0.1, WidthOut = 0.18,
		FaceCamera = true, Transparency = { { 0, 0.2 }, { 0.4, 0.5 }, { 0.8, 0.9 }, { 1, 1 } }, Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 1.5, ZOffset = 0.5 })
	Kit.emitter(sFloor, { Name = "ZoneShade", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = tex(448862775), -- soft glow ball; from ORB dark halo
		Rate = 2, Life = 1.2, Size = R * 1.3, Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.75, 0.4 }, { 1, 1 } }, Speed = 0.01,
		Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0, ZOffset = 0.1 })
	-- the zone's floor in its colour: on a white floor the edge ring alone is a hairline.  Two or three copies alive.
	Kit.emitter(sFloor, { Name = "ZoneFill", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Rate = 1.6, Life = { 1.4, 1.7 }, Size = { { 0, R * 1.8 }, { 1, R * 2.2 } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.75, 0.4 }, { 1, 1 } },
		Speed = 0.01, Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 4, ZOffset = 0.15 })
	Kit.emitter(sFloor, { Name = "ZoneEdge", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = tex(16877946118), -- thin ring; from LQ-FLAMECROWN "Circle12"
		Rate = 5, Life = 0.7, Size = R * RING, Transparency = { { 0, 1 }, { 0.08, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Speed = 0.01, RotSpeed = -70,
		Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 3, ZOffset = 0.3 })
	Kit.emitter(sFloor, { Name = "ZoneSwirl", Role = "secondary", Tier = 2, Loop = true, Locked = true, Texture = tex(139071870446239), -- thin swirling ring; from ICESHOT-1 "Untitled318_1"
		Rate = 5, Life = { 0.5, 0.8 }, Size = { { 0, R * 0.3 }, { 0.2, R * 0.65 }, { 0.6, R * 1.05 }, { 1, R * 1.25 } }, Transparency = { { 0, 1 }, { 0.5, 0.3 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -86, 86 }, Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 3, ZOffset = 0.35 })
	-- Box, not Cylinder: a Cylinder with Direction Top throws sideways (VFXKit.luau, note above Kit.emitter)
	local disc = Kit.carrier(sustain, "RiseDisc", CFrame.new(0, 0.6, 0), Vector3.new(R * 1.1, 0.4, R * 1.1))
	-- the column's body (negative LightEmission): puffs that are pulled up through the strip, a dozen alive over 26 studs
	Kit.emitter(disc, { Name = "RisePuffs", Role = "primary", Tier = 1, Loop = true, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-SAIYAN torso puffs
		Rate = 26, Life = { 0.4, 0.7 }, Size = { { 0, 0 }, { 0.09, R * 0.22 }, { 0.235, R * 0.43 }, { 1, R * 0.7 } },
		Transparency = { { 0, 1 }, { 0.03, 0.3 }, { 0.12, 0.1 }, { 0.5, 0.1 }, { 0.77, 0.3 }, { 0.91, 0.6 }, { 1, 1 } }, Speed = { 2, 6 },
		Accel = Vector3.new(0, HGT * 3, 0), Direction = "Top", Shape = "Box", Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 0.15, C.body }, { 1, C.edge } }, LE = -0.75, Brightness = 5 })
	Kit.emitter(disc, { Name = "Rise", Role = "secondary", Tier = 1, Loop = true, Texture = tex(8133845150), -- streak shards (no alpha: additive only); from LQ-SAIYAN tongues
		Rate = 45, Life = { 0.3, 0.5 }, Size = { { 0, 0 }, { 0.3, R * 0.3 }, { 1, 0 } }, Speed = { HGT * 1.2, HGT * 2 }, Spread = 2, Direction = "Top",
		Shape = "Box", Orientation = "VelocityParallel", Rotation = 90, Color = { { 0, C.body }, { 1, C.edge } }, LE = 1, Brightness = 3 })
	Kit.emitter(disc, { Name = "Motes", Role = "accent", Tier = 2, Loop = true, Texture = tex(100867778640864), Flipbook = "4x4", FlipRandomStart = true, -- small glowing blobs; from AQUA-PART "Glowing Water"
		Rate = 24, Life = { 0.6, 1.0 }, Size = { { 0, R * 0.03 }, { 1, R * 0.05 } }, Transparency = { { 0, 1 }, { 0.5, 0.25 }, { 1, 1 } }, Speed = { 6, 14 },
		Spread = 25, Direction = "Top", Shape = "Box", Color = C.accent, LE = 1, Brightness = 12 })
	-- a low Peak: on a pale floor a strong light is a white pool that washes the zone's colour out
	Kit.light(base, { Name = "ColumnLight", Tier = 2, Loop = true, Color = C.body, Range = R * 3, Peak = 1.5, In = 0.08, Out = 0.2 })

	---------------------------------------------------------------- FINISH (burst): the scale jump, then the residue that says it is over
	local finish = Kit.root(Fx.KEY .. "-FINISH")
	local fCore = Kit.attachment(finish.PrimaryPart, "Core", CFrame.new(0, CORE + 0.5, 0))
	local fFloor = Kit.attachment(finish.PrimaryPart, "Floor", CFrame.new(0, 0.15, 0))
	Kit.emitter(fFloor, { Name = "Scorch", Role = "dark support", Tier = 1, Texture = tex(16892247104), -- spiky starburst ring; from ARZIE-BLUE "darker one" (Impact21)
		Count = 3, Life = { 1.6, 2.2 }, Size = { { 0, R * 0.4 }, { 0.06, R * 1.3 }, { 0.16, R * 1.9 }, { 1, R * 2.3 } },
		Transparency = { { 0, 1 }, { 0.05, 0.25 }, { 0.5, 0.5 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0, ZOffset = 0.2 })
	-- the flash is additive and SMALLER than the body that follows it
	Kit.emitter(fCore, { Name = "FlashRays", Role = "accent", Tier = 1, Texture = tex(15501860320), -- radial ray burst (no alpha: additive only); from MAINEXP "Flare180New"
		Count = 1, Life = 0.1, Size = { { 0, R * 0.4 }, { 0.27, R * 1.3 }, { 1, R * 1.7 } }, Transparency = { { 0, 0 }, { 0.6, 0.25 }, { 1, 1 } },
		Rotation = { -180, 180 }, Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 3, ZOffset = 4 })
	Kit.emitter(fCore, { Name = "FlashStar", Role = "accent", Tier = 2, Texture = tex(18836944836), -- six-point lens flare (no alpha: additive only); from MAINEXP "Flare174New"
		Count = 1, Delay = 0.02, Life = 0.12, Size = { { 0, R * 0.5 }, { 0.27, R * 1.2 }, { 1, R * 1.6 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = C.core, LE = 1, Brightness = 4, ZOffset = 4 })
	Kit.emitter(fCore, { Name = "Glow", Role = "secondary", Tier = 1, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15" (LightEmission 0 there too)
		Count = 1, Life = { 0.3, 0.45 }, Size = { { 0, R * 0.5 }, { 0.2, R * 1.6 }, { 0.6, R * 2.5 }, { 1, R * 2.9 } },
		Transparency = { { 0, 0.35 }, { 0.12, 0.5 }, { 0.5, 0.72 }, { 1, 1 } }, Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 3, ZOffset = -2 })
	-- the body (negative LightEmission): three copies of a puff-to-ring flipbook in the middle, and cloud lobes thrown
	-- up and out around them, each at its own spot.  Together they cover several times what the column covered.
	Kit.emitter(fCore, { Name = "Blast", Role = "primary", Tier = 1, Texture = tex(87962185594365), Flipbook = "4x4", -- puff-to-ring flipbook; from MAINEXP "A"
		Count = 3, Delay = 0.02, Life = { 0.6, 0.8 }, Size = { { 0, R * 0.25 }, { 0.07, R * 0.7 }, { 0.18, R * 1.7 }, { 0.35, R * 2.1 }, { 1, R * 2.4 } },
		Transparency = { { 0, 1 }, { 0.02, 0 }, { 0.5, 0 }, { 0.72, 0.55 }, { 1, 1 } }, Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 0.12, C.body }, { 0.6, C.edge }, { 1, C.deep } }, LE = -0.5, Brightness = 4, ZOffset = 3 })
	Kit.emitter(fCore, { Name = "Billow", Role = "primary", Tier = 1, Texture = tex(619393574), -- photographic cumulus cloud; from LOVE-SKILL "bg-clouds"
		Count = 8, Delay = 0.03, Life = { 0.7, 1.0 }, Size = { { 0, R * 0.4 }, { 0.12, R * 1.0 }, { 0.35, R * 1.35 }, { 1, R * 1.6 } },
		Transparency = { { 0, 1 }, { 0.03, 0.05 }, { 0.5, 0.1 }, { 0.75, 0.55 }, { 1, 1 } }, Speed = { R * 2, R * 6 }, Drag = 5, Spread = 85,
		Direction = "Top", Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
		Color = { { 0, C.body }, { 0.4, C.body }, { 1, C.edge } }, LE = -0.8, Brightness = 6, ZOffset = 2 })
	-- A curved mesh takes Kit.surface (a SurfaceAppearance follows the mesh UVs; a Decal does not).  It needs an
	-- Edit-mode build, cannot scroll (Spin moves the pattern) and fades as a whole.  The dome is the one layer that
	-- shows the blast's volume from every camera angle, the top view included.
	local dome = Kit.mesh(finish, "dome", { Name = "Dome", Role = "secondary", Tier = 1, Scale = R * 1.5, CFrame = CFrame.new(0, 0, 0),
		Duration = 0.4, Scale0 = 0.2, Scale1 = 1, Ease = "outQuint", FadeOut = 0.24, Spin = { 0, 90, 0 } })
	Kit.surface(dome, { Texture = A.T.caustic_strip, Color = C.body, Emissive = 6 })
	Kit.emitter(fFloor, { Name = "ShockRing", Role = "secondary", Tier = 1, Texture = tex(133650067075481), -- crisp ring with inner fringe; from ICESHOT-1 "particle12"
		Count = 2, Life = { 0.25, 0.4 }, Size = { { 0, R * 0.3 }, { 0.2, R * 1.45 }, { 0.4, R * 1.9 }, { 0.7, R * 2.25 }, { 1, R * 2.6 } },
		Transparency = { { 0, 0.2 }, { 0.3, 0.5 }, { 0.7, 0.8 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -76, 76 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.accent } }, LE = 1, Brightness = 5, ZOffset = 0.4 })
	Kit.emitter(fFloor, { Name = "GroundBurst", Role = "secondary", Tier = 2, Texture = tex(16892247104), -- spiky starburst ring; from ARZIE-BLUE "Impact21"
		Count = 3, Life = { 0.25, 0.55 }, Size = { { 0, 0 }, { 0.2, R * 0.8 }, { 0.4, R * 1.45 }, { 0.7, R * 1.9 }, { 1, R * 2.05 } },
		Transparency = { { 0, 1 }, { 0.15, 0.1 }, { 0.5, 0.45 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.4, Brightness = 5, ZOffset = 0.5 })
	Kit.emitter(fFloor, { Name = "Crescents", Role = "residue", Tier = 3, Texture = tex(17388445951), -- thin crescent; from MAINEXP "Crescent1"
		Count = 5, Life = { 0.8, 1.3 }, Size = { { 0, R * 0.3 }, { 0.1, R * 0.7 }, { 0.28, R * 1.85 }, { 0.4, R * 2.25 }, { 1, R * 2.7 } },
		Transparency = { { 0, 1 }, { 0.1, 0.35 }, { 1, 1 } }, Speed = 0.01, Spread = 12, Rotation = { -180, 180 }, RotSpeed = { 100, 240 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 3, ZOffset = 1 })
	-- the spray leaves upward and outward (a cone around Top), so none of it is born under the floor
	Kit.emitter(fCore, { Name = "Tongues", Role = "secondary", Tier = 1, Texture = tex(104334902927330), Flipbook = "4x4", FlipFps = 21, FlipRandomStart = true, -- splash blots; from ICESHOT-1 "Fire69"
		Count = 14, Life = { 0.4, 0.7 }, Size = { { 0, 0 }, { 0.15, R * 0.48 }, { 0.4, R * 0.7 }, { 1, R * 0.9 } },
		Transparency = { { 0, 0 }, { 0.2, 0.05 }, { 0.5, 0.2 }, { 0.75, 0.65 }, { 1, 1 } }, Speed = { R * 4.5, R * 8 }, Drag = 5.15, Spread = 85,
		Direction = "Top", Rotation = -90, Orientation = "VelocityParallel", Squash = { { 0, 0 }, { 0.2, 0.29 }, { 1, 0.6 } },
		Color = { { 0, C.body }, { 0.6, C.edge }, { 1, C.edge } }, LE = -0.3, Brightness = 5, ZOffset = 1 })
	Kit.emitter(fCore, { Name = "Sparks", Role = "accent", Tier = 1, Texture = tex(124005197513236), -- off-centre blurred dot; from ARZIE-BLUE "Off centered blurred dot"
		Count = 40, Life = { 0.5, 1.1 }, Size = { { 0, R * 0.16 }, { 0.2, R * 0.11 }, { 0.4, R * 0.07 }, { 1, 0 } }, Speed = { R * 4, R * 9 }, Drag = 7,
		Spread = 85, Direction = "Top", Accel = Vector3.new(0, -14, 0), Orientation = "VelocityParallel",
		Color = { { 0, C.core }, { 0.3, C.accent }, { 1, C.edge } }, LE = 1, Brightness = 15 })
	-- residue with COLOUR: ember clouds that drift out of the body and cool from violet to deep blue while they thin,
	-- and a glitter of speckles that falls through them.  Smoke is the thin dark partner behind, not the residue itself.
	Kit.emitter(fCore, { Name = "Embers", Role = "residue", Tier = 1, Texture = tex(619393574), -- photographic cumulus cloud; from LOVE-SKILL "bg-clouds"
		Count = 7, Delay = 0.1, Life = { 1.5, 2.2 }, Size = { { 0, R * 0.35 }, { 0.15, R * 0.85 }, { 0.5, R * 1.1 }, { 1, R * 1.25 } },
		Transparency = { { 0, 1 }, { 0.1, 0.25 }, { 0.45, 0.4 }, { 0.8, 0.75 }, { 1, 1 } }, Speed = { R * 2.5, R * 5.5 }, Drag = 4.5,
		Accel = Vector3.new(0, 2, 0), Spread = 85, Direction = "Top", Rotation = { -180, 180 }, RotSpeed = { -25, 25 },
		Color = { { 0, C.body }, { 0.3, C.edge }, { 1, C.deep } }, LE = -0.8, Brightness = 5, ZOffset = 0.5 })
	Kit.emitter(fCore, { Name = "Glitter", Role = "residue", Tier = 2, Texture = tex(105900768863906), -- glitter speckle cloud; from LOVE-SKILL "Images/Cloud" (speckle twin)
		Count = 8, Delay = 0.08, Life = { 1.2, 1.9 }, Size = { { 0, R * 0.3 }, { 0.3, R * 0.6 }, { 1, R * 0.8 } },
		Transparency = { { 0, 1 }, { 0.1, 0 }, { 0.6, 0.3 }, { 1, 1 } }, Speed = { R * 3, R * 7 }, Drag = 5, Accel = Vector3.new(0, -3, 0),
		Spread = 85, Direction = "Top", Rotation = { -180, 180 }, Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.9, Brightness = 8, ZOffset = 1 })
	Kit.emitter(fCore, { Name = "Smoke", Role = "residue", Tier = 2, Texture = tex(11799607237), Flipbook = "8x8", -- smoke puff flipbook; from ARZIE-BLUE "darker one" (Cut Smoke)
		Count = 6, Delay = 0.1, Life = { 1.0, 1.7 }, Size = { { 0, R * 0.1 }, { 0.2, R * 0.45 }, { 0.4, R * 0.7 }, { 1, R * 0.9 } },
		Transparency = { { 0, 0.5 }, { 0.4, 0.65 }, { 1, 1 } }, Speed = { R * 3, R * 7 }, Drag = 5, Accel = Vector3.new(0, 3, 0), Spread = 85,
		Direction = "Top", Rotation = { -180, 180 }, RotSpeed = { -30, 30 }, Color = C.smoke, LE = 0, ZOffset = -1 })
	Kit.emitter(fCore, { Name = "Flecks", Role = "residue", Tier = 3, Texture = tex(18450596124), -- tiny dot cluster; from LOVE-SKILL "Debrisflock"
		Count = 18, Delay = 0.1, Life = { 1.2, 1.9 }, Size = R * 0.14, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 0.5, 0.65 }, { 0.75, 0.2 }, { 1, 1 } },
		Speed = { R * 2, R * 6 }, Drag = 5, Accel = Vector3.new(0, 2, 0), Spread = 85, Direction = "Top", Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 1, C.accent } }, LE = 1, Brightness = 20 })
	Kit.light(fCore, { Name = "FinishLight", Tier = 2, Color = C.body, Range = R * 4, Peak = 7, In = 0.02, Hold = 0.05, Out = 0.4 })

	store(folder, release)
	store(folder, sustain)
	store(folder, finish)
	return store(folder, gather)
end

function Fx.play(cf: CFrame, opts)
	opts = opts or {}
	local speed = opts.speed or 1
	local feel = opts.feel ~= false and speed >= 1 and RunService:IsClient()
	local folder = effectsFolder()
	Fx.build()

	local h = { stage = "gather", cancelled = false, finished = false }
	local loops = {} -- [stage name] = Kit.loop handle
	local bursts = {} -- Kit.spawn handles
	local fading = {} -- every loop this play started: a softly stopped one still owns particles until they die

	local function startLoop(name: string, key: string)
		local inst = folder[Fx.KEY .. "-" .. key]:Clone()
		inst:PivotTo(cf)
		inst.Parent = Kit.container()
		-- speed: a loop knows no speed but the one it is given.  Without it a stage loop of a slowed cast runs at real
		-- speed (its mesh elements, Drift / Gravity / Spin and its particles), which 1.0.0 of this template did.
		loops[name] = Kit.loop(inst, { quality = opts.quality, speed = speed, onDone = function() inst:Destroy() end })
		table.insert(fading, loops[name])
	end
	local function stopLoop(name: string, hard: boolean?)
		local l = loops[name]
		if l then
			loops[name] = nil
			l:Stop(hard)
		end
	end
	local function burst(key: string)
		table.insert(bursts, Kit.spawn(folder[Fx.KEY .. "-" .. key], cf, { quality = opts.quality, speed = speed }))
	end
	local function enter(name: string)
		h.stage = name
		if opts.onStage then task.spawn(opts.onStage, name) end
	end

	local tl = Kit.timeline()
	tl:at(stageTime("gather"), function()
		enter("gather")
		startLoop("gather", "GATHER")
	end)
	tl:at(stageTime("release"), function()
		enter("release")
		stopLoop("gather") -- soft: the inflow particles that are already flying finish their path into the flash
		burst("RELEASE")
		if feel then Kit.shake(0.25, 0.2) end
	end)
	tl:at(stageTime("sustain"), function()
		enter("sustain")
		startLoop("sustain", "SUSTAIN")
	end)
	tl:at(stageTime("finish"), function()
		enter("finish")
		stopLoop("sustain")
		burst("FINISH")
		if feel then
			Kit.shake(0.6, 0.45)
			Kit.fovPunch(5, 0.04, 0.4)
			Kit.flash({ Brightness = 0.18, Tint = C.body, In = 0.02, Out = 0.3 })
		end
	end)
	tl:at(stageTime("done"), function()
		h.stage = "done"
		h.finished = true
		local i = table.find(running, h)
		if i then table.remove(running, i) end
		if opts.onStage then task.spawn(opts.onStage, "done") end
	end)
	local clock = tl:play({ speed = speed })

	function h.Cancel(self)
		if self.cancelled or self.finished then return end
		self.cancelled = true
		clock:Cancel()
		for name in pairs(table.clone(loops)) do stopLoop(name, true) end
		-- a stage that was already fading out after its soft stop goes too, so a cancel leaves nothing behind
		for _, l in ipairs(fading) do l:Stop(true) end
		for _, b in ipairs(bursts) do b:Cancel(true) end
		local i = table.find(running, self)
		if i then table.remove(running, i) end
		self.stage = "cancelled"
	end
	table.insert(running, h)
	return h
end

function Fx.reset()
	for _, h in ipairs(table.clone(running)) do h:Cancel() end
	Kit.resetFeel()
end

Fx.capture = { centre = Vector3.new(0, 8, 0), radius = R * 2.6, duration = 4.8 }

return Fx
