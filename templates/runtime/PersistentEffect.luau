--!nonstrict
--[[
	Runtime template: PERSISTENT EFFECT worn by a character or placed in the world (aura, held orb, status effect,
	ambient zone).  Part of the roblox-high-end-vfx-creator skill.  Copy, rename, replace the layers.
	Every number is a starting value; take real ones from the category guide and your timing table.

	Contract:
		Fx.KEY
		Fx.build(force?) -> Model           template under ReplicatedStorage.VFXSkill.Effects (run in Edit mode, save)
		Fx.start(target, opts) -> handle    client.  target = character Model, BasePart or CFrame.
		                                    opts.quality (1..3), opts.offset (CFrame from the target, default identity),
		                                    opts.speed (below 1 = slow-motion review of startup, loop and shutdown),
		                                    opts.skin = false (no per-limb cells on a character)
		                                    opts.skinExtra = { BasePart, ... } (parts to dress besides the character's
		                                    own limbs: a held weapon gets no cell unless it is named here)
		                                    handle:Stop(hard?)   soft: outro, then waits for the last particle; hard: at once
		                                    handle:Surge()       short swell on top of the loop
		                                    handle.instance, handle.stopped
		Fx.stop(target, hard?)              same as the handle, found by target
		Fx.estimate(target?, quality?)      cost with the skin cells counted (Kit.estimate of the main template alone
		                                    does not see them)
		Fx.reset()                          hard-stops everything this module started

	Phases (animation-and-timing.md): startup = the one-shot layers (no Loop / Outro) fired by Kit.loop as the intro;
	steady = the Loop layers; shutdown = Loop layers switch off and the Outro layers fire.
	Give the loop layers unequal lifetimes and rates so no common period shows.

	Rendering language (SKILL.md, "The references are the look as well as the bar"; the worked pattern is examples/DemoAura.md):
		five tiers   SKIN on the limbs, VOLUME around the figure, FLOOR under it, ORBIT turning around it, SPARKLE.
		             An aura that is only "something at the feet and a ring" does not own its subject; each tier below
		             is a block of its own, so a copy can swap one tier without touching the others.
		skin         a character gets one invisible cell per limb (template <KEY>-LIMB): the cell is resized to the limb,
		             welded to it and emits from its surface, so the light follows every pose.  The head gets none (the
		             face stays clear).  A BasePart or CFrame target has no limbs: there the other four tiers carry it.
		textures     every layer draws a texture of the reference place, by id (references/reference-textures.md).
		             No own-library texture is used: the soft glow (14045123768) is the place's plain one.
		numbers      each layer started from the reference layer named at the end of its first line.  The references
		             are auras on a 5.5 stud character, so most sizes carry over 1:1 as a ratio of H.
		dark         the dark partner is a shade on the floor and thin wisps BEHIND the figure (negative ZOffset): it
		             draws the outline on a bright sky and never covers the body.
		colour       the layers that ARE the aura (Mantle, Puffs, SkinWisps, FloorPool, OrbitArcs) draw with a NEGATIVE
		             LightEmission and a saturated tint: they keep their colour on a daylight sky and a white floor
		             and get a dark rim instead of burning out to white (particle-systems.md, headline rule).  Keep
		             two or three copies alive per spot, or the rims stack to ink.  The floor rings draw at
		             LightEmission 0 (a tinted line) with a LOW Brightness: it multiplies the tint, at 10 a blue ring is white.  Additive (LightEmission 1) is
		             kept for what is thin or brief: risers, motes, glints, the startup star.
		never still  every loop layer is born, moves and dies inside 0.2 to 2 s; nothing sits there and turns.
		neutral      no theme prop, no sigil, no glyph.  Twelve reference effects, none gives more than a quarter.

	What follows what: every carrier is welded to the target (Kit.weld), and an emitter with Locked = true keeps its
	particles on the body; one with Locked = false leaves them behind as the character moves (the wisps, puffs,
	risers and motes here stream behind).  Decide that per layer and write it in the layer table.
	The floor tier lies FEET studs below the root part and rides with the character: a layer that must stay on the
	floor while the character jumps needs its own carrier that you place every frame.

	Use and reactions (references/use-and-context.md): an always-on effect dresses its wearer and tells state.  It
	must never hide the face, the weapon or the silhouette, and it needs at least one reaction.  Usual ones:
		movement      idle / moving / airborne from the humanoid: world-space layers (Locked = false) stream behind,
		              a streak group switches on at speed, the ground layer hides in the air
		intensity     a level from game code (stacks, charge, low health): each step adds or changes a shape; change
		              Rate or enable extra Loop layers on the live instance, do not restart the loop
		surge         handle:Surge() below is the scaffold's one reaction: a swell on a gameplay event
		ending soon   a visible change before a timed buff runs out
	Film each reaction in both states from the same view, on a walking rig (testing/visual-review.md section 2b).
]]
local VFXSkill = script:FindFirstAncestor("VFXSkill") or game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Fx = { KEY = "TEMPLATE-PERSISTENT" }

local H = 5.5 -- studs: height of the body the effect frames (an R15 character is about 5.5)
local FEET = H * 0.58 -- studs from the root part down to the floor (a standing R15 HumanoidRootPart is that high)
-- Saturated on purpose: a negative LightEmission layer shows its tint as it is, a pale tint gives a pale aura.
local C = { core = "#eafaff", body = "#2f9dff", edge = "#1b46f0", deep = "#1226b8", dark = "#04101f", accent = "#fff3c4" }

local function tex(id: number): string
	return "rbxassetid://" .. id
end

local active = {} -- [target] = handle
local running = {} -- every handle that still owns instances (running or playing its outro)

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
end

function Fx.build(force: boolean?): Model
	local folder = effectsFolder()
	local old = folder:FindFirstChild(Fx.KEY)
	if old and not force then return old end
	local root = Kit.root(Fx.KEY) -- the root sits at the body's centre (HumanoidRootPart)
	local body = Kit.attachment(root.PrimaryPart, "Body")
	-- flat sprites: Direction Top with next to no speed and VelocityPerpendicular lays a sprite on the attachment's XZ plane
	local feet = Kit.attachment(root.PrimaryPart, "Feet", CFrame.new(0, -FEET + 0.12, 0))
	-- the rising puffs are born at knee height: born at the chest they gather around the head and hide the face
	local low = Kit.attachment(root.PrimaryPart, "Low", CFrame.new(0, -H * 0.3, 0))
	-- an emitter only uses Shape when its parent is a part: the shell is the box of air the figure stands in
	local shell = Kit.carrier(root, "Shell", CFrame.new(0, -FEET + H * 0.5, 0), Vector3.new(H * 0.62, H * 0.95, H * 0.45))
	-- the wrap is WIDER than the figure (an R15 body with its arms is about 0.75 H wide): what is born in it shows
	-- beside the torso, between arm and leg and around the knees, not only above the shoulders
	local wrap = Kit.carrier(root, "Wrap", CFrame.new(0, -FEET + H * 0.48, 0), Vector3.new(H * 1.05, H * 0.85, H * 0.5))

	---------------------------------------------------------------- STARTUP (one-shots): one clear "it switched on" moment
	Kit.emitter(feet, { Name = "StartRing", Role = "primary", Tier = 1, Texture = tex(16877839414), Flipbook = "4x4", -- thin ring outlines; from KING-AURA "Circle2"
		Count = 3, Life = { 0.35, 0.5 }, Size = { { 0, 0 }, { 0.2, H * 0.35 }, { 0.4, H * 0.7 }, { 0.7, H * 1.2 }, { 1, H * 1.7 } },
		Transparency = { { 0, 1 }, { 0.1, 0.2 }, { 0.5, 0.55 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = 25,
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 8, ZOffset = 0.3 })
	Kit.emitter(body, { Name = "StartStar", Role = "accent", Tier = 1, Texture = tex(73245886600206), -- four-point glint; from KING-AURA "Bright Gleaming Star"
		Count = 1, Life = 0.2, Size = { { 0, H * 0.9 }, { 0.4, H * 0.55 }, { 1, 0 } }, Rotation = 25, Color = C.core,
		LE = 1, Brightness = 10, ZOffset = 2 })
	Kit.emitter(shell, { Name = "StartRise", Role = "secondary", Tier = 2, Texture = tex(8133845150), -- streak shards (no alpha: additive only); from LQ-SAIYAN tongues
		Count = 28, Life = { 0.2, 0.5 }, Size = { { 0, 0 }, { 0.3, H * 0.22 }, { 1, 0 } }, Speed = { H, H * 4 }, Accel = Vector3.new(0, H * 45, 0),
		Drag = 10, Spread = 180, Shape = "Box", Orientation = "VelocityParallel", Rotation = 90,
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 15 })

	---------------------------------------------------------------- STEADY, dark partner (grounds and outlines, never covers)
	-- 2 to 3 copies alive, not more: dark sprites stack to an opaque disc very quickly.
	Kit.emitter(feet, { Name = "FloorShade", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = tex(448862775), -- soft glow ball; from ORB dark halo
		Rate = 1, Life = { 2.2, 2.8 }, Size = H * 0.85, Transparency = { { 0, 1 }, { 0.25, 0.25 }, { 0.75, 0.25 }, { 1, 1 } }, Speed = 0.01,
		Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0, ZOffset = 0.1 })
	-- the black twin of the Puffs below, as the reference pairs them; pushed behind the figure.  Thin: the volume
	-- layers carry their own dark rim now, the twin only firms the outline on a bright sky.
	Kit.emitter(low, { Name = "BackWisps", Role = "dark support", Tier = 2, Loop = true, Locked = false, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-FIREFIST black twin
		Rate = 4, Life = { 0.5, 1 }, Size = { { 0, 0 }, { 0.09, H * 0.25 }, { 0.235, H * 0.5 }, { 1, H * 0.8 } },
		Transparency = { { 0, 1 }, { 0.06, 0.7 }, { 0.16, 0.5 }, { 0.5, 0.45 }, { 0.82, 0.65 }, { 1, 1 } }, Accel = Vector3.new(0, H * 1.5, 0),
		Rotation = { -180, 180 }, Color = C.dark, LE = 0, ZOffset = -3 })

	---------------------------------------------------------------- STEADY, VOLUME: the coloured air the figure stands in (negative LightEmission)
	-- Mantle: slow smoke masses born anywhere in the wrap box and pushed a stud back (ZOffset), so torso, arms and
	-- legs stand in front of a body of colour and stay readable.  About five alive, spread over the box.
	Kit.emitter(wrap, { Name = "Mantle", Role = "primary", Tier = 1, Loop = true, Locked = false, Texture = tex(7216852031), -- textured smoke puff; from R6-AURA "aura / Dark" (there LightEmission -4)
		Rate = 5, Life = { 0.9, 1.2 }, Size = { { 0, H * 0.14 }, { 0.25, H * 0.34 }, { 1, H * 0.46 } },
		Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.5, 0.25 }, { 0.75, 0.5 }, { 1, 1 } }, Speed = { 0.3, 1 }, Accel = Vector3.new(0, H * 0.5, 0),
		Spread = 180, Shape = "Box", Rotation = { -180, 180 }, RotSpeed = { -60, 60 },
		Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.6, Brightness = 6, ZOffset = -1.0 })
	-- the plain soft light behind everything; LightEmission 0 as in the reference, so it tints and does not whiten
	Kit.emitter(body, { Name = "Glow", Role = "secondary", Tier = 2, Loop = true, Locked = true, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Rate = 2, Life = { 0.9, 1.3 }, Size = { { 0, H * 0.75 }, { 1, H * 1.05 } }, Transparency = { { 0, 1 }, { 0.3, 0.72 }, { 0.7, 0.78 }, { 1, 1 } },
		Color = C.body, LE = 0, Brightness = 3, ZOffset = -4 })
	-- fast puffs born over the whole wrap box that rise and let go: short lives and a strong pull upward, so the
	-- volume is never still.  Born in the box (not at one point): they wrap the torso and the limbs.
	Kit.emitter(wrap, { Name = "Puffs", Role = "primary", Tier = 1, Loop = true, Locked = false, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-SAIYAN torso puffs
		Rate = 22, Life = { 0.25, 0.6 }, Size = { { 0, 0 }, { 0.09, H * 0.12 }, { 0.235, H * 0.24 }, { 1, H * 0.4 } },
		Transparency = { { 0, 1 }, { 0.03, 0.3 }, { 0.12, 0.15 }, { 0.5, 0.15 }, { 0.77, 0.3 }, { 0.91, 0.6 }, { 1, 1 } }, Speed = { 0.2, 1 },
		Accel = Vector3.new(0, H * 3, 0), Spread = 180, Shape = "Box", Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 0.1, C.body }, { 1, C.edge } }, LE = -0.75, Brightness = 5, ZOffset = -0.8 })
	Kit.emitter(shell, { Name = "Risers", Role = "secondary", Tier = 2, Loop = true, Locked = false, Texture = tex(8133845150), -- streak shards (additive only); from LQ-SAIYAN tongues
		Rate = 45, Life = { 0.2, 0.45 }, Size = { { 0, 0 }, { 0.3, H * 0.16 }, { 1, 0 } }, Speed = { H, H * 3 }, Accel = Vector3.new(0, H * 36, 0),
		Drag = 10, Spread = 180, Shape = "Box", Orientation = "VelocityParallel", Rotation = 90,
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 8 })

	---------------------------------------------------------------- STEADY, FLOOR: a stack of flat sprites, each with its own motion
	-- FloorPool is the colour ON the floor: on a white floor the rings alone are hairlines.  Three copies alive.
	Kit.emitter(feet, { Name = "FloorPool", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Rate = 1.5, Life = { 1.8, 2.2 }, Size = { { 0, H * 0.7 }, { 1, H * 1.0 } }, Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.75, 0.4 }, { 1, 1 } },
		Speed = 0.01, Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 4, ZOffset = 0.15 })
	Kit.emitter(feet, { Name = "FloorRing", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = tex(16877946118), -- thin ring; from LQ-FLAMECROWN "Circle12" (LightEmission 0 there too)
		Rate = 3, Life = 1, Size = H * 0.95, Transparency = { { 0, 1 }, { 0.08, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Speed = 0.01, RotSpeed = 60,
		Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 4, ZOffset = 0.3 })
	Kit.emitter(feet, { Name = "Ripples", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = tex(16877839414), Flipbook = "4x4", -- thin ring outlines; from KING-AURA "Circle2"
		Rate = 6, Life = { 0.8, 1.1 }, Size = { { 0, 0 }, { 0.2, H * 0.32 }, { 0.4, H * 0.64 }, { 0.7, H * 1.1 }, { 1, H * 1.6 } },
		Transparency = { { 0, 1 }, { 0.15, 0.3 }, { 0.5, 0.55 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = 25,
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 4, ZOffset = 0.25 })
	Kit.emitter(feet, { Name = "Swirl", Role = "secondary", Tier = 2, Loop = true, Locked = true, Texture = tex(13367229656), -- faint swirl arcs; from ARZIE-BLUE "New149"
		Rate = 5, Life = { 0.5, 0.8 }, Size = { { 0, H * 0.4 }, { 1, H * 1.2 } }, Transparency = { { 0, 1 }, { 0.5, 0.4 }, { 1, 1 } }, Speed = 0.01,
		Rotation = { -180, 180 }, RotSpeed = { 200, 300 }, Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 4, ZOffset = 0.35 })
	Kit.emitter(feet, { Name = "Caustic", Role = "accent", Tier = 3, Loop = true, Locked = true, Texture = tex(16866021362), Flipbook = "8x8", -- ripple flipbook; from AQUA-AURA "Water22"
		Rate = 6, Life = { 1.4, 2 }, Size = { { 0, H * 0.28 }, { 1, H * 1.1 } }, Transparency = { { 0, 1 }, { 0.5, 0.35 }, { 1, 1 } }, Speed = 0.01,
		Rotation = { -180, 180 }, RotSpeed = { -29, 28 }, Orientation = "VelocityPerpendicular", Color = { { 0, C.edge }, { 1, C.body } },
		LE = 0, Brightness = 2, ZOffset = 0.2 })

	---------------------------------------------------------------- STEADY, ORBIT: arcs that turn in tilted planes around the torso
	-- A wide Spread tilts each sprite's plane (VelocityPerpendicular), the spin does the turning: no code moves anything.
	Kit.emitter(body, { Name = "OrbitArcs", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = tex(112778012978199), -- crescent ring arc; from R6-AURA "lines"
		Rate = 9, Life = { 0.5, 0.8 }, Size = { { 0, 0 }, { 1, H * 0.95 } }, Transparency = { { 0, 1 }, { 0.53, 0 }, { 1, 1 } }, Speed = 0.6,
		Spread = 100, Rotation = { -180, 180 }, RotSpeed = { -1000, 1000 }, Orientation = "VelocityPerpendicular",
		Color = { { 0, C.core }, { 0.3, C.body }, { 1, C.edge } }, LE = -0.3, Brightness = 6, ZOffset = 0.3 })
	Kit.emitter(body, { Name = "OrbitDots", Role = "accent", Tier = 2, Loop = true, Locked = true, Texture = tex(18539291909), -- dot cluster; from R6-AURA "dotsB"
		Rate = 4, Life = 1, Size = { { 0, 0 }, { 0.525, H * 0.47 }, { 0.74, H * 0.64 }, { 1, H * 0.79 } }, Transparency = { { 0, 1 }, { 0.5, 0.1 }, { 1, 1 } },
		Rotation = { -180, 180 }, RotSpeed = { -400, 400 }, Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 12, ZOffset = 0.5 })

	---------------------------------------------------------------- STEADY, SPARKLE: the tiny crisp scale
	Kit.emitter(shell, { Name = "Motes", Role = "accent", Tier = 1, Loop = true, Locked = false, Texture = tex(100867778640864), Flipbook = "4x4", FlipRandomStart = true, -- small glowing blobs; from AQUA-PART "Glowing Water"
		Rate = 28, Life = { 0.8, 1.2 }, Size = { { 0, H * 0.045 }, { 1, H * 0.07 } }, Transparency = { { 0, 1 }, { 0.5, 0.25 }, { 1, 1 } }, Speed = 1,
		Accel = Vector3.new(0, 3, 0), Spread = 180, Shape = "Box", Rotation = { -180, 180 }, Color = { { 0, C.core }, { 1, C.body } },
		LE = 1, Brightness = 12, ZOffset = 0.5 })
	Kit.emitter(shell, { Name = "Glints", Role = "accent", Tier = 3, Loop = true, Locked = true, Texture = tex(73245886600206), -- four-point glint; from KING-AURA "Bright Gleaming Star"
		Rate = 3, Life = 0.2, Size = { { 0, H * 0.24 }, { 0.4, H * 0.14 }, { 1, 0 } }, Shape = "Box", ShapeStyle = "Surface", Speed = 0,
		Rotation = { -70, 25 }, Color = C.accent, LE = 1, Brightness = 15, ZOffset = 2 })
	Kit.light(body, { Name = "GlowLight", Role = "light", Tier = 2, Loop = true, Color = C.body, Range = H * 1.8, Peak = 1.4, In = 0.5, Out = 0.6 })

	---------------------------------------------------------------- SHUTDOWN (Outro one-shots): the light lets go upward, the floor answers
	Kit.emitter(feet, { Name = "EndRing", Role = "secondary", Tier = 1, Outro = true, Texture = tex(133650067075481), -- crisp ring with inner fringe; from ICESHOT-1 "particle12"
		Count = 2, Life = { 0.3, 0.45 }, Size = { { 0, H * 0.3 }, { 0.2, H * 0.9 }, { 0.4, H * 1.2 }, { 1, H * 1.7 } },
		Transparency = { { 0, 0.2 }, { 0.3, 0.5 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, Orientation = "VelocityPerpendicular",
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 6, ZOffset = 0.4 })
	Kit.emitter(shell, { Name = "EndRise", Role = "accent", Tier = 1, Outro = true, Texture = tex(8133845150), -- streak shards (additive only); from LQ-SAIYAN tongues
		Count = 40, Life = { 0.25, 0.55 }, Size = { { 0, 0 }, { 0.3, H * 0.22 }, { 1, 0 } }, Speed = { H, H * 3.5 }, Accel = Vector3.new(0, H * 40, 0),
		Drag = 10, Spread = 180, Shape = "Box", Orientation = "VelocityParallel", Rotation = 90,
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 15 })
	-- the volume lets go as a body, not only as streaks: a last ring of puffs that rises and thins
	Kit.emitter(shell, { Name = "EndPuffs", Role = "secondary", Tier = 1, Outro = true, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-SAIYAN torso puffs
		Count = 7, Life = { 0.5, 0.9 }, Size = { { 0, 0 }, { 0.12, H * 0.28 }, { 1, H * 0.6 } }, Transparency = { { 0, 1 }, { 0.05, 0.15 }, { 0.5, 0.3 }, { 1, 1 } },
		Speed = { 0.5, 2 }, Accel = Vector3.new(0, H * 2.2, 0), Spread = 180, Shape = "Box", Rotation = { -180, 180 },
		Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.75, Brightness = 5, ZOffset = -1 })
	Kit.emitter(shell, { Name = "EndFlecks", Role = "residue", Tier = 2, Outro = true, Texture = tex(18450596124), -- tiny dot cluster; from LOVE-SKILL "Debrisflock"
		Count = 12, Life = { 0.7, 1.2 }, Size = H * 0.2, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 0.5, 0.65 }, { 0.75, 0.2 }, { 1, 1 } },
		Speed = { 1, 3 }, Accel = Vector3.new(0, 4, 0), Spread = 180, Shape = "Box", Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 20 })

	---------------------------------------------------------------- SKIN: one cell per limb (cloned, resized and welded in Fx.start)
	local limb = Kit.root(Fx.KEY .. "-LIMB")
	local cell = Kit.carrier(limb, "Cell", CFrame.identity, Vector3.new(1, 1.2, 1))
	-- ZOffset just above 0: the wisps on the camera side draw IN FRONT of the limb, so the torso and the limbs carry
	-- colour themselves; they are thin and a third transparent, so the wearer stays readable through them.
	Kit.emitter(cell, { Name = "SkinWisps", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(135579750139927), Flipbook = "4x4", -- flame-dissolve wisps; from KING-AURA "Realistic flame dissolve"
		Rate = 14, Life = { 0.35, 0.8 }, Size = { { 0, H * 0.1 }, { 0.4, H * 0.28 }, { 1, H * 0.18 } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.6, 0.4 }, { 1, 1 } },
		Speed = { 1.5, 3 }, Accel = Vector3.new(0, H * 2.5, 0), Drag = 6, Shape = "Box", ShapeStyle = "Surface", ShapeInOut = "Outward",
		Orientation = "VelocityParallel", Rotation = 90, Squash = { { 0, 0 }, { 1, 0.6 } },
		Color = { { 0, C.core }, { 0.15, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 5, ZOffset = 0.15 })
	Kit.emitter(cell, { Name = "SkinSparks", Role = "accent", Tier = 2, Loop = true, Locked = true, Texture = tex(89272816038619), Flipbook = "4x4", -- smudged star sparkles; from GALACTIC-AURA "Smudged Star"
		Rate = 5, Life = { 0.5, 0.9 }, Size = { { 0, 0 }, { 0.47, H * 0.05 }, { 0.5, H * 0.1 }, { 0.53, H * 0.045 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.5, 0 }, { 1, 1 } }, Speed = 0.6, Accel = Vector3.new(0, 3, 0), Shape = "Box", ShapeStyle = "Surface",
		ShapeInOut = "Outward", Rotation = { -180, 180 }, Color = { { 0, C.core }, { 1, C.accent } }, LE = 1, Brightness = 15, ZOffset = 0.6 })
	store(folder, limb)

	---------------------------------------------------------------- SURGE (played on top of the loop with handle:Surge): its own small template
	local surge = Kit.root(Fx.KEY .. "-SURGE")
	local sCore = Kit.attachment(surge.PrimaryPart, "Core")
	local sFeet = Kit.attachment(surge.PrimaryPart, "Feet", CFrame.new(0, -FEET + 0.14, 0))
	local sShell = Kit.carrier(surge, "Shell", CFrame.new(0, -FEET + H * 0.5, 0), Vector3.new(H * 0.62, H * 0.95, H * 0.45))
	Kit.emitter(sCore, { Name = "Swell", Role = "accent", Tier = 1, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Count = 1, Life = 0.4, Size = { { 0, H * 0.5 }, { 0.3, H * 1.1 }, { 1, H * 1.4 } }, Transparency = { { 0, 0.35 }, { 0.3, 0.5 }, { 1, 1 } },
		Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.3, Brightness = 4, ZOffset = -1 })
	Kit.emitter(sShell, { Name = "SurgePuffs", Role = "secondary", Tier = 1, Texture = tex(13013256540), Flipbook = "4x4", -- wispy puff flipbook; from LQ-SAIYAN torso puffs
		Count = 8, Life = { 0.35, 0.6 }, Size = { { 0, 0 }, { 0.15, H * 0.3 }, { 1, H * 0.6 } }, Transparency = { { 0, 1 }, { 0.05, 0.1 }, { 0.6, 0.25 }, { 1, 1 } },
		Speed = { 1, 3 }, Accel = Vector3.new(0, H * 3.5, 0), Spread = 180, Shape = "Box", Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 0.15, C.body }, { 1, C.edge } }, LE = -0.75, Brightness = 5, ZOffset = -1 })
	Kit.emitter(sCore, { Name = "SurgeStar", Role = "accent", Tier = 1, Texture = tex(73245886600206), -- four-point glint; from KING-AURA "Bright Gleaming Star"
		Count = 1, Life = 0.2, Size = { { 0, H * 1.1 }, { 0.4, H * 0.6 }, { 1, 0 } }, Rotation = -20, Color = C.accent, LE = 1, Brightness = 10, ZOffset = 2 })
	Kit.emitter(sFeet, { Name = "SurgeRing", Role = "secondary", Tier = 1, Texture = tex(110017652984281), Flipbook = "4x4", -- dotted ring flipbook; from LOVE-SKILL "ContrastSmokeBurst"
		Count = 3, Life = { 0.3, 0.6 }, Size = { { 0, 0 }, { 0.2, H * 1.0 }, { 0.4, H * 1.4 }, { 1, H * 1.8 } }, Transparency = { { 0, 1 }, { 0.1, 0 }, { 1, 1 } },
		Speed = 0.01, Rotation = { -180, 180 }, Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } },
		LE = 0.5, Brightness = 10, ZOffset = 0.4 })
	Kit.emitter(sShell, { Name = "SurgeRise", Role = "accent", Tier = 2, Texture = tex(8133845150), -- streak shards (additive only); from LQ-SAIYAN tongues
		Count = 40, Life = { 0.2, 0.5 }, Size = { { 0, 0 }, { 0.3, H * 0.24 }, { 1, 0 } }, Speed = { H, H * 4 }, Accel = Vector3.new(0, H * 45, 0),
		Drag = 10, Spread = 180, Shape = "Box", Orientation = "VelocityParallel", Rotation = 90,
		Color = { { 0, C.core }, { 1, C.accent } }, LE = 1, Brightness = 15 })
	store(folder, surge)

	store(folder, root)
	return root
end

local function anchorOf(target): (BasePart?, CFrame)
	if typeof(target) == "CFrame" then return nil, target end
	if typeof(target) == "Instance" then
		if target:IsA("BasePart") then return target, target.CFrame end
		if target:IsA("Model") then
			-- a character: HumanoidRootPart, else the PrimaryPart, else any part (a rig may miss parts)
			local part = target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true)
			if part and part:IsA("BasePart") then return part, part.CFrame end
		end
	end
	error("PersistentEffect: target must be a character Model, a BasePart or a CFrame")
end

-- The parts the SKIN tier dresses: the character's own limbs, plus what the caller names.
-- Own limb = a visible BasePart directly under the character that its Humanoid counts as a limb (Humanoid:GetLimb),
-- without the root part and the head.  A held weapon, a tool handle or an accessory is NOT one, even when it is a
-- direct child of the character (the demo stage's katana is): a cell on a blade draws wisps along it that read as a
-- streak near the camera (kit patch 8 / 9).  A Model without a Humanoid has no limbs to ask for: there every
-- visible direct BasePart child counts, as before.
-- extra = opts.skinExtra: a list of BaseParts to dress as well (a blade that should burn with its wearer).
local function limbsOf(character: Model, extra): { BasePart }
	local out, seen = {}, {}
	local hum = character:FindFirstChildOfClass("Humanoid")
	for _, limb in ipairs(character:GetChildren()) do
		if limb:IsA("BasePart") and limb.Name ~= "HumanoidRootPart" and limb.Name ~= "Head" and limb.Transparency < 1 then
			if not hum or hum:GetLimb(limb) ~= Enum.Limb.Unknown then
				table.insert(out, limb)
				seen[limb] = true
			end
		end
	end
	if type(extra) == "table" then
		for _, part in ipairs(extra) do
			if typeof(part) == "Instance" and part:IsA("BasePart") and not seen[part] then
				table.insert(out, part)
				seen[part] = true
			end
		end
	end
	return out
end

-- a torso gets more than a hand: the rate follows the limb's size, so the skin is even over the body
local function rateOf(limb: BasePart): number
	return math.clamp(limb.Size.Magnitude / 2, 0.6, 2.5)
end

-- SKIN tier: one cell per limb (limbsOf).  Each cell is welded to ITS limb (not to the root part), so it follows the
-- animation; it has to be in `inst` before Kit.loop reads the layers.  Returns the unweld functions.
local function dress(inst: Model, character: Model, extra): { () -> () }
	local out = {}
	local limbT = effectsFolder():FindFirstChild(Fx.KEY .. "-LIMB")
	local cellT = limbT and limbT:FindFirstChild("Cell")
	if not cellT then return out end
	for _, limb in ipairs(limbsOf(character, extra)) do
		local cell = cellT:Clone()
		cell.Name = "Cell_" .. limb.Name
		cell.Size = limb.Size
		cell.CFrame = limb.CFrame
		local k = rateOf(limb)
		for _, e in ipairs(cell:GetChildren()) do
			if e:IsA("ParticleEmitter") then e.Rate *= k end
		end
		cell.Parent = inst
		table.insert(out, Kit.weld(cell, limb))
	end
	return out
end

--[[ Cost of the whole effect as it runs on a wearer: the main template PLUS one limb template per skin cell, which
	Kit.estimate of the main template alone does not see.
		Fx.estimate(character, quality?, opts?)   the cells this character would get, each at its own rate
		Fx.estimate(nil, quality?)                14 cells at the template's rate (an R15 body without head and root part)
		Fx.estimate(false, quality?)              no skin: a BasePart or CFrame target, or opts.skin = false
	opts.skinExtra as in Fx.start.  Returns the table of Kit.estimate (peakParticles is its upper bound). ]]
function Fx.estimate(target, quality: number?, opts)
	opts = opts or {}
	local list: { any } = { Fx.build() }
	local limbT = effectsFolder():FindFirstChild(Fx.KEY .. "-LIMB")
	if limbT and target ~= false and opts.skin ~= false then
		if typeof(target) == "Instance" and target:IsA("Model") then
			for _, limb in ipairs(limbsOf(target, opts.skinExtra)) do
				table.insert(list, { limbT, 1, rateOf(limb) })
			end
		elseif target == nil then
			table.insert(list, { limbT, 14 })
		end
	end
	return Kit.estimate(list, quality)
end

function Fx.start(target, opts)
	opts = opts or {}
	local prev = active[target]
	-- restart while running: the old one goes at once (no doubled layers).  Restart during a shutdown: the old outro
	-- is allowed to finish; it removes itself through its own onDone.
	if prev and not prev.stopped then prev:Stop(true) end
	local part, cf = anchorOf(target)
	local inst = Fx.build():Clone()
	inst.Parent = Kit.container()
	inst:PivotTo(cf * (opts.offset or CFrame.identity))
	local unweld = part and Kit.weld(inst, part)
	local skin = {}
	if opts.skin ~= false and typeof(target) == "Instance" and target:IsA("Model") then skin = dress(inst, target, opts.skinExtra) end
	local h = { instance = inst, stopped = false, target = target }
	local conn
	local function cleanup()
		if conn then conn:Disconnect() end
		for _, release in ipairs(skin) do release() end
		if unweld then unweld() end
		if active[target] == h then active[target] = nil end
		running[h] = nil
		inst:Destroy()
	end
	local loop = Kit.loop(inst, { quality = opts.quality, speed = opts.speed, onDone = cleanup })
	function h.Stop(self, hard: boolean?)
		if self.stopped and not hard then return end
		self.stopped = true
		loop:Stop(hard)
		if hard then cleanup() end -- do not rely on onDone for a hard stop; cleanup is safe to run twice
	end
	function h.Surge(self)
		if self.stopped then return end
		local surge = effectsFolder():FindFirstChild(Fx.KEY .. "-SURGE")
		if surge then Kit.spawn(surge, inst:GetPivot(), { quality = opts.quality, weldTo = part }) end
	end
	-- the wearer was destroyed or left the world (respawn, leave): remove the effect, leave no instances behind
	if typeof(target) == "Instance" then
		conn = target.AncestryChanged:Connect(function()
			if not target:IsDescendantOf(game) then h:Stop(true) end
		end)
	end
	active[target] = h
	running[h] = true
	return h
end

function Fx.stop(target, hard: boolean?)
	local h = active[target]
	if h then h:Stop(hard) end
end

function Fx.reset()
	local list = {}
	for h in pairs(running) do table.insert(list, h) end -- includes effects that are still playing their outro
	for _, h in ipairs(list) do h:Stop(true) end
end

Fx.capture = { radius = H * 1.2, duration = 2.2, loop = true }

return Fx
