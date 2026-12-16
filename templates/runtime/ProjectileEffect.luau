--!nonstrict
--[[
	Runtime template: PROJECTILE with launch, travel and impact (bolt, fireball, thrown orb, lance).
	Part of the roblox-high-end-vfx-creator skill.  Copy, rename, replace the layers.
	Every number is a starting value; take real ones from categories/projectiles.md and projectile-impacts.md.

	Contract:
		Fx.KEY
		Fx.build(force?)                    builds three templates under ReplicatedStorage.VFXSkill.Effects:
		                                    <KEY>-LAUNCH (burst), <KEY>-BODY (loop layers on the carrier), <KEY>-IMPACT (burst)
		Fx.fire(from, to, opts) -> handle   client.  from / to = Vector3 (works for any two points).
		                                    opts.speed       studs / second (default SPEED)
		                                    opts.timeScale   below 1 = slow-motion review
		                                    opts.quality     1..3
		                                    opts.ignore      list of instances the shot passes through (the caster)
		                                    opts.onHit(pos, normal, hitInstance | nil)   cosmetic hook; nil = flew to max range
		                                    handle:Cancel()  removes a shot in flight
		Fx.reset()                          removes everything the module put on screen (shots in flight, fading
		                                    bodies, launch and impact bursts) and puts the camera feel back

	The three moments must read differently (travel is a moving body with a tail, impact is a wide, short flash).
	On the frame of contact the body layers stop and the impact fires; the body carrier stays at the hit point, so the
	trail is cut loose there and fades over its own Lifetime instead of popping or snapping back.

	Rendering language (SKILL.md, "The references are the look as well as the bar"):
		head / body / wake   the flying thing is three groups, and Locked decides which is which.  HEAD: a small hot core,
		             a glare and a thin ring that spins fast, locked: the inner structure you see in flight.  BODY: a
		             flickering shell and a ragged corona, locked, so they stay crisp at any speed.  WAKE: three ribbons
		             (Trails) that close the tail into one body, with puffs and sparks as its breakup; none of them is
		             locked, so a single frame shows speed and direction.
		spacing      an unlocked emitter drops its particles once per rendered frame: at 110 studs / s and 60 frames
		             that is a clump every 1.8 studs however high the Rate.  So the ribbons, which are continuous,
		             carry the wake, and the puffs get a small speed backward that spreads each clump along it.
		colour       the layers that ARE the shot (Shell, Corona, Spill, the launch kick, the impact puffs and mist)
		             draw with a NEGATIVE LightEmission and a saturated tint: colour with a dark rim on a daylight sky
		             instead of a white ball (particle-systems.md, headline rule).  Two or three copies alive per
		             spot: the locked layers have low rates on purpose.  A Trail cannot go below LightEmission 0
		             (the engine clamps it): the main ribbon draws at 0 with a saturated tint and a LOW Brightness
		             (3: Brightness multiplies the tint and clips it to white), which also holds.
		             Additive is kept for the thin and the brief: core, ring, glare, sparks, the core ribbon, flashes.
		textures     every layer draws a texture of the reference place, by id (references/reference-textures.md).  The two
		             ribbons use trail strips of the place (their length runs along the image's Y axis, which is what a
		             Trail needs).  No own-library texture is used in this file.
		numbers      each layer started from the reference layer named at the end of its first line.  The reference
		             ball is 23 studs wide and this one 2.4, so sizes are ratios of D and Brightness is taken from the
		             sprite-size table (particle-systems.md), not from the reference.
		rings        the muzzle and hit rings are flat sprites: Direction Front with next to no speed and
		             VelocityPerpendicular lays a sprite across the firing line (launch) or on the wall (impact).
		neutral      no theme prop, no glyph.  Nine reference effects, none gives more than a third.

	Gameplay stays elsewhere: this module only reports where its cosmetic ray ended (opts.onHit).  Damage and hit
	validation belong to your server code, not to the effect.

	Use and reactions (references/use-and-context.md): the scaffold already reacts to hit or miss (impact on a hit;
	at max range the body only dies out through its own outro) and lays the impact on the surface normal.  Decide from the use card what else varies:
		what was hit   a character, a wall, the floor, water: different endings, chosen from hitInstance
		charge         a charged shot adds one new element in flight and a larger impact, not only size
		target's view  an aimed shot must be readable head-on in time to dodge: film from the target's eye height
		what it does   the impact shows the gameplay result (root, slow, burn) at its true radius and for its true time
	Film every reaction in both states from the same view (testing/visual-review.md section 2b).
]]
local RunService = game:GetService("RunService")
local VFXSkill = script:FindFirstAncestor("VFXSkill") or game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFXSkill.VFXKit)

local Fx = { KEY = "TEMPLATE-PROJECTILE" }

local SPEED = 110 -- studs / second: slow enough to see the travel at 40 studs (0.36 s), fast enough to feel like a shot
local D = 2.4 -- studs: diameter of the body
-- Saturated on purpose: a negative LightEmission layer shows its tint as it is, a pale tint gives a pale shot.
local C = { core = "#f4fbff", hot = "#9fdcff", body = "#2fa8ff", edge = "#1a4ff0", deep = "#1a2cc0", dark = "#050a1e", mist = "#5f9dff" }

local function tex(id: number): string
	return "rbxassetid://" .. id
end

local shots = {} -- shots in flight
-- What a shot leaves on screen after its flight, so Fx.reset can clear it too (kit patch 9: a reset used to leave
-- the launch and impact bursts and a fading body to finish on their own, 9 to 39 instances for up to 2.6 s).
local bursts = {} -- [Kit.spawn handle] = true: launch and impact one-shots still playing
local tails = {} -- [shot] = true: the shot has hit, its body is playing its outro and its trail is fading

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
	local have = folder:FindFirstChild(Fx.KEY .. "-BODY")
	if have and not force then return have end

	---------------------------------------------------------------- LAUNCH: the root's -Z looks along the shot
	local launch = Kit.root(Fx.KEY .. "-LAUNCH")
	local la = Kit.attachment(launch.PrimaryPart, "Muzzle")
	Kit.emitter(la, { Name = "MuzzleStar", Role = "primary", Tier = 1, Texture = tex(73245886600206), -- four-point glint; from KING-AURA "Bright Gleaming Star"
		Count = 1, Life = 0.12, Size = { { 0, D * 2.2 }, { 0.4, D * 1.3 }, { 1, 0 } }, Rotation = { -30, 30 }, Color = C.core,
		LE = 1, Brightness = 12, ZOffset = 1 })
	Kit.emitter(la, { Name = "MuzzleRing", Role = "secondary", Tier = 1, Texture = tex(15269685466), -- thin broken ring; from ICESHOT-1 "particle7"
		Count = 2, Life = { 0.1, 0.2 }, Size = { { 0, D * 0.5 }, { 0.2, D * 1.1 }, { 0.4, D * 1.4 }, { 1, D * 1.9 } },
		Transparency = { { 0, 0 }, { 0.2, 0.3 }, { 0.6, 0.73 }, { 1, 1 } }, Speed = 0.01, Direction = "Front", Rotation = { 0, 360 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 12 })
	Kit.emitter(la, { Name = "MuzzleBurst", Role = "secondary", Tier = 2, Texture = tex(16892247104), -- spiky starburst ring; from ARZIE-BLUE "Impact21"
		Count = 2, Life = { 0.12, 0.3 }, Size = { { 0, 0 }, { 0.2, D * 0.9 }, { 0.4, D * 1.5 }, { 1, D * 2.3 } },
		Transparency = { { 0, 1 }, { 0.15, 0.3 }, { 0.5, 0.6 }, { 1, 1 } }, Speed = 0.01, Direction = "Front", Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.4, Brightness = 6 })
	-- a short cone of blots thrown forward: the launch points where the shot goes
	Kit.emitter(la, { Name = "Kick", Role = "secondary", Tier = 2, Texture = tex(104334902927330), Flipbook = "4x4", FlipFps = 21, FlipRandomStart = true, -- splash blots; from ICESHOT-1 "Fire69"
		Count = 6, Life = { 0.2, 0.35 }, Size = { { 0, 0 }, { 0.2, D * 0.75 }, { 0.4, D * 1.1 }, { 1, D * 1.4 } },
		Transparency = { { 0, 0 }, { 0.2, 0.05 }, { 0.4, 0.26 }, { 0.6, 0.69 }, { 1, 1 } }, Speed = { D * 12, D * 22 }, Drag = 5.15, Spread = 15,
		Direction = "Front", Rotation = -90, Orientation = "VelocityParallel", Squash = { { 0, 0 }, { 0.2, 0.29 }, { 1, 0.6 } },
		Color = { { 0, C.core }, { 0.2, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 5 })
	Kit.emitter(la, { Name = "MuzzleSparks", Role = "accent", Tier = 1, Texture = tex(124005197513236), -- off-centre blurred dot; from ARZIE-BLUE "Off centered blurred dot"
		Count = 12, Life = { 0.25, 0.5 }, Size = { { 0, D * 0.3 }, { 0.4, D * 0.13 }, { 1, 0 } }, Speed = { D * 12, D * 26 }, Drag = 7, Spread = 40,
		Direction = "Front", Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 15 })
	Kit.light(la, { Name = "MuzzleLight", Tier = 2, Color = C.body, Range = D * 6, Peak = 3, In = 0.02, Out = 0.18 })

	---------------------------------------------------------------- BODY: Loop layers on the carrier that Kit.projectile moves (-Z = travel)
	local body = Kit.root(Fx.KEY .. "-BODY")
	local core = Kit.attachment(body.PrimaryPart, "Core")

	-- dark partner: a soft dark ball behind everything, 3 copies alive.  Thin: the shell and the corona carry their
	-- own dark rim, this only firms the edge against a bright sky.
	Kit.emitter(core, { Name = "DarkRim", Role = "dark support", Tier = 1, Loop = true, Locked = true, Texture = tex(448862775), -- soft glow ball; from ORB dark halo
		Rate = 12, Life = 0.25, Size = D * 1.15, Transparency = { { 0, 0.65 }, { 1, 0.85 } }, Color = C.dark, LE = 0, ZOffset = -1.5 })

	-- HEAD (locked): the brightest, smallest thing, and the thing that turns
	Kit.emitter(core, { Name = "Core", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(6631155345), -- filled white disc; from FIREBALL "Filled circle"
		Rate = 20, Life = 0.15, Size = { { 0, D * 0.14 }, { 1, D * 0.1 } }, Transparency = { { 0, 0 }, { 1, 0.3 } }, Color = C.hot,
		LE = 1, Brightness = 3, ZOffset = 1 })
	Kit.emitter(core, { Name = "Glare", Role = "accent", Tier = 2, Loop = true, Locked = true, Texture = tex(3052949762), -- horizontal lens flare; from ORB "Glare"
		Rate = 10, Life = { 0.1, 0.16 }, Size = D * 1.4, Transparency = { { 0, 1 }, { 0.5, 0.6 }, { 1, 1 } }, Color = C.body,
		LE = 1, Brightness = 2, ZOffset = 1.5 })
	-- inner structure: a thin swirling ring that spins twice a second on top of the shell; two alive, each at its own angle
	Kit.emitter(core, { Name = "Spin", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(139071870446239), -- thin swirling ring; from ICESHOT-1 "Untitled318_"
		Rate = 8, Life = { 0.2, 0.3 }, Size = { { 0, D * 0.5 }, { 1, D * 0.8 } }, Transparency = { { 0, 1 }, { 0.2, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Rotation = { -180, 180 }, RotSpeed = { 600, 900 }, Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 8, ZOffset = 0.6 })

	-- BODY (locked, negative LightEmission): the object itself.  The shell is a fire-puff flipbook that plays through
	-- inside each short life at a random angle, so the body flickers and is never a still disc.  Three copies alive
	-- each: more stack their dark rims to a black ball.  (The reference's "3D Circle" sheet, 14635196973, draws as a
	-- thin zigzag at this size and gave the head no body: filmed, replaced.)
	Kit.emitter(core, { Name = "Shell", Role = "primary", Tier = 1, Loop = true, Locked = true, Texture = tex(16860219678), Flipbook = "4x4", -- fire puffs; from FIREBALL "Fire32"
		Rate = 10, Life = { 0.2, 0.34 }, Size = { { 0, D * 0.5 }, { 1, D * 0.72 } }, Transparency = { { 0, 1 }, { 0.15, 0 }, { 0.7, 0.1 }, { 1, 1 } },
		Rotation = { -180, 180 }, Color = { { 0, C.core }, { 0.2, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 5 })
	Kit.emitter(core, { Name = "Corona", Role = "secondary", Tier = 1, Loop = true, Locked = true, Texture = tex(16860307403), Flipbook = "4x4", -- ragged ring blobs; from FIREBALL "Fire38"
		Rate = 10, Life = { 0.22, 0.38 }, Size = { { 0, D * 0.85 }, { 1, D * 1.15 } }, Transparency = { { 0, 1 }, { 0.2, 0.1 }, { 0.7, 0.3 }, { 1, 1 } },
		Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Color = { { 0, C.body }, { 1, C.edge } }, LE = -0.5, Brightness = 5, ZOffset = -0.5 })

	-- WAKE (not locked): what it sheds.  The puffs are the breakup of the ribbons below, not the wake itself; the
	-- speed backward spreads each frame's clump along the path.
	Kit.emitter(core, { Name = "Spill", Role = "secondary", Tier = 1, Loop = true, Locked = false, Texture = tex(16860219678), Flipbook = "4x4", -- fire puffs; from FIREBALL "Fire32"
		Rate = 80, Life = { 0.16, 0.32 }, Size = { { 0, D * 0.55 }, { 0.2, D * 0.7 }, { 0.4, D * 0.85 }, { 1, D * 1.0 } },
		Transparency = { { 0, 0 }, { 0.2, 0.2 }, { 0.5, 0.5 }, { 0.75, 0.8 }, { 1, 1 } }, Speed = { 0, D * 16 }, Drag = 6, Spread = 4, Direction = "Back",
		Rotation = { -180, 180 }, RotSpeed = { -100, 100 },
		Color = { { 0, C.body }, { 0.5, C.edge }, { 1, C.deep } }, LE = -0.5, Brightness = 5, ZOffset = -1 })
	Kit.emitter(core, { Name = "Streaks", Role = "secondary", Tier = 2, Loop = true, Locked = false, Texture = tex(131290109763904), Flipbook = "8x8", FlipFps = 21, FlipRandomStart = true, -- tiny spark sheet; from ICESHOT-1 "IMG_9350" (flight)
		Rate = 18, Life = { 0.2, 0.4 }, Size = { { 0, D * 0.5 }, { 1, D * 1.2 } }, Transparency = { { 0, 0 }, { 0.2, 0.05 }, { 0.4, 0.26 }, { 0.6, 0.69 }, { 1, 1 } },
		Speed = { D * 2, D * 30 }, Drag = 5.15, Spread = 6, Direction = "Back", Rotation = -90, Orientation = "VelocityParallel",
		Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 10 })
	Kit.emitter(core, { Name = "Riders", Role = "accent", Tier = 1, Loop = true, Locked = false, Texture = tex(7922645282), -- bright disc, off-centre (no spin); from ICESHOT-1 "SparksLinger"
		Rate = 50, Life = { 0.25, 0.6 }, Size = { { 0, 0 }, { 0.06, D * 0.14 }, { 0.4, D * 0.14 }, { 1, 0 } }, Speed = { D * 4, D * 20 }, Drag = 5.15,
		Spread = 45, Direction = "Back", Orientation = "VelocityParallel", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 20 })
	-- three ribbons between attachments across the travel direction: the coloured body of the wake, a thin hot core
	-- inside it and the wider dark twin behind.  A Trail is continuous, so the wake is closed at any speed and frame rate.
	local t0 = Kit.attachment(body.PrimaryPart, "TrailA", CFrame.new(0, D * 0.55, 0))
	local t1 = Kit.attachment(body.PrimaryPart, "TrailB", CFrame.new(0, -D * 0.55, 0))
	local c0 = Kit.attachment(body.PrimaryPart, "CoreA", CFrame.new(0, D * 0.18, 0))
	local c1 = Kit.attachment(body.PrimaryPart, "CoreB", CFrame.new(0, -D * 0.18, 0))
	Kit.trail(body.PrimaryPart, t0, t1, { Name = "Ribbon", Role = "primary", Tier = 1, Loop = true, Texture = tex(18227822694), -- streaky fade strip; from TRAIL-2 "Trail" (LightEmission 0 there too)
		Life = 0.3, Width = { { 0, 1 }, { 0.79, 0.56 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.6, 0.3 }, { 1, 1 } },
		Color = { { 0, C.body }, { 0.4, C.edge }, { 1, C.deep } }, LE = 0, Brightness = 3, FaceCamera = true })
	Kit.trail(body.PrimaryPart, c0, c1, { Name = "RibbonCore", Role = "secondary", Tier = 2, Loop = true, Texture = tex(18227822694), -- streaky fade strip; from TRAIL-2 "Trail"
		Life = 0.12, Width = { { 0, 1 }, { 1, 0.2 } }, Transparency = { { 0, 0 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 1, C.body } }, LE = 1, Brightness = 2, FaceCamera = true })
	Kit.trail(body.PrimaryPart, t0, t1, { Name = "RibbonDark", Role = "dark support", Tier = 1, Loop = true, Texture = tex(18734775448), -- flame trail strip; from TRAIL-5 black twin
		Life = 0.34, Width = { { 0, 0 }, { 0.1, 1.4 }, { 0.79, 0.8 }, { 1, 0 } }, Transparency = { { 0, 0.7 }, { 1, 1 } }, Color = C.dark, LE = 0,
		FaceCamera = true })
	Kit.light(core, { Name = "TravelLight", Tier = 2, Loop = true, Color = C.body, Range = D * 5, Peak = 2, In = 0.05, Out = 0.1 })

	---------------------------------------------------------------- IMPACT: the root's -Z looks along the surface normal (out of the wall)
	local impact = Kit.root(Fx.KEY .. "-IMPACT")
	local ia = Kit.attachment(impact.PrimaryPart, "Hit")
	-- dark partner: the black twin of the bright shard burst, flat on the wall
	Kit.emitter(ia, { Name = "Scorch", Role = "dark support", Tier = 1, Texture = tex(12043778355), -- radial shard streaks; from LOVE-SKILL "Shockwave2B"
		Count = 3, Life = { 0.5, 0.9 }, Size = { { 0, 0 }, { 0.1, D * 1.9 }, { 0.3, D * 2.8 }, { 1, D * 3.3 } },
		Transparency = { { 0, 1 }, { 0.1, 0.4 }, { 0.5, 0.6 }, { 1, 1 } }, Speed = 0.01, Direction = "Front", Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = C.dark, LE = 0 })
	Kit.emitter(ia, { Name = "HitFlash", Role = "primary", Tier = 1, Texture = tex(10198439352), Flipbook = "4x4", FlipFps = 55, -- star spark flipbook; from ICESHOT-1 "HIT EFFECTS 2"
		Count = 2, Life = { 0.07, 0.12 }, Size = { { 0, D * 4.2 }, { 0.2, D * 2 }, { 0.4, D * 1 }, { 1, 0 } }, Rotation = { -180, 180 },
		Color = C.core, LE = 1, Brightness = 8, ZOffset = 2 })
	Kit.emitter(ia, { Name = "HitGlow", Role = "secondary", Tier = 1, Texture = tex(14045123768), -- large soft glow; from ICESHOT-1 "particle15"
		Count = 1, Life = { 0.14, 0.27 }, Size = { { 0, D * 0.6 }, { 0.2, D * 1.8 }, { 0.6, D * 2.9 }, { 1, D * 3.4 } },
		Transparency = { { 0, 0.3 }, { 0.12, 0.5 }, { 0.5, 0.7 }, { 1, 1 } }, Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 3, ZOffset = -1 })
	-- the body of the impact (negative LightEmission): puffs the wall throws back along the normal, each at its own spot
	Kit.emitter(ia, { Name = "HitPuffs", Role = "primary", Tier = 1, Texture = tex(16860219678), Flipbook = "4x4", -- fire puffs; from FIREBALL "Fire32"
		Count = 5, Life = { 0.35, 0.55 }, Size = { { 0, D * 0.4 }, { 0.15, D * 1.2 }, { 0.5, D * 1.6 }, { 1, D * 1.9 } },
		Transparency = { { 0, 0 }, { 0.4, 0.1 }, { 0.7, 0.55 }, { 1, 1 } }, Speed = { D * 4, D * 10 }, Drag = 5, Spread = 80, Direction = "Front",
		Rotation = { -180, 180 }, Color = { { 0, C.core }, { 0.15, C.body }, { 0.6, C.edge }, { 1, C.deep } }, LE = -0.5, Brightness = 5, ZOffset = 0.5 })
	Kit.emitter(ia, { Name = "HitRing", Role = "secondary", Tier = 1, Texture = tex(133650067075481), -- crisp ring with inner fringe; from ICESHOT-1 "particle12"
		Count = 2, Life = { 0.12, 0.22 }, Size = { { 0, 0 }, { 0.2, D * 2.3 }, { 0.4, D * 3.1 }, { 0.7, D * 3.6 }, { 1, D * 4.2 } },
		Transparency = { { 0, 0.2 }, { 0.3, 0.5 }, { 0.7, 0.8 }, { 1, 1 } }, Speed = 0.01, Direction = "Front", Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.core }, { 1, C.body } }, LE = 1, Brightness = 8 })
	Kit.emitter(ia, { Name = "HitBurst", Role = "secondary", Tier = 1, Texture = tex(12043778355), -- radial shard streaks; from LOVE-SKILL "Shockwave2"
		Count = 3, Life = { 0.12, 0.3 }, Size = { { 0, 0 }, { 0.2, D * 1.9 }, { 0.4, D * 2.6 }, { 0.6, D * 3 }, { 1, D * 3.4 } },
		Transparency = { { 0, 0 }, { 0.8, 0.15 }, { 1, 1 } }, Speed = 0.01, Direction = "Front", Rotation = { -180, 180 },
		Orientation = "VelocityPerpendicular", Color = { { 0, C.body }, { 1, C.edge } }, LE = 0, Brightness = 4 })
	Kit.emitter(ia, { Name = "HitSwirl", Role = "secondary", Tier = 2, Texture = tex(13367229656), -- faint swirl arcs; from ARZIE-BLUE "New149"
		Count = 4, Life = { 0.4, 0.7 }, Size = { { 0, 0 }, { 0.2, D * 1.1 }, { 0.4, D * 2 }, { 0.7, D * 3 }, { 1, D * 3.4 } },
		Transparency = { { 0, 1 }, { 0.5, 0.5 }, { 1, 1 } }, Speed = { D * 1, D * 3 }, Direction = "Front", Rotation = { -180, 180 }, RotSpeed = { -300, 300 },
		Orientation = "VelocityPerpendicular", Color = C.body, LE = 0, Brightness = 4 })
	-- mid shapes and sparks leave along the normal in a wide cone: the wall throws the hit back
	Kit.emitter(ia, { Name = "HitSpray", Role = "secondary", Tier = 2, Texture = tex(14379746490), Flipbook = "4x4", -- small swoosh flares; from MAINEXP "Flares1"
		Count = 11, Life = { 0.25, 0.45 }, Size = { { 0, D * 0.35 }, { 1, D * 0.5 } }, Squash = 0.6, Speed = { D * 12, D * 26 }, Drag = 8, Spread = 70,
		Direction = "Front", Orientation = "VelocityParallel", Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } },
		Color = { { 0, C.core }, { 0.3, C.body }, { 1, C.edge } }, LE = 0.1, Brightness = 15 })
	Kit.emitter(ia, { Name = "HitSparks", Role = "accent", Tier = 1, Texture = tex(124005197513236), -- off-centre blurred dot; from ARZIE-BLUE "Off centered blurred dot"
		Count = 22, Life = { 0.4, 0.9 }, Size = { { 0, D * 0.34 }, { 0.2, D * 0.22 }, { 0.4, D * 0.14 }, { 1, 0 } }, Speed = { D * 12, D * 28 }, Drag = 7,
		Spread = 75, Direction = "Front", Accel = Vector3.new(0, -14, 0), Orientation = "VelocityParallel",
		Color = { { 0, C.core }, { 0.5, C.body }, { 1, C.edge } }, LE = 1, Brightness = 15 })
	-- residue: a mist that keeps the shot's colour and a few flecks, the longest lives of the three moments
	Kit.emitter(ia, { Name = "HitMist", Role = "residue", Tier = 2, Texture = tex(11799607237), Flipbook = "8x8", -- smoke puff flipbook; from ARZIE-BLUE "Cut Smoke"
		Count = 8, Delay = 0.04, Life = { 0.7, 1.2 }, Size = { { 0, 0 }, { 0.2, D * 1.2 }, { 0.4, D * 1.6 }, { 1, D * 1.9 } },
		Transparency = { { 0, 1 }, { 0.15, 0.1 }, { 0.5, 0.35 }, { 1, 1 } }, Speed = { D * 5, D * 11 }, Drag = 5, Spread = 80, Direction = "Front",
		Rotation = { -180, 180 }, Color = { { 0, C.mist }, { 1, C.edge } }, LE = -0.6, Brightness = 5, ZOffset = -0.5 })
	Kit.emitter(ia, { Name = "HitFlecks", Role = "residue", Tier = 3, Texture = tex(18450596124), -- tiny dot cluster; from LOVE-SKILL "Debrisflock"
		Count = 10, Delay = 0.06, Life = { 0.6, 1.1 }, Size = D * 0.42, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 0.5, 0.65 }, { 0.75, 0.2 }, { 1, 1 } },
		Speed = { D * 3, D * 9 }, Drag = 5, Spread = 80, Direction = "Front", Rotation = { -180, 180 }, Color = { { 0, C.core }, { 1, C.body } },
		LE = 1, Brightness = 20 })
	Kit.light(ia, { Name = "HitLight", Tier = 2, Color = C.body, Range = D * 8, Peak = 5, In = 0.02, Hold = 0.03, Out = 0.25 })

	store(folder, launch)
	store(folder, impact)
	return store(folder, body)
end

function Fx.fire(from: Vector3, to: Vector3, opts)
	opts = opts or {}
	local ts = opts.timeScale or 1
	local folder = effectsFolder()
	local bodyTemplate = Fx.build()
	local dir = (to - from).Unit
	local shot = { cancelled = false }

	-- a one-shot burst that Fx.reset can find while it plays (it forgets itself when it has finished)
	local function burst(name: string, cf: CFrame)
		local h = Kit.spawn(folder[Fx.KEY .. name], cf, { quality = opts.quality, speed = ts, onDone = function(done) bursts[done] = nil end })
		bursts[h] = true
		return h
	end

	-- launch burst, looking along the shot
	burst("-LAUNCH", CFrame.lookAt(from, from + dir))

	-- body: a fresh clone per shot (its trail must keep its own history), started as a loop
	local body = bodyTemplate:Clone()
	body:PivotTo(CFrame.lookAt(from, from + dir))
	body.Parent = Kit.container()
	-- speed = ts: the body's loop particles and mesh elements slow down with the shot (1.0.0 left them at real speed)
	local loop = Kit.loop(body, { quality = opts.quality, speed = ts, onDone = function()
		tails[shot] = nil
		body:Destroy()
	end })
	shot.body = body
	shot.loop = loop

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = { Kit.container() }
	for _, i in ipairs(opts.ignore or {}) do table.insert(ignore, i) end
	params.FilterDescendantsInstances = ignore

	local function finish()
		local i = table.find(shots, shot)
		if i then table.remove(shots, i) end
	end

	shot.motion = Kit.projectile({
		carrier = body, from = from, to = to, speed = (opts.speed or SPEED) * ts, params = params,
		onHit = function(pos: Vector3, normal: Vector3, hit: Instance?)
			if shot.cancelled then return end
			-- contact frame: the body's layers stop, the trail fades where it is, the impact owns the screen
			tails[shot] = true -- before the stop: a body with nothing left to fade calls onDone inside it
			loop:Stop()
			if hit then
				burst("-IMPACT", CFrame.lookAt(pos + normal * 0.2, pos + normal * 1.2))
				if ts >= 1 and opts.feel ~= false and RunService:IsClient() then Kit.shake(0.25, 0.22) end
			end
			-- no hit = flew to its maximum range: the body just dies out through its own lifetimes (the fizzle)
			finish()
			if opts.onHit then opts.onHit(pos, normal, hit) end
		end,
	})
	function shot.Cancel(self)
		if self.cancelled then return end
		self.cancelled = true
		self.motion:Cancel()
		loop:Stop(true)
		finish()
	end
	table.insert(shots, shot)
	return shot
end

-- Everything this module put on screen is gone when the call returns: shots in flight, bodies that have hit and are
-- still fading, and the launch and impact bursts.  (handle:Cancel() only removes the shot's flying body; the launch
-- burst of a cancelled shot finishes on its own, 0.5 s.)
function Fx.reset()
	for _, s in ipairs(table.clone(shots)) do s:Cancel() end
	for s in pairs(table.clone(tails)) do s.loop:Stop(true) end -- hard stop during the outro: onDone destroys the body
	for h in pairs(table.clone(bursts)) do h:Cancel(true) end -- back in the pool, particles cleared
	table.clear(tails)
	table.clear(bursts)
	Kit.resetFeel()
end

Fx.capture = { radius = 14, duration = 1.2 }

return Fx
