--!nonstrict
--[[
	Runtime template: ONE-SHOT BURST (impact, explosion, slash hit, pickup pop).
	Part of the roblox-high-end-vfx-creator skill.  Copy the file, rename it, replace the layers with the ones from your
	layer table.  Every number below is a starting value, not a recommendation: take real values from the category guide
	and your timing table.

	Contract (the shipped demos use the same one):
		Fx.KEY                        stable key; also the name of the built template
		Fx.build(force?) -> Model     builds the template once and stores it under ReplicatedStorage.VFXSkill.Effects.
		                              Run it in Edit mode and save the place: the place then carries real instances.
		                              force = true rebuilds after you changed the code.
		Fx.play(cf, opts) -> handle   client.  opts.speed (below 1 = slow-motion review), opts.quality (1..3),
		                              opts.feel = false (no camera feel), opts.weldTo (BasePart the burst follows).
		                              handle.duration, handle:Cancel(hard)
		Fx.reset()                    cancels everything this module started and puts the camera feel back
		Fx.capture                    spec fields for VFXCapture.film (testing/capture-workflow.md)

	Rendering language (SKILL.md, "The references are the look as well as the bar"): the scaffold is built the way the reference place builds a
	burst, so a copy starts from the right kind of picture.
		textures     every layer draws a texture of the reference place, by id (references/reference-textures.md has the
		             label and the flipbook layout of each).  No own-library texture is used in this file.
		numbers      each layer started from the reference layer named at the end of its first line, scaled by R
		             (the references were 14 to 26 studs wide) and with Brightness taken from the sprite-size table
		             (particle-systems.md): a reference Brightness belongs to the reference's size.
		structure    four lifetime bands that never share a length: flash 0.1 s, body 0.6 to 0.9 s, spray 0.25 to 0.85 s,
		             residue 1.6 to 2.6 s.  In every band one large soft thing, mid shapes and tiny crisp sparks.
		             The flash is the SMALL thing: the body that follows covers three times its area and more.
		             The dark partner is the scorch on the floor and thin smoke: it grounds the light, it is never the
		             body.  The ground layers are flat sprites (VelocityPerpendicular), not meshes: they cost nothing
		             when idle and take any texture of the place.
		colour       the layers that ARE the burst (Billow, Tongues, GroundBurst, Embers, Glitter) draw with a
		             NEGATIVE LightEmission and a saturated tint: the sprite keeps its colour on a daylight sky and a
		             white floor and gets a dark rim instead of burning out to white (particle-systems.md, headline
		             rule).  Two or three copies per spot at most, or the rims stack to ink: the mass is six cloud puffs
		             thrown out around a small hot heart.  Not every texture takes it: line work goes black (Body).  Additive (LightEmission 1) is kept for what is
		             thin or two frames long: the flash, the ring of light, streaks, sparks, flecks.  A layer at
		             LightEmission 0 keeps a LOW Brightness (3): Brightness multiplies the tint and clips it to white.
		neutral      no theme prop, no glyph.  Layers come from four reference effects, none gives more than a third.

	Layer order to keep (artistic-direction.md): dark partner first, then the primary shape, then secondary, accents,
	residue, light.  Tier 1 = the layers that carry the read at low quality; Tier 2 / 3 = detail that may drop out.

	Use and reactions (references/use-and-context.md): this scaffold plays the same way every time, which a finished
	effect must not.  Decide from the use card what varies and add it to opts.  Usual ones for a burst:
		hit / miss    split the layers into two templates (the action itself, the contact group) and spawn the contact
		              one only when game code reports a hit; camera feel only on a hit
		radius        make R a build parameter and keep one template per radius used (Kit.rescale changes the instance
		              it is given, and a pooled clone goes back to the pool changed)
		power level   one add-on template per level, spawned with the base at the same frame, so levels differ by shape
		surface       the ground layers lie in the XZ plane of cf, FLOOR studs below it.  For a wall or a slope set
		              FLOOR to 0 and pass CFrame.lookAt(pos, pos + normal) * CFrame.Angles(-math.pi / 2, 0, 0), which
		              puts the template's up axis on the normal.
	Film every reaction in both states from the same view (testing/visual-review.md section 2b).
]]
local RunService = game:GetService("RunService")
local VFXSkill = script:FindFirstAncestor("VFXSkill") or game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Fx = { KEY = "TEMPLATE-BURST" }

local R = 8 -- studs: visible radius of the body.  A particle Size is a half-width, so the body sprite peaks at Size R.
local FLOOR = 3 -- studs from the burst centre down to the surface the ground layers lie on (0 = centre on the surface)
-- Saturated on purpose: a negative LightEmission layer shows its tint as it is, a pale tint gives a pale burst.
local C = { core = "#fff2cf", body = "#ffa424", edge = "#ff5410", ember = "#d02c08", dark = "#190b06", smoke = "#3a2a20" }

local function tex(id: number): string
	return "rbxassetid://" .. id
end

local live = {} -- handles started by this module that are still running

local function effectsFolder(): Folder
	local f = VFXSkill:FindFirstChild("Effects")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Effects"
		f.Parent = VFXSkill
	end
	return f
end

function Fx.build(force: boolean?): Model
	local folder = effectsFolder()
	local old = folder:FindFirstChild(Fx.KEY)
	if old and not force then return old end
	if old then
		Kit.invalidate(old)
		old:Destroy()
	end
	local root = Kit.root(Fx.KEY)
	local core = Kit.attachment(root.PrimaryPart, "Core")
	-- flat sprites: Direction Top with next to no speed and VelocityPerpendicular lays a sprite on the attachment's XZ plane
	local ground = Kit.attachment(root.PrimaryPart, "Ground", CFrame.new(0, -FLOOR + 0.15, 0))

	---------------------------------------------------------------- dark partner (grounds the light, never the body)
	-- The scorch is the dark twin of the GroundBurst below (same texture, same growth), as the reference pairs them.
	-- Three copies at most: dark sprites stack to an opaque black disc very quickly.  It outlives everything else.
	Kit.emitter(ground, { Name = "Scorch", Role = "dark support", Tier = 1, Texture = tex(16892247104), -- spiky starburst ring; from ARZIE-BLUE "darker one" (Impact21)
		Count = 3, Life = { 1.5, 2.1 }, Size = { { 0, R * 0.3 }, { 0.06, R * 0.85 }, { 0.16, R * 1.2 }, { 1, R * 1.5 } },
		Transparency = { { 0, 1 }, { 0.05, 0.25 }, { 0.5, 0.5 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0, ZOffset = 0.2 })

	---------------------------------------------------------------- flash band (0.1 s, on the cue frame): additive, and small
	-- The flash is two shapes, not a white disc: rays that grow and a star that shrinks, so even one frame has an edge.
	-- It stays inside the body's radius: the mass that follows has to be several times what the first frame showed.
	Kit.emitter(core, { Name = "FlashRays", Role = "accent", Tier = 1, Texture = tex(15501860320), -- radial ray burst (no alpha: additive only); from MAINEXP "Flare180New"
		Count = 1, Life = 0.1, Size = { { 0, R * 0.25 }, { 0.27, R * 0.7 }, { 1, R * 0.9 } },
		Transparency = { { 0, 0 }, { 0.6, 0.25 }, { 1, 1 } }, Rotation = { -180, 180 }, Color = { { 0, C.core }, { 1, C.body } },
		LE = 1, Brightness = 5, ZOffset = 3 })
	Kit.emitter(core, { Name = "FlashStar", Role = "accent", Tier = 2, Texture = tex(107202748597502), -- spiky star flash; from MAINEXP "Flares8"
		Count = 2, Life = 0.1, Size = { { 0, R * 0.7 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0.6 } },
		Rotation = { -180, 180 }, Color = C.core, LE = 1, Brightness = 10, ZOffset = 3 })
	-- the large soft thing of the first third of a second.  LightEmission 0 as in the reference: it tints the air, it
	-- does not add white to a bright sky.
	Kit.emitter(core, { Name = "Glow", Role = "secondary", Tier = 1, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Count = 1, Life = { 0.3, 0.4 }, Size = { { 0, R * 0.3 }, { 0.2, R * 1.0 }, { 0.6, R * 1.5 }, { 1, R * 1.8 } },
		Transparency = { { 0, 0.35 }, { 0.12, 0.5 }, { 0.5, 0.72 }, { 1, 1 } }, Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 3, ZOffset = -2 })

	---------------------------------------------------------------- body band (0.6 to 0.9 s): the mass, negative LightEmission
	-- The silhouette is two layers.  Billow is the mass: six cloud puffs (three at quality 1) thrown a short way out in
	-- every direction at LightEmission -0.8.  Each sits at its own spot, so their dark rims do not stack to ink, and
	-- together they reach past R and give the outline lobes.
	Kit.emitter(core, { Name = "Billow", Role = "primary", Tier = 1, Texture = tex(619393574), -- photographic cumulus cloud; from LOVE-SKILL "bg-clouds"
		Count = 6, Delay = 0.03, Life = { 0.65, 0.9 }, Size = { { 0, R * 0.3 }, { 0.12, R * 0.8 }, { 0.35, R * 1.05 }, { 1, R * 1.25 } },
		Transparency = { { 0, 1 }, { 0.03, 0.05 }, { 0.5, 0.1 }, { 0.75, 0.55 }, { 1, 1 } }, Speed = { R * 0.5, R * 4 }, Drag = 5,
		Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
		Color = { { 0, C.body }, { 0.5, C.edge }, { 1, C.ember } }, LE = -0.8, Brightness = 6, ZOffset = 1 })
	-- Body is the hot heart inside the mass: three copies of a fire-puff flipbook that swell fast, hold, then let go.
	-- This texture is line work: at a negative LightEmission its contours go black (filmed), so it stays just above 0.
	Kit.emitter(core, { Name = "Body", Role = "primary", Tier = 1, Texture = tex(16860226897), Flipbook = "4x4", -- fire-puff flipbook; from MAINEXP "B"
		Count = 3, Delay = 0.02, Life = { 0.6, 0.8 }, Size = { { 0, R * 0.12 }, { 0.07, R * 0.38 }, { 0.18, R * 0.72 }, { 0.35, R * 0.85 }, { 1, R * 1.0 } },
		Transparency = { { 0, 1 }, { 0.02, 0 }, { 0.5, 0 }, { 0.72, 0.5 }, { 1, 1 } }, Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 0.15, C.body }, { 1, C.edge } }, LE = 0.2, Brightness = 4, ZOffset = 2 })
	-- mid shapes thrown outward: they break the round outline of the body
	Kit.emitter(core, { Name = "Tongues", Role = "secondary", Tier = 1, Texture = tex(104334902927330), Flipbook = "4x4", FlipFps = 21, FlipRandomStart = true, -- splash blots; from ICESHOT-1 "Fire69"
		Count = 12, Life = { 0.4, 0.7 }, Size = { { 0, 0 }, { 0.15, R * 0.42 }, { 0.4, R * 0.62 }, { 1, R * 0.8 } },
		Transparency = { { 0, 0 }, { 0.2, 0.05 }, { 0.5, 0.2 }, { 0.75, 0.65 }, { 1, 1 } }, Speed = { R * 4.5, R * 7.5 }, Drag = 5.15,
		Spread = 180, Rotation = -90, Orientation = "VelocityParallel", Squash = { { 0, 0 }, { 0.2, 0.29 }, { 1, 0.6 } },
		Color = { { 0, C.body }, { 0.5, C.edge }, { 1, C.ember } }, LE = -0.5, Brightness = 5, ZOffset = 1.5 })

	---------------------------------------------------------------- on the floor
	-- a ring of light stays additive: it is thin, and the scorch under it holds it on a white floor
	Kit.emitter(ground, { Name = "ShockRing", Role = "secondary", Tier = 1, Texture = tex(133650067075481), -- crisp ring with inner fringe; from ICESHOT-1 "particle12"
		Count = 2, Life = { 0.2, 0.3 }, Size = { { 0, R * 0.2 }, { 0.2, R * 0.95 }, { 0.4, R * 1.25 }, { 0.7, R * 1.45 }, { 1, R * 1.7 } },
		Transparency = { { 0, 0.2 }, { 0.3, 0.5 }, { 0.7, 0.8 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 }, RotSpeed = { -76, 76 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 5, ZOffset = 0.4 })
	Kit.emitter(ground, { Name = "GroundBurst", Role = "secondary", Tier = 2, Texture = tex(16892247104), -- spiky starburst ring; from ARZIE-BLUE "Impact21"
		Count = 3, Life = { 0.25, 0.55 }, Size = { { 0, 0 }, { 0.2, R * 0.55 }, { 0.4, R * 1.0 }, { 0.7, R * 1.3 }, { 1, R * 1.4 } },
		Transparency = { { 0, 1 }, { 0.15, 0.1 }, { 0.5, 0.45 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 5, ZOffset = 0.5 })
	Kit.emitter(ground, { Name = "DotRing", Role = "accent", Tier = 3, Texture = tex(110017652984281), Flipbook = "4x4", -- dotted ring flipbook; from LOVE-SKILL "ContrastSmokeBurst"
		Count = 3, Life = { 0.3, 0.7 }, Size = { { 0, 0 }, { 0.2, R * 0.85 }, { 0.4, R * 1.2 }, { 1, R * 1.5 } },
		Transparency = { { 0, 1 }, { 0.1, 0 }, { 1, 1 } }, Speed = 0.01, Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 3, ZOffset = 0.6 })

	---------------------------------------------------------------- spray band (0.25 to 0.85 s): the tiny, crisp scale
	-- High speed against high drag: the sparks cross most of their path in the first tenth of a second, then hang.
	-- Streaks are many and small on purpose: at quality 2 ten still fly, so one never lands large and alone.
	Kit.emitter(core, { Name = "Streaks", Role = "secondary", Tier = 2, Texture = tex(14379746490), Flipbook = "4x4", -- small swoosh flares; from MAINEXP "Flares1"
		Count = 14, Life = { 0.25, 0.45 }, Size = { { 0, R * 0.1 }, { 1, R * 0.16 } }, Squash = 0.6, Speed = { R * 6, R * 11 }, Drag = 8,
		Spread = 180, Orientation = "VelocityParallel", Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } },
		Color = { { 0, C.core }, { 0.3, C.body }, { 1, C.edge } }, LE = 0.1, Brightness = 15 })
	Kit.emitter(core, { Name = "Sparks", Role = "accent", Tier = 1, Texture = tex(12386378844), -- bright dot with halo; from ICESHOT-1 "6"
		Count = 25, Life = { 0.4, 0.85 }, Size = { { 0, R * 0.08 }, { 0.7, R * 0.06 }, { 1, 0 } }, Speed = { R * 6, R * 12 }, Drag = 8.7,
		Accel = Vector3.new(0, -10, 0), Spread = 180, Color = { { 0, C.core }, { 0.4, C.body }, { 1, C.edge } }, LE = 1, Brightness = 15 })

	---------------------------------------------------------------- residue band (1.6 to 2.6 s): tells the player the hit is over
	-- The residue has COLOUR: ember clouds that drift out of the body and cool from orange to red while they thin, and
	-- a glitter of speckles that falls through them.  Smoke is the thin dark partner behind, not the residue itself.
	Kit.emitter(core, { Name = "Embers", Role = "residue", Tier = 1, Texture = tex(619393574), -- photographic cumulus cloud; from LOVE-SKILL "bg-clouds"
		Count = 6, Delay = 0.1, Life = { 1.9, 2.5 }, Size = { { 0, R * 0.3 }, { 0.15, R * 0.75 }, { 0.5, R * 0.95 }, { 1, R * 1.1 } },
		Transparency = { { 0, 1 }, { 0.08, 0.25 }, { 0.5, 0.4 }, { 0.78, 0.62 }, { 1, 1 } }, Speed = { R * 2.4, R * 5 }, Drag = 4.5,
		Accel = Vector3.new(0, 2, 0), Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -25, 25 },
		Color = { { 0, C.body }, { 0.15, C.edge }, { 1, C.ember } }, LE = -0.8, Brightness = 4, ZOffset = 0.5 })
	Kit.emitter(core, { Name = "Glitter", Role = "residue", Tier = 2, Texture = tex(105900768863906), -- glitter speckle cloud; from LOVE-SKILL "Images/Cloud" (speckle twin)
		Count = 8, Delay = 0.08, Life = { 1.2, 1.9 }, Size = { { 0, R * 0.25 }, { 0.3, R * 0.55 }, { 1, R * 0.7 } },
		Transparency = { { 0, 1 }, { 0.1, 0 }, { 0.6, 0.3 }, { 1, 1 } }, Speed = { R * 3, R * 7 }, Drag = 5, Accel = Vector3.new(0, -3, 0),
		Spread = 180, Rotation = { -180, 180 }, Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.9, Brightness = 8, ZOffset = 1 })
	Kit.emitter(core, { Name = "Smoke", Role = "residue", Tier = 2, Texture = tex(11799607237), Flipbook = "8x8", -- smoke puff flipbook; from ARZIE-BLUE "darker one" (Cut Smoke)
		Count = 6, Delay = 0.06, Life = { 1.0, 1.7 }, Size = { { 0, R * 0.12 }, { 0.2, R * 0.5 }, { 0.4, R * 0.68 }, { 1, R * 0.85 } },
		Transparency = { { 0, 0.4 }, { 0.4, 0.55 }, { 1, 1 } }, Speed = { R * 2.5, R * 5 }, Drag = 5, Accel = Vector3.new(0, 2.5, 0),
		Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -30, 30 }, Color = C.smoke, LE = 0, ZOffset = -1 })
	Kit.emitter(core, { Name = "Flecks", Role = "residue", Tier = 3, Texture = tex(18450596124), -- tiny dot cluster; from LOVE-SKILL "Debrisflock"
		Count = 16, Delay = 0.08, Life = { 1.1, 1.8 }, Size = R * 0.15, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 0.5, 0.65 }, { 0.75, 0.2 }, { 1, 1 } },
		Speed = { R * 2, R * 6 }, Drag = 5, Accel = Vector3.new(0, 2, 0), Spread = 180, Rotation = { -180, 180 },
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 20 })

	Kit.light(core, { Name = "Pop", Role = "light", Tier = 2, Color = C.body, Range = R * 3, Peak = 5, In = 0.02, Hold = 0.04, Out = 0.3 })

	root.Parent = folder
	return root
end

function Fx.play(cf: CFrame, opts)
	opts = opts or {}
	local speed = opts.speed or 1
	local h
	h = Kit.spawn(Fx.build(), cf, { speed = speed, quality = opts.quality, weldTo = opts.weldTo, onDone = function()
		local i = table.find(live, h)
		if i then table.remove(live, i) end
	end })
	table.insert(live, h)
	-- camera feel: only for the player who should feel it, and not in slow-motion review (it is not slowed)
	if opts.feel ~= false and speed >= 1 and RunService:IsClient() then
		Kit.shake(0.35, 0.3)
		Kit.fovPunch(3, 0.03, 0.3)
	end
	return h
end

function Fx.reset()
	for _, h in ipairs(table.clone(live)) do h:Cancel(true) end
	table.clear(live)
	Kit.resetFeel()
end

Fx.capture = { centre = Vector3.new(0, 3, 0), radius = R * 1.6, duration = 2.7 }

return Fx
