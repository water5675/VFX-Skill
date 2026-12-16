--!nonstrict
--[[
	Package copy of lab:demos/src/Ninefold.luau at nf12b (examples/DemoNinefold.md is its page; the long
	round-by-round comments were cut to fit the 200,000-character Source limit). History: the mask (nf1-nf3), the jewel and the pearl (nf9-nf10) were all removed; what plays now is v12:
	nine foxfire fur tails over a night pond, a foxfire fireball as the main piece, a burning wearer.
	Needs ReplicatedStorage.VFXSkill.Demos.NinefoldHero.Tail (VFXInstall.content() installs it) and, for the
	Detail / Warp / AlphaErosion layers, Roblox's particle beta (craft/particle-beta.md); without it those layers
	draw plain.

	Ninefold: a nine-tailed foxfire aura, made as a Sol's RNG-style aura of the "hundreds of millions" tier
	(own design: no Sol's RNG aura has a fox; no text anywhere in the picture).

	Brief (from the client, 2026-12-08): "make an aura that sols rng would use for an aura in the hundreds of millions in rarity.
	Be creative like sols rngs aura and be high quality as possible." Bar: craft/the-bar.md (Storm Eye se5d).

	The idea: a celestial white fox spirit adopts the wearer. It has no body, only its presence:
	  1. SIGNATURE: nine giant tails of white-gold foxfire fanned behind the wearer like a peacock fan (each a cubic
	     curve rebuilt every frame: a flame body, a white-hot core and a dark wine partner, tongues, puffs and embers
	     shed along it, a foxfire orb on the curled tip). Every tail sways on its own period with a wave that runs to
	     the tip.
	  2. CENTRE: the star jewel (hoshi-no-tama) held under the spirit's chin: a white-hot core and an ivory-to-gold
	     soul inside a teardrop of light with a flame tip, two precessing rings with electrons, a dark plum disc behind
	     it (nf1d: moved from the tail roots to the chin, where it reads).
	  3. CROWN THAT ACTS: the fox spirit's mask, drawn in light: a pale ivory face fill, gold rim strokes (jaw, ears,
	     crown), solid crimson kitsune markings (brow flame, cheek bars, forehead drop), gold almond eyes with dark rims
	     and slit pupils, foxfire licking off the ears. It faces the viewer, glances, blinks, twitches an ear on every
	     beat, squints on the inhale and stares (and pops 16 %) on the surge.
	  4. FLOOR: a see-through plum seal, gold rims, a counter-turning filigree, a swirl, ripples, and nine foxfire
	     lanterns in a ring (one per tail), lit by a running comet in the reveal.
	  5. NEAR VOLUME: nine kitsunebi wisps with comet trails on tilted orbits; sparkles and fireflies.
	  6. THE WEARER: a see-through gold ForceField shell, fox ears on the head (three tapered solid beams per ear: wine
	     edge, gold body, crimson inner, with small foxfire at the tips), gold slit eyes streaming light, foxfire in
	     the hands, flames on the limbs, an outline-only Highlight.
	  7. RHYTHM: a heartbeat every 1.75 s ripples through the fan tail by tail (tips, lanterns, wisps), the jewel and
	     the floor; every third beat, after a 0.45 s inhale (the fan closes, the wisps and flames are sucked in, the mask
	     squints, the world dims a step), the SURGE: the fan snaps open past its rest, every tip throws a flare, the
	     lanterns throw pillars, the wisps fling out, the jewel bursts, the mask stares.
	  8. REVEAL (the roll cutscene, played as the start-up): the world dims; a comet runs round the floor and lights
	     the nine lanterns; nine wisps rise and converge behind the wearer; IGNITION: the tails whip open; the jewel
	     forms; the mask paints itself stroke by stroke and opens its eyes. OUTRO: the tails fold in, the mask burns
	     away, the jewel implodes, a last flash, the lanterns go out one by one.
	Palette (one strict rule, nf1b): white and gold light; crimson only as painted marks (mask, ear insides); wine,
	plum and ink as the dark partners. No cool accent: the azure soul of nf1a was cut, it read as a second theme.

	API (client):
		Ninefold.start(character | BasePart, opts) -> handle { Stop(self, hard?) }
			opts: quality 1-3, speed (review playback rate), levitate (studs, demo rigs), world (false = no grade)
		Ninefold.demo(opts)   clone of VFXDemoStage.Caster at DEMO_AT with the aura on it -> handle, rig
		Ninefold.cam(name)    review cameras: "front", "back", "side", "wide", "close", "mask", "low", "high"
		Ninefold.orbit(opts)  slow orbit for filming;  Ninefold.reset();  Ninefold.estimate(q)
]]

local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local VS = RS:WaitForChild("VFXSkill")
local Kit = require(VS:WaitForChild("VFXKit"))
local A = require(VS:WaitForChild("VFXAssets"))

local M = {}
M.KEY = "Ninefold"
M.VERSION = "nf12b"
M.HERO = true
M.MASK_ON = false -- nf4: the kitsune mask is gone (the client 2026-12-08)
M.JEWEL_S = 1.3 -- nf4: the jewel's teardrop and glow scale, now the focal point (nf2j 0.7 under the hero mask)
M.PEARL_ON = true
M.PEARL_R = 3.0 -- radius (studs) (nf9a 2.3: an eighth of the fan; nf9e 3.0: still small from the far camera; nf9g 3.6; nf10 3.0: the jewel's flame point adds 2 r of height)
M.PEARL_AT = Vector3.new(0, 14.5, 4) -- nf11b 14.5: the fireball floats clear of the middle tips (at 12 it melted into their fire); nf10 12.0 (the flame point); nf9c 13.8 -> 12.8: sits into the middle tips (the player's camera cut its top); nf9f 13.2 with r 3.6 (cut again)
M.PEARL_JS = 1.1 -- the jewel's heart, glow and dark disc scale inside the pearl
M.PEARL_FORM = 1.1 -- seconds from a spark to full size
M.PEARL_FLOW = 0.9 -- seconds a stream's light takes from a tail tip into the pearl (the flare waits for it)
M.PEARL_C = Color3.fromRGB(150, 222, 255) -- the shell (the tails' foxfire, paler: nf9a's 86, 176, 255 sank into the night)
M.PEARL_C2 = Color3.fromRGB(123, 60, 255) -- the veil round it (violet)
M.PEARL_MID = 0.525 -- the mesh's bounding-box centre above the ball's centre (units of r)
M.PEARL_TIP = 2.05 -- the flame point above the ball's centre (units of r)
M.PEARL_EM = "rbxassetid://134098862777402" -- NF_Pearl_c colour map (model 130170367626577), reused as its emissive mask; b (grooved, cool): 87555994815192, model 93446719889595
M.PEARL_EM_BASE = 0.22 -- nf10b 0.8: a flat cream sticker; nf10a 2.2 burned it
M.PEARL_TINT = Color3.fromRGB(245, 212, 165) -- nf10d: the nacre tinted honey-gold so the sun's shading and highlights show (untinted it read white and flat) to a flat white teardrop (no nacre, no shading)
M.PEARL_EM_TINT = Color3.fromRGB(255, 222, 168)
M.PEARL_SKIN_C = Color3.fromRGB(255, 190, 92) -- the ForceField skin: a golden rim
M.PEARL_W = { core = "#fff3d6", gold = "#ffc860", amber = "#ff8f34", rose = "#ff4f3a", ember = "#b0183e" }
M.PEARL_FIRE = true
M.PEARL_MESH = false
M.PEARL_KAEN = false
-- the halo's flame roots on a teardrop round the jewel (units of r, x sideways, y up from the ball's centre), laid
-- out facing the camera every frame; the crown fire takes the point. nf10c: 11 roots a side, evenly along the outline,
-- each flame licking UP along it (tangent + a little outward), taller toward the top, so the fire flows up both
-- sides and meets at the point (nf10b: 6 roots a side, each flame straight out: a ring of separate candle puffs)
M.PEARL_HALO = {}
do
	local C = { { 0.0, -1.32 }, { 0.7, -1.12 }, { 1.2, -0.62 }, { 1.4, 0.0 }, { 1.32, 0.56 }, { 1.08, 1.06 }, { 0.76, 1.56 },
		{ 0.44, 2.06 }, { 0.16, 2.52 } }
	local Ls = { 0 }
	for i = 2, #C do
		local dx, dy = C[i][1] - C[i - 1][1], C[i][2] - C[i - 1][2]
		Ls[i] = Ls[i - 1] + math.sqrt(dx * dx + dy * dy)
	end
	local N = 11
	for _, sx in ipairs({ -1, 1 }) do
		for k = 1, N do
			local s = (k - 0.35) / N
			local d = s * Ls[#C]
			local i = 2
			while i < #C and Ls[i] < d do i += 1 end
			local f = (d - Ls[i - 1]) / (Ls[i] - Ls[i - 1])
			local tx, ty = C[i][1] - C[i - 1][1], C[i][2] - C[i - 1][2]
			local tl = math.sqrt(tx * tx + ty * ty)
			tx, ty = tx / tl, ty / tl
			local dx, dy = tx * 0.75 + ty * 0.55, ty * 0.75 - tx * 0.55 + 0.3 -- tangent up the outline + outward normal + up
			local dl = math.sqrt(dx * dx + dy * dy)
			table.insert(M.PEARL_HALO, { x = sx * (C[i - 1][1] + (C[i][1] - C[i - 1][1]) * f),
				y = C[i - 1][2] + (C[i][2] - C[i - 1][2]) * f, dx = sx * dx / dl, dy = dy / dl, h = 0.75 + 0.5 * s })
		end
	end
end
M.AURORA_ON = false -- nf9: the aurora (v8) set aside: the client "I love how it looks it's just idk doesn't fit"
M.TAIL_BONES = 12
M.TAIL_MESH_L = 14 -- the tail mesh's rest length in studs (bones 1.167 apart along +Y)
M.TAIL_GLOW_C = Color3.fromRGB(86, 176, 255) -- nf3: foxfire blue (nf2: gold)
M.MASK_K = 1.45 -- hero mask scale: mask r is 4.3 x 5.15 units -> 6.2 x 7.5 studs (nf2 mask g at 1.8: 5.9 x 9.2, a balloon over the fan)
-- emissive masks for the hero SurfaceAppearances (own uploads; set at runtime: the FBX importer has no emissive slot)
M.TAIL_EM = "rbxassetid://75390508902681" -- NF_Tail_s_Emissive (violet -> cyan foxfire); r: 115556110485554 (model 118425320643299); q: 133223156657736 -- NF_Tail_q_Emissive (fur tail q, thin glowing root: model 88924871343021; p: 89636235082315 / 96316549356495; o: 111716679159241 / 121623873990118; n: 77244206635860 / 115623244424607)
M.FUR_R = { 0.75, 1.45, 1.95, 1.6, 0.65 }
M.WAVE = { 0.05, 0.09, 0.14 }
M.WAVE_N = { 0.03, 0.05, 0.08 }
M.GLOW_REST = 0.4 -- the glow shell's opacity at rest (nf2e 0.35); the beat ripple takes it to 1
M.MASK_EM = "rbxassetid://75576639175711" -- NF_Mask_r_Emissive (model 140390056571572); g: 119028627809192
M.TAIL_EM_BASE = 2.0 -- nf4 1.6 -> 2.0 (the tails burn); nf3b (nf3a 1.2 read as opaque blue feathers; 2.2 live burned well; tail s carries a brighter ramp). nf3: the emissive ramp is 0 at the root, so the dark half stays dark and the outer half burns; EmissiveStrength at rest; the beat and the surge push it up (nf2i 0.6 on white fur)
M.MASK_EM_BASE = 1.2
M.MASK_BACK_C = Color3.fromRGB(118, 16, 30) -- crimson lacquer (nf2b near-black: a black Anubis head from behind)
M.MASK_TURN = 6 -- how fast the mask turns to the viewer (1/s)
M.TAILS = 9
M.DEMO_AT = Vector3.new(0, 0, 210)
M.BEAT = 1.75
-- reveal schedule (seconds after start)
M.T_COMET = 0.12
M.T_COMET_END = 0.97
M.T_RISE = 1.0
M.T_IGNITE = 1.55
M.T_JEWEL = 1.9
M.T_MASK = 2.3
M.T_EYES = 3.05
M.T_BEAT1 = 3.45
-- geometry relative to the HumanoidRootPart, in its yaw frame (+X right, +Y up, +Z behind the wearer)
M.ROOT = Vector3.new(0, -0.9, 0.7)
M.JEWEL = Vector3.new(0, 9.2, 0.2) -- nf4: 7.4 -> 9.2, into the fan's notch where the mask was; z 2.2 -> 0.2 (nf4a: inside the centre tail's fur); nf2h 9.6 -> 7.4, under the lowered mask; held under the spirit's chin, a little in front of the mask (nf1c: lost among the tail roots)
M.MASK = Vector3.new(0, 12.6, 2.6) -- nf2d: raised into the crescent's notch; nf2h 14.6 -> 12.6: framed by the tails (nf2g: high above them on a ghost neck)
M.MASK_S = 0.75
M.FAN_STEP = math.rad(16) -- nf2h 17 -> 16; nf2a 21: nine fat modelled tails at +-84 degrees lay flat as a lotus; nf2g 17 with the tips turned out (nf2f 14: a candelabra)
M.BASE_CURL = 0.3 -- the base leaves at this share of the tail's angle, then swings out
M.FAN_TILT = math.rad(14) -- nf2e: 25 leaned the tails at the player's camera, so they foreshortened into bulbs
M.TAIL_L = 18
M.TAIL_W = 3.0 -- the width that shows at the widest point of the centre tail (nf1b 3.8: the nine merged into one cloud)
M.STRIP_K = 3 -- strip textures (ragged, soft) light about the middle third of their width
M.TIP_CURL = 1.0 -- nf2h 1.2 -> 1.0: swinging tails drooped to the floor; the tip's angle from the vertical, as a share of the tail's own angle (nf1b 0.38: tips converged; nf2f 0.5: upturned fur tips read as candles; nf2g: the tips turn out like brush strokes)
-- floor (relative to the floor point under the wearer)
M.SEAL_R = 14 -- about 6 character heights across, the Sol's RNG top tier's measured footprint (study A)
M.LANTERN_R = 12.2
M.TIP_U = { 0.18, 0.36, 0.54, 0.72, 0.9 }
M.PAW_R = 8.4
M.PAW_STEP = 1.6
M.PAW_SIDE = 0.5
M.PAW_SPEED = 12
M.PAW_LIFE = 2.8
M.T_PAW = M.T_IGNITE + 0.5
M.SEAL_SPIN = -9 -- the crest's turn (degrees a second); every copy starts at the same angle, so the nine tails never double
M.LANTERN_H = 1.1 -- nf5: the lanterns float above the pond
M.RUN_RATE = 0.75 -- runs a second per tail
M.RUN_TURNS = 2.5 -- turns round the tail per run

----------------------------------------------------------------------------------------------------
-- textures: the reference place's catalogue (references/reference-textures.md); own kit strip for the cores
----------------------------------------------------------------------------------------------------
local TX = {
	smoke = 7216852031, -- textured dark smoke puff
	swirlSmoke = 7451746284, -- bright swirled smoke puff
	spindle = 106048361727685, -- thin pointed spindle with a bright core
	dot = 8030760338, -- small bright dot
	sparkle = 89272816038619, -- 4x4 four-point sparkles
	glint = 73245886600206, -- four-point glint
	glowSoft = 16879789169, -- round soft blob
	glowCore = 12386378844, -- small bright dot with a soft halo
	glow = 6673021984, -- wide soft glow
	ringSwirl = 139071870446239, -- thin swirling ring
	ringFringe = 12402897209, -- soft ring with a radial fringe
	ringCrisp = 133650067075481, -- crisp ring with a ragged outer fringe
	ring = 16877946118, -- clean thin ring, drawn at 0.65 of the half-width
	seal = 71046177668087, -- ornate filigree ring
	arcRing = 133073163609304, -- ring of sparkling arcs
	swirl = 13367229656, -- two-crescent swirl
	ripple = 16877839414, -- 4x4 ring outlines growing
	starburst = 16892247104, -- spiky starburst ring
	wisp = 13013256540, -- 4x4 white wispy puffs
	tongue = 8133845150, -- one pointed flame tongue (opaque black background: LE 1 only)
	outline = 116213970344441, -- 2x2 hollow flame outlines
	blob = 100867778640864, -- 4x4 white flame-like blobs
	strands = 1246346065, -- bright braided strands (beam strip)
	ragged = 16892471050, -- tall ragged-edged band (beam strip)
	soft = 16892512753, -- soft vertical band (beam strip)
	energyV = A.T.energy_strip_v, -- own: flowing energy streaks with a bright core line, along a beam
	swirlRingSmall4 = 92158933214414, -- 4x4 small swirl ring frames
	crest = 93211840584998, -- own (nf5, tools/ninefold/nf_textures.py): nine fox tails swirling in a double ring, pearls at the tips
	paw = 139796991064534, -- own (nf5): one fox paw print, toes up (+V)
}
M.TX = TX
local FIRE_ROLL = 16860219678
local FIRE_LADDER = { { 0, "#e8fbff" }, { 0.06, "#8fe6ff" }, { 0.3, "#2fb0ff" }, { 0.6, "#3f5cff" }, { 1, "#6a3cff" } }

local P = {
	white = "#f2f8ff", ivory = "#d6f0ff", pale = "#8fe6ff", gold = "#3fb4ff", amber = "#4a62ff",
	vermilion = "#7b3cff", crimson = "#5a1fd0", wine = "#2c0b6a", plum = "#170a3a", ink = "#07051a",
	ice = "#c9f3ff", azure = "#4cc6ff", hot = "#b9a6ff", red = "#d0142c",
}
M.P = P

----------------------------------------------------------------------------------------------------
M.BETA = true
M.TAIL_FF_TEX = "rbxassetid://74727130736822" -- nf7c: the nebula map, as the tail shells' ForceField pattern
M.SHORE_N = 24 -- nf7h: foxfire points round the pond's edge
M.SHORE_K = 0.9 -- their radius, x M.SEAL_R
M.SHORE_LEAN = math.rad(38) -- how far the shore flames lean the arms' way
M.AURORA_RAY_TEX = 102014268405025 -- NF_AuroraRay_c: nine strands on close, soft feet, brightest just above them
-- (75168233280736 spread the feet over a third of the sprite; 101904069146252 ended every strand in a droplet)
M.AURORA_SEG = 4.5 -- studs of foot per carrier
M.AURORA_RATE = 0.7 -- rays a second per carrier (x the beat and the surge)
M.AURORA_NIGHT_RATE = 0.6 -- night puffs a second per carrier
M.AURORA_WAVE = 3 -- studs the foot waves up and down along a curtain (a flowing hem, made of the rays' feet)
M.AURORA_UNROLL = 1.4 -- seconds for a curtain to light from the tail tips to its far end
M.AURORA_BACK = 2.5 -- how far behind the fan (studs from the night's centre, away from the camera); nf8b 6.5 hung
-- the curtains behind the night smoke (5.5 + its ZOffset -2), which drew over them
M.AURORA_FOLLOW = 1.2 -- how fast the curtains turn to face a moving camera (1/s): slower than the night, so they parallax
M.T_AURORA = 2.6 -- the curtains rise (after the tails light)
M.AURORA = {
	{ p0 = Vector3.new(-28, -1, 0.5), p1 = Vector3.new(4, 7, -1), w = 26, wk = { 0.7, 1 }, f = { 2.5, -3 },
		br = 1.0, z = -1.2, tint = "#f4fbff" },
	{ p0 = Vector3.new(0, 9, -2), p1 = Vector3.new(30, 15, -2.5), w = 22, wk = { 0.85, 0.75 }, f = { -3, 2.5 },
		br = 0.9, z = -1.3, tint = "#eef0ff" },
	{ p0 = Vector3.new(-24, 17, -3.5), p1 = Vector3.new(2, 23, -4), w = 18, wk = { 0.8, 1 }, f = { 2, 3 },
		br = 0.8, z = -1.6, tint = "#d8d0ff" },
}
M.CUR_PER = 2.6 -- nf7: one foxfire current's run from the feet to the crest's rim (s)
M.CUR_SWEEP = 1.9 -- and how far it turns on the way (rad): a spiral arm, not a ring
local BT = { -- own uploads (tools/ninefold/nf6_textures.py)
	nebula = 74727130736822, caustic = 71406598634776, fire = 116268030408690, -- Detail maps: grey, seamless
	flow = 126936058406183, swirl = 91128239918486, -- Warp maps: RG (flow streaked along V; swirl = a vortex)
	pawE = 114672010083169, -- the paw print with a grainy alpha, for erosion
	cloud = "default", noise = "default", -- the beta's built-in cloud (Detail) and simplex noise (Warp)
}
M.BT = BT
-- per emitter name. Detail = BT key, DSize, DSquash, DScroll {x, y} (UV a second; -y = up), DRot, DRotSpeed;
-- Warp = BT key, WSize, WSquash, WScroll {x, y}, WRot, WRotSpeed, Base (BaseWarpStrength), DWarp
-- (DetailWarpStrength); Erode (AlphaErosion); BrK (Brightness factor: a Detail map's grey darkens the sprite)
local BFX = {
	-- the tails: the flames lick and tear, the halo behind each tail carries rising fire streaks
	TailBlaze = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2.2 }, Base = { { 0, 0.15 }, { 1, 0.55 } }, BrK = 0.65 },
	TipFire = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = { { 0, 0.15 }, { 1, 0.6 } }, BrK = 0.6 },
	TailOutline = { Warp = "noise", WSize = 1.2, WRot = { 0, 360 }, WScroll = { 0, -1.5 }, Base = 0.35, BrK = 0.55 },
	TailHalo = { Detail = "nebula", DSize = 0.5, DRot = { 0, 360 }, DRotSpeed = { -20, 20 }, Warp = "swirl", Base = 0,
		DWarp = 1.5, BrK = 1.4 }, -- nf7a 1.5: the starry gas hardly showed past the fur; nf7b 2.0; nf7d 1.4 (on the night now)
	PondNight = { Detail = "nebula", DSize = 0.45, DRot = { 0, 360 }, DRotSpeed = { -6, -6 }, Warp = "noise",
		WScroll = { 0.02, 0.015 }, Base = 0.3, DWarp = 1 },
	CurrentFlame = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = { { 0, 0.15 }, { 1, 0.55 } } },
	CurrentBurst = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = { { 0, 0.15 }, { 1, 0.6 } } },
	ShoreFlame = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = { { 0, 0.15 }, { 1, 0.55 } } },
	ShoreNight = { Detail = "nebula", DSize = 0.6, DRot = { 0, 360 }, DRotSpeed = { -10, 10 }, Warp = "swirl",
		WRot = { 0, 360 }, Base = { { 0, 0.4 }, { 1, 1.8 } }, DWarp = 1, Erode = { { 0, 0.05 }, { 0.5, 0.2 }, { 1, 0.5 } } },
	TailNight = { Detail = "nebula", DSize = 0.6, DRot = { 0, 360 }, DRotSpeed = { -12, 12 }, Warp = "noise",
		WScroll = { 0.03, 0.02 }, Base = 0.4, DWarp = 1 }, -- nf7d: the night smoke's own recipe (Nebula), per tail
	TailFur = { Detail = "nebula", DSize = 0.6, DRot = { 0, 360 }, DScroll = { 0.04, -0.25 }, Warp = "noise", WSize = 1.2,
		WRot = { 0, 360 }, WScroll = { 0, -0.8 }, Base = 0.5, BrK = 1.5 },
	TailTendril = { Warp = "swirl", WRot = { 0, 360 }, Base = { { 0, 0.4 }, { 1, 2.4 } },
		Erode = { { 0, 0.25 }, { 0.5, 0.5 }, { 1, 0.85 } } },
	TailSmoke = { Warp = "noise", WRot = { 0, 360 }, Base = 1.2, Erode = { { 0, 0 }, { 0.45, 0.2 }, { 1, 0.7 } } },
	TipGlow = { Detail = "fire", DSize = 0.6, DScroll = { 0, -1 }, BrK = 0.9 }, -- nf7c 1.3 -> 0.9
	RootFlame = { Warp = "flow", WSize = 1.3, WScroll = { 0, -1.5 }, Base = 0.4 },
	JewelSoul = { Warp = "swirl", WRot = { 0, 360 }, WRotSpeed = { 60, 120 }, Base = 1.0 },
	LanternFlame = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = { { 0, 0.1 }, { 1, 0.5 } } },
	LanternOutline = { Warp = "noise", WSize = 1.2, WRot = { 0, 360 }, Base = 0.35 },
	PawFlame = { Warp = "flow", WSize = 1.3, WScroll = { 0, -2 }, Base = 0.4 },
	-- the night: gas with its own stars, winding into spirals; dark tendrils dissolve
	Nebula = { Detail = "nebula", DSize = 0.7, DRot = { 0, 360 }, DRotSpeed = { 6, 10 }, Warp = "noise",
		WScroll = { 0.03, 0.02 }, Base = 0.4, DWarp = 1 },
	NebulaGlow = { Detail = "nebula", DSize = 0.55, DRot = { 0, 360 }, Warp = "swirl", Base = { { 0, 0.3 }, { 1, 2.4 } },
		DWarp = 0.6, BrK = 1.5 }, -- nf6a 1.25: the map's grey dimmed the violet clouds
	NebulaVortex = { Warp = "swirl", Base = { { 0, 1 }, { 1, 3 } }, Erode = { { 0, 0.12 }, { 0.5, 0.3 }, { 1, 0.6 } } },
	NebulaArms = { Warp = "swirl", Base = 1.0 },
	NebulaHeart = { Detail = "nebula", DSize = 0.8, DRot = { 0, 360 }, DRotSpeed = { -14, -8 }, Warp = "swirl", Base = 0,
		DWarp = 2.5, BrK = 1.3 },
	NebulaRim = { Warp = "noise", WRot = { 0, 360 }, WScroll = { 0.05, 0.03 }, Base = 0.9 },
	NebulaTeal = { Warp = "swirl", Base = { { 0, 0.5 }, { 1, 2.2 } } },
	NebulaWisp = { Warp = "flow", WRot = { 0, 360 }, Base = 1.3, Erode = { { 0, 0 }, { 1, 0.25 } } },
	-- the pond: the crest wobbles under the water, ripples break up, the mist curls, the prints burn away
	Seal = { Warp = "noise", WSize = 2, WScroll = { 0.025, 0.018 }, Base = 0.05 },
	PondRipple = { Warp = "flow", WSize = 0.6, WScroll = { 0.06, 0 }, Base = 0.45, Erode = { { 0, 0 }, { 0.5, 0.25 }, { 1, 0.85 } } },
	PondMist = { Warp = "noise", WRot = { 0, 360 }, WScroll = { 0.04, 0.02 }, Base = 1.4,
		Erode = { { 0, 0.1 }, { 0.5, 0.25 }, { 1, 0.55 } }, BrK = 1.25 },
	Paw = { Erode = { { 0, 0 }, { 0.3, 0.04 }, { 0.75, 0.5 }, { 1, 0.92 } } },
	PawRipple = { Warp = "flow", Base = 0.5, Erode = { { 0, 0 }, { 1, 0.7 } } },
	LanternPool = { Detail = "caustic", DSize = 0.45, DRot = { 0, 360 }, DScroll = { 0.05, 0.03 }, Warp = "noise",
		WScroll = { 0.05, 0.05 }, Base = 0, DWarp = 0.8, BrK = 1.5 },
	LanternDrip = { Warp = "flow", Base = 0.5 },
	PondCaustic = { Detail = "caustic", DSize = 0.28, DRot = { 0, 360 }, DScroll = { 0.025, 0.012 }, Warp = "noise",
		WSize = 0.7, WScroll = { 0.04, 0.03 }, Base = 0, DWarp = 0.9 },
	PondSky = { Detail = "nebula", DSize = 0.4, DRot = { 0, 360 }, DRotSpeed = { -9, -9 } },
}
M.BFX = BFX

local function applyBeta(e, b)
	local function cont(key)
		local id = BT[key]
		return id ~= "default" and Content.fromUri("rbxassetid://" .. tostring(id)) or nil
	end
	return pcall(function()
		if b.Detail then
			e.DetailEnabled = true
			local c = cont(b.Detail)
			if c then e.DetailContent = c end
			if b.DSize then e.DetailSize = Kit.ns(b.DSize) end
			if b.DSquash then e.DetailSquash = Kit.ns(b.DSquash) end
			if b.DScroll then
				e.DetailScrollSpeedX = Kit.ns(b.DScroll[1])
				e.DetailScrollSpeedY = Kit.ns(b.DScroll[2])
			end
			if b.DRot then e.DetailRotation = Kit.range(b.DRot) end
			if b.DRotSpeed then e.DetailRotSpeed = Kit.range(b.DRotSpeed) end
		end
		if b.Warp then
			e.WarpEnabled = true
			local c = cont(b.Warp)
			if c then e.WarpContent = c end
			if b.WSize then e.WarpSize = Kit.ns(b.WSize) end
			if b.WSquash then e.WarpSquash = Kit.ns(b.WSquash) end
			if b.WScroll then
				e.WarpScrollSpeedX = Kit.ns(b.WScroll[1])
				e.WarpScrollSpeedY = Kit.ns(b.WScroll[2])
			end
			if b.WRot then e.WarpRotation = Kit.range(b.WRot) end
			if b.WRotSpeed then e.WarpRotSpeed = Kit.range(b.WRotSpeed) end
			e.BaseWarpStrength = Kit.ns(b.Base or 1)
			e.DetailWarpStrength = Kit.ns(b.DWarp or 0)
		end
		if b.Erode then e.AlphaErosion = Kit.ns(b.Erode) end
		if b.BrK then e.Brightness *= b.BrK end
	end)
end

----------------------------------------------------------------------------------------------------
-- helpers
----------------------------------------------------------------------------------------------------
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

local function manual(s) -- fired or switched by this module, never by the cue player
	s.Tier = 9
	s.Locked = s.Locked == true
	return s
end

local function mbeam(parent, a0, a1, s) -- a beam the module draws and sizes every frame
	s.Tier = 9
	s.Enabled = false
	return Kit.beam(parent, a0, a1, s)
end

local function axisCF(pos, xdir)
	local x = xdir.Magnitude > 1e-4 and xdir.Unit or Vector3.xAxis
	local y = Vector3.yAxis - x * x.Y
	if y.Magnitude < 1e-3 then y = Vector3.zAxis - x * x.Z end
	return CFrame.fromMatrix(pos, x, y.Unit)
end

local function aimCF(pos, dir) -- +Y (emitter Direction "Top") along dir
	local y = dir.Magnitude > 1e-4 and dir.Unit or Vector3.yAxis
	local x = y:Cross(Vector3.zAxis)
	if x.Magnitude < 1e-3 then x = Vector3.xAxis end
	return CFrame.fromMatrix(pos, x.Unit, y)
end

local function furR(u) -- nf5: the fur's radius along the tail (M.FUR_R at M.TIP_U), for the spiral runner
	local U, R = M.TIP_U, M.FUR_R
	if u <= U[1] then return R[1] * (0.5 + 0.5 * u / U[1]) end
	for k = 2, #U do
		if u <= U[k] then
			return R[k - 1] + (R[k] - R[k - 1]) * (u - U[k - 1]) / (U[k] - U[k - 1])
		end
	end
	return R[#R] * math.max(0, (1 - u) / (1 - U[#U]))
end

local function bez(p0, p1, p2, p3, u)
	local v = 1 - u
	return p0 * (v * v * v) + p1 * (3 * v * v * u) + p2 * (3 * v * u * u) + p3 * (u * u * u)
end

local function bezT(p0, p1, p2, p3, u)
	local v = 1 - u
	return (p1 - p0) * (3 * v * v) + (p2 - p1) * (6 * v * u) + (p3 - p2) * (3 * u * u)
end

local function clamp01(x) return math.clamp(x, 0, 1) end
local function easeOut3(u) u = clamp01(u) return 1 - (1 - u) ^ 3 end
local function backOut(u, s)
	u = clamp01(u)
	s = s or 1.9
	local v = u - 1
	return 1 + (s + 1) * v * v * v + s * v * v
end

-- the mask, drawn in its own plane (x right, y up, studs at MASK_S = 1); jaw and ears drawn from the chin upward
local STROKES = {}
local function stroke(name, kind, order, p0, c1, c2, p3, side)
	table.insert(STROKES, { name = name, kind = kind, order = order, p = { p0, c1, c2, p3 }, side = side or 0 })
end
local function mir(v) return Vector2.new(-v.X, v.Y) end
local function pair(name, kind, order, p0, c1, c2, p3)
	stroke(name .. "L", kind, order, p0, c1, c2, p3, -1)
	stroke(name .. "R", kind, order, mir(p0), mir(c1), mir(c2), mir(p3), 1)
end
local V2 = Vector2.new
pair("Jaw", "line", 0, V2(0, -5.9), V2(-3.6, -3.6), V2(-5.0, 0.2), V2(-3.6, 2.0))
pair("EarO", "ear", 1, V2(-3.6, 2.0), V2(-4.9, 3.6), V2(-5.5, 5.6), V2(-5.1, 7.3))
pair("EarI", "ear", 2, V2(-5.1, 7.3), V2(-4.0, 6.1), V2(-2.6, 4.7), V2(-1.5, 3.4))
stroke("Crown", "line", 3, V2(-1.5, 3.4), V2(-0.5, 3.05), V2(0.5, 3.05), V2(1.5, 3.4), 0)
M.EAR_TIP = V2(-5.1, 7.3)
M.EAR_MID = V2(-3.9, 4.9)
pair("Muzzle", "muzzle", 4, V2(-0.55, -0.2), V2(-0.6, -2.0), V2(-0.45, -3.8), V2(-0.22, -5.0))
pair("Brow", "mark", 5, V2(-0.9, 1.25), V2(-1.8, 2.6), V2(-3.2, 2.2), V2(-3.0, 3.6))
pair("CheekA", "mark", 6, V2(-1.5, -1.2), V2(-2.4, -0.9), V2(-3.2, -1.3), V2(-4.0, -0.7))
pair("CheekB", "mark", 7, V2(-1.4, -2.1), V2(-2.3, -2.2), V2(-3.0, -2.6), V2(-3.6, -2.3))
pair("Forehead", "mark", 8, V2(0, 1.15), V2(-0.55, 1.6), V2(-0.35, 2.3), V2(0, 2.95))
pair("EyeU", "eye", 9, V2(-0.85, 0.35), V2(0, 0), V2(0, 0), V2(-3.0, 1.55))
pair("EyeD", "eye", 9, V2(-0.85, 0.35), V2(0, 0), V2(0, 0), V2(-3.0, 1.55))
M.STROKES = STROKES

local STROKE_STYLE = {
	line = { glowW = 2.3, coreW = 0.95, glowC = { { 0, P.pale }, { 1, P.gold } }, coreC = { { 0, P.white }, { 1, P.ivory } }, glowBr = 1.7, coreBr = 3 },
	ear = { glowW = 2.3, coreW = 0.95, glowC = { { 0, P.pale }, { 1, P.amber } }, coreC = { { 0, P.white }, { 1, P.pale } }, glowBr = 1.7, coreBr = 3 },
	muzzle = { glowW = 1.4, coreW = 0.6, glowC = { { 0, P.gold }, { 1, P.amber } }, coreC = { { 0, P.ivory }, { 1, P.pale } }, glowBr = 1.1, coreBr = 2.2 },
	mark = { glowW = 1.8, coreW = 0.78, glowC = { { 0, P.vermilion }, { 1, P.crimson } }, coreC = { { 0, P.crimson }, { 1, P.crimson } },
		glowBr = 1.0, coreBr = 1, solid = true, taper = 0.22, glowT = 0.55 },
	eye = { glowW = 1.5, coreW = 0.24, glowC = { { 0, P.pale }, { 1, P.gold } }, coreC = { { 0, P.ink }, { 1, P.ink } },
		glowBr = 2.2, coreBr = 1, solid = true },
}

local function tailParams(i)
	local c = (i - 5) / 4 -- -1 .. 1
	local ws = { 1.13, 1.47, 1.29, 1.71, 1.06, 1.58, 1.37, 1.83, 1.21 }
	return {
		theta = (i - 5) * M.FAN_STEP,
		-- back-lean per tail, alternating layers (centre 25 deg): reads as a fan from behind and as a spray from the side
		tilt = M.FAN_TILT + math.rad(({ -18, 24, -8, 30, 2, 30, -8, 24, -18 })[i]), -- nf2j wider (nf2i: brushes in a cup from the side)
		len = M.TAIL_L * (0.68 + 0.32 * math.abs(c) ^ 1.2),
		w = ws[i],
		w2 = ws[i] * 0.73 + 0.11,
		ph = i * 1.37,
		ph2 = i * 2.11 + 0.4,
		rootOff = Vector3.new(0.9 * c, -0.5 * math.abs(c), (i % 2 == 0) and 0.35 or 0),
	}
end

local function wispParams(i)
	local f = function(k) return (i * k) % 1 end
	return {
		r = 5.6 + 2.8 * f(0.37),
		h = 1.4 + 9.2 * f(0.61),
		w = (i % 2 == 0 and -1 or 1) * (0.85 + 0.75 * f(0.53)),
		tilt = math.rad(-24 + 48 * f(0.29)),
		roll = math.rad(-14 + 28 * f(0.83)),
		a0 = i * 0.7,
	}
end

----------------------------------------------------------------------------------------------------
-- the template
----------------------------------------------------------------------------------------------------
function M.build()
	local fx = Kit.root(M.KEY, CFrame.identity)
	fx:SetAttribute("NinefoldVersion", M.VERSION)
	-- every module-driven attachment lives on Drive; the module sets their WorldCFrame each frame
	local drive = Kit.carrier(fx, "Drive", CFrame.identity, Vector3.new(0.2, 0.2, 0.2))
	local function att(name) return Kit.attachment(drive, name, CFrame.identity) end

	------------------------------------------------------------------ FLOOR (follows the wearer)
	local floor = Kit.carrier(fx, "Floor", CFrame.new(0, 0.08, 0), Vector3.new(4, 0.2, 4))
	floor:SetAttribute("FloorOff", 0.08)
	local R = M.SEAL_R
	-- see-through plum seal: 2-3 copies alive, never a hole
	loopE(floor, flatS({ Name = "Shade", Texture = TX.smoke, Delay = 0.1, Tier = 1, Rate = 1.2, Life = { 2.0, 2.4 },
		Rotation = { -180, 180 }, RotSpeed = { -14, 14 }, Size = { { 0, R * 0.8 }, { 0.3, R * 1.0 }, { 1, R * 1.06 } },
		Transparency = { { 0, 1 }, { 0.3, 0.28 }, { 0.7, 0.28 }, { 1, 1 } }, Color = { { 0, "#1a0f46" }, { 1, "#08061e" } },
		LE = -1.6, Brightness = 2.2, ZOffset = -0.05 }))
	loopE(floor, flatS({ Name = "Pool", Texture = TX.glow, Delay = 0.15, Tier = 1, Rate = 1.3, Life = { 2.0, 2.3 },
		Size = { { 0, R * 0.78 }, { 1, R * 0.86 } }, Transparency = { { 0, 1 }, { 0.3, 0.55 }, { 0.7, 0.55 }, { 1, 1 } },
		Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 0.6, ZOffset = -0.03 })) -- nf2c / nf2g: the floor out-shone the tails
	loopE(floor, flatS({ Name = "Rim", Texture = TX.ring, Delay = 0.2, Tier = 1, Rate = 2.2, Life = 1.5,
		Size = { { 0, R / 0.65 * 0.985 }, { 1, R / 0.65 } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 0.8, 0.3 }, { 1, 1 } },
		Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 0.6, ZOffset = 0.03 }))
	loopE(floor, flatS({ Name = "RimFine", Texture = TX.ring, Delay = 0.3, Tier = 2, Rate = 2.2, Life = 1.5,
		Size = { { 0, (R - 1.5) / 0.65 }, { 1, (R - 1.45) / 0.65 } }, Transparency = { { 0, 1 }, { 0.2, 0.35 }, { 0.8, 0.35 }, { 1, 1 } },
		Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 0.7, ZOffset = 0.028 }))
	if M.HERO then
		loopE(floor, flatS({ Name = "Seal", Texture = TX.crest, Delay = 0.55, Tier = 1, Rate = 0.6, Life = 3.4,
			Rotation = { 0, 0 }, RotSpeed = { M.SEAL_SPIN, M.SEAL_SPIN }, Size = { { 0, R * 0.9 }, { 1, R * 0.9 } },
			Transparency = { { 0, 1 }, { 0.15, 0.3 }, { 0.85, 0.3 }, { 1, 1 } }, Color = { { 0, P.pale }, { 1, P.gold } },
			LE = 1, Brightness = 1.6, ZOffset = 0.02 })) -- nf7f 1.4 -> 1.6 (on the dark pond)
		-- slow rings spreading over the pond from the wearer's feet
		loopE(floor, flatS({ Name = "PondRipple", Texture = TX.ring, Delay = 0.8, Tier = 1, Rate = 0.9, Life = { 2.6, 3.0 },
			Size = { { 0, 1.2 }, { 1, R / 0.65 } }, Transparency = { { 0, 1 }, { 0.08, 0.4 }, { 1, 1 } },
			Color = { { 0, P.ice }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.2, ZOffset = 0.035 }))
		if M.BETA then
			loopE(floor, flatS({ Name = "PondCaustic", Texture = TX.glowSoft, Delay = 0.7, Tier = 1, Rate = 0.8, Life = { 3.2, 3.6 },
				Size = { { 0, R * 0.95 }, { 1, R * 1.0 } }, Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.75, 0.35 }, { 1, 1 } },
				Color = { { 0, P.ice }, { 1, P.pale } }, LE = 1, Brightness = 1.1, ZOffset = 0.012 })) -- nf6a 1.6 drowned the crest; nf7f 0.9 -> 1.1
		end
		loopE(floor, flatS({ Name = "PondNight", Texture = TX.smoke, Delay = 0.2, Tier = 1, Rate = 1.2, Life = { 3.0, 3.6 },
			Rotation = { -180, 180 }, RotSpeed = { -6, 6 }, Size = { { 0, R * 0.82 }, { 1, R * 0.94 } },
			Transparency = { { 0, 1 }, { 0.3, 0.3 }, { 0.7, 0.32 }, { 1, 1 } },
			Color = { { 0, "#1b0f4a" }, { 0.5, "#0e0830" }, { 1, "#07051a" } }, LE = 0, Brightness = 1, ZOffset = -0.045 }))
		for j = 1, M.TAILS do
			local fc = Kit.attachment(floor, "FC" .. j, CFrame.new(0, 0.15, 0))
			Kit.emitter(fc, manual({ Name = "CurrentTrail", Texture = TX.glowCore, Locked = false, Rate = 90, Life = { 1.4, 1.8 }, -- nf7f 0.9-1.3: longer arms
				Speed = { 0, 0.15 }, Spread = 180, Size = { { 0, 1.0 }, { 0.3, 0.72 }, { 1, 0 } }, -- nf7g 0.85 -> 1.0
				Transparency = { { 0, 0.1 }, { 0.6, 0.35 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.12, P.pale }, { 0.45, P.gold }, { 0.8, P.amber }, { 1, P.vermilion } }, LE = 1,
				Brightness = 2.6, ZOffset = 0.1 }))
			Kit.emitter(fc, manual({ Name = "CurrentGlow", Texture = TX.glow, Locked = false, Rate = 24, Life = { 0.45, 0.6 },
				Size = { { 0, 1.3 }, { 1, 0.5 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.2, ZOffset = 0.08 }))
			Kit.emitter(fc, manual({ Name = "CurrentGlint", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "OneShot",
				Locked = false, Rate = 7, Life = { 0.5, 0.9 }, Speed = { 0.3, 1 }, Spread = 180, Accel = Vector3.new(0, 1.2, 0),
				Size = { { 0, 0 }, { 0.3, 0.38, 0.1 }, { 1, 0 } }, Color = { { 0, P.white }, { 1, P.ice } },
				LE = 1, Brightness = 9, ZOffset = 0.3 }))
			Kit.emitter(fc, manual({ Name = "CurrentFlame", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
				Locked = false, Rate = 60, Life = { 0.35, 0.6 }, Speed = { 3, 6 }, Accel = Vector3.new(0, 7, 0), Drag = 3, Spread = 15,
				Rotation = { 90, 90 }, Size = { { 0, 0 }, { 0.2, 1.35, 0.35 }, { 0.6, 0.9, 0.2 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 0.3, P.gold }, { 0.7, P.amber }, { 1, P.vermilion } }, LE = 1, Brightness = 1.8,
				ZOffset = 0.2 }))
			Kit.emitter(fc, manual({ Name = "CurrentEmber", Texture = TX.dot, Direction = "Top", Locked = false, Rate = 14,
				Life = { 0.7, 1.3 }, Speed = { 2, 5 }, Spread = 35, Accel = Vector3.new(0, 3, 0), Drag = 1,
				Size = { { 0, 0.13, 0.04 }, { 0.6, 0.09 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 12, ZOffset = 0.3 }))
			Kit.emitter(fc, manual({ Name = "CurrentBurst", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
				Locked = false, Life = { 0.3, 0.55 }, Speed = { 7, 13 }, Accel = Vector3.new(0, 6, 0), Drag = 3, Spread = 38,
				Rotation = { 90, 90 }, Size = { { 0, 0 }, { 0.2, 1.3, 0.3 }, { 0.6, 0.8, 0.2 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.1, 0.12 }, { 0.6, 0.4 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 0.3, P.gold }, { 0.7, P.amber }, { 1, P.vermilion } }, LE = 1, Brightness = 2,
				ZOffset = 0.25 }))
		end
		for k = 1, M.SHORE_N do
			local a = (k - 1) / M.SHORE_N * math.pi * 2
			local radial = Vector3.new(math.cos(a), 0, -math.sin(a))
			local tang = Vector3.new(-math.sin(a), 0, -math.cos(a)) -- the arms' direction of travel (counter-clockwise from above)
			local yA = Vector3.yAxis * math.cos(M.SHORE_LEAN) + tang * math.sin(M.SHORE_LEAN)
			local sa = Kit.attachment(floor, "SH" .. k, CFrame.fromMatrix(radial * (R * M.SHORE_K) + Vector3.new(0, 0.1, 0), radial, yA))
			loopE(sa, { Name = "ShoreFlame", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
				Delay = M.T_IGNITE + 0.4 + 0.02 * k, Tier = 1, Rate = 15, Life = { 0.5, 0.85 }, Speed = { 2.5, 5 },
				Accel = Vector3.new(0, 5, 0), Drag = 2.5, Spread = 20, Rotation = { 90, 90 },
				Size = { { 0, 0 }, { 0.2, 1.8, 0.5 }, { 0.65, 1.2, 0.35 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.1, 0.2 }, { 0.6, 0.45 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 0.3, P.gold }, { 0.7, P.amber }, { 1, P.vermilion } }, LE = 1, Brightness = 2.1,
				ZOffset = 0.15 })
			loopE(sa, { Name = "ShoreNight", Texture = TX.swirlSmoke, Direction = "Right", Locked = false,
				Delay = M.T_IGNITE + 0.2 + 0.02 * k, Tier = 1, Rate = 1.4, Life = { 1.8, 2.6 }, Speed = { 0.8, 1.8 }, Spread = 25,
				Drag = 0.6, Accel = Vector3.new(0, 0.3, 0), Rotation = { -180, 180 }, RotSpeed = { -20, 20 },
				Size = { { 0, 1.8 }, { 0.5, 3.4 }, { 1, 4.4 } }, Transparency = { { 0, 1 }, { 0.25, 0.55 }, { 0.7, 0.7 }, { 1, 1 } },
				Color = { { 0, "#3a2390" }, { 0.5, "#21125e" }, { 1, "#0e0830" } }, LE = 0, Brightness = 1, ZOffset = -0.3 })
		end
		-- foxfire mist hovering on the water
		local mist = Kit.carrier(fx, "MistC", CFrame.new(0, 0.7, 0), Vector3.new(R * 1.7, 0.5, R * 1.7))
		mist:SetAttribute("FloorOff", 0.7)
		loopE(mist, { Name = "PondMist", Texture = TX.swirlSmoke, Shape = "Box", ShapeStyle = "Volume", Locked = false,
			Delay = M.T_IGNITE, Tier = 2, Rate = 12, Life = { 3, 4 }, Speed = { 0.2, 0.7 }, Spread = 180, Drag = 0.4,
			Rotation = { -180, 180 }, RotSpeed = { -12, 12 }, Size = { { 0, 2.5 }, { 0.5, 4.5, 1 }, { 1, 5.5 } },
			Transparency = { { 0, 1 }, { 0.3, 0.66 }, { 0.7, 0.72 }, { 1, 1 } }, Color = { { 0, P.amber }, { 1, P.crimson } },
			LE = 1, Brightness = 1.0, ZOffset = -0.2 })
		loopE(mist, { Name = "PondMote", Texture = TX.dot, Shape = "Box", ShapeStyle = "Volume", Locked = false,
			Delay = M.T_IGNITE + 0.3, Tier = 2, Rate = 18, Life = { 1.8, 2.8 }, Speed = { 0.3, 0.9 }, Spread = 180, Drag = 0.5,
			Accel = Vector3.new(0, 1.6, 0), Size = { { 0, 0 }, { 0.15, 0.12, 0.04 }, { 1, 0 } },
			Transparency = { { 0, 0 }, { 0.8, 0.15 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.vermilion } },
			LE = 1, Brightness = 11, ZOffset = 0.3 })
		-- the spirit fox's paw prints (M.start walks the attachment round the pond, one print a step)
		local paw = Kit.attachment(floor, "PawA", CFrame.new(0, 0.06, 0))
		Kit.emitter(paw, manual(flatS({ Name = "Paw", Texture = TX.paw, Locked = false, Life = M.PAW_LIFE,
			Size = { { 0, 1.15 }, { 0.08, 0.9 }, { 1, 0.8 } }, Transparency = { { 0, 0 }, { 0.1, 0.05 }, { 0.55, 0.4 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.12, P.ice }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 3.2, ZOffset = 0.07 })))
		Kit.emitter(paw, manual(flatS({ Name = "PawRipple", Texture = TX.ring, Locked = false, Life = 0.8,
			Size = { { 0, 0.4 }, { 1, 2.6 } }, Transparency = { { 0, 0.15 }, { 1, 1 } },
			Color = { { 0, P.ice }, { 1, P.gold } }, LE = 1, Brightness = 2.2, ZOffset = 0.065 })))
		Kit.emitter(paw, manual({ Name = "PawFlame", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
			Life = { 0.25, 0.42 }, Speed = { 3, 6 }, Accel = Vector3.new(0, 8, 0), Drag = 3, Spread = 18, Rotation = { 90, 90 },
			Size = { { 0, 0 }, { 0.2, 0.55, 0.15 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 1, 1 } },
			Color = { { 0, P.ice }, { 0.4, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 2.4, ZOffset = 0.2 }))
		Kit.emitter(paw, manual({ Name = "PawDust", Texture = TX.dot, Direction = "Top", Life = { 0.5, 0.9 }, Speed = { 1, 3 },
			Spread = 70, Accel = Vector3.new(0, 2, 0), Drag = 1, Size = { { 0, 0.11 }, { 1, 0 } },
			Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 14 }))
	else
		loopE(floor, flatS({ Name = "Seal", Texture = TX.seal, Delay = 0.55, Tier = 1, Rate = 0.5, Life = 3.4,
			Rotation = { 0, 0 }, RotSpeed = { -22, -22 }, Size = { { 0, R * 0.84 }, { 1, R * 0.84 } },
			Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 0.85, 0.25 }, { 1, 1 } }, Color = { { 0, P.pale }, { 1, P.gold } },
			LE = 1, Brightness = 1.5, ZOffset = 0.02 }))
		loopE(floor, flatS({ Name = "Swirl", Texture = TX.swirl, Delay = 0.95, Tier = 1, Rate = 3.2, Life = { 1.0, 1.25 },
			Rotation = { -180, 180 }, RotSpeed = { 118, 146 }, Size = { { 0, R * 0.42 }, { 0.4, R * 0.62 }, { 1, R * 0.7 } },
			Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.7, 0.5 }, { 1, 1 } }, Color = { { 0, P.ivory }, { 0.5, P.gold }, { 1, P.amber } },
			LE = 1, Brightness = 1.0, ZOffset = 0.01 }))
	end
	loopE(floor, flatS({ Name = "ArcRing", Texture = TX.arcRing, Delay = 1.0, Tier = 2, Rate = 1.0, Life = { 1.7, 1.9 },
		Rotation = { -180, 180 }, RotSpeed = { 31, 31 }, Size = { { 0, R * 0.96 }, { 1, R * 1.02 } },
		Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.35 }, { 1, 1 } },
		Color = M.HERO and { { 0, P.pale }, { 0.5, P.gold }, { 1, P.amber } } or { { 0, P.pale }, { 1, P.gold } },
		LE = 1, Brightness = M.HERO and 1.15 or 0.9, ZOffset = 0.025 })) -- nf7g: the hero's one shore, brighter, into blue
	-- beat, inhale and surge sprites on the floor (module fired)
	Kit.emitter(floor, manual(flatS({ Name = "PulseRing", Texture = TX.ring, Life = 0.6, Size = { { 0, 1.5 }, { 1, (R + 3) / 0.65 } },
		Transparency = { { 0, 0.05 }, { 0.6, 0.4 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.gold } },
		LE = 1, Brightness = 3, ZOffset = 0.04 })))
	Kit.emitter(floor, manual(flatS({ Name = "PulseRipple", Texture = TX.ripple, Flipbook = "4x4", FlipMode = "OneShot",
		Life = 0.8, Size = { { 0, 2 }, { 1, R * 1.05 } }, Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 0.7, 0.55 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.gold } }, LE = 1, Brightness = 3.2, ZOffset = 0.035 })))
	Kit.emitter(floor, manual(flatS({ Name = "InhaleRing", Texture = TX.ringSwirl, Life = 0.45, Rotation = { -180, 180 },
		RotSpeed = { -260, -220 }, Size = { { 0, R * 1.3 }, { 1, 0.6 } }, Transparency = { { 0, 1 }, { 0.2, 0.2 }, { 1, 0.6 } },
		Color = { { 0, P.pale }, { 1, P.white } }, LE = 1, Brightness = 2.6, ZOffset = 0.045 })))
	Kit.emitter(floor, manual(flatS({ Name = "SurgeRing", Texture = TX.ringCrisp, Life = 0.55, Rotation = { -180, 180 },
		Size = { { 0, 2 }, { 1, R * 2.4 } }, Transparency = { { 0, 0 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.3, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 2.6, ZOffset = 0.05 })))
	Kit.emitter(floor, manual(flatS({ Name = "SurgeRingInk", Texture = TX.ringSwirl, Life = 0.65, Rotation = { -180, 180 },
		RotSpeed = { 80, 120 }, Size = { { 0, 2.5 }, { 1, R * 2.6 } }, Transparency = { { 0, 0.3 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, P.wine }, { 1, P.plum } }, LE = 0, Brightness = 0.8, ZOffset = 0.045 })))
	-- ignition shock on the floor (intro cue)
	Kit.emitter(floor, flatS({ Name = "IgniteShock", Texture = TX.ringCrisp, Delay = M.T_IGNITE, Count = 1, Life = 0.5,
		Rotation = { -180, 180 }, Size = { { 0, 2 }, { 1, R * 2.2 } }, Transparency = { { 0, 0 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.3, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 3, ZOffset = 0.05 }))
	-- embers rising off the seal
	local emberC = Kit.carrier(fx, "EmberC", CFrame.new(0, 0.2, 0), Vector3.new(R * 1.7, 0.2, R * 1.7))
	emberC:SetAttribute("FloorOff", 0.2)
	loopE(emberC, { Name = "Embers", Texture = TX.dot, Shape = "Disc", ShapeStyle = "Volume", Direction = "Top",
		Locked = false, Delay = M.T_IGNITE, Tier = 1, Rate = 34, Life = { 1.0, 1.8 }, Speed = { 3, 8 }, Accel = Vector3.new(0, 3.5, 0),
		Drag = 0.6, Spread = 14, Size = { { 0, 0.17, 0.05 }, { 0.6, 0.12, 0.04 }, { 1, 0 } },
		Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } },
		LE = 1, Brightness = 16 })
	loopE(emberC, { Name = "Leap", Texture = TX.spindle, Orientation = "VelocityParallel", Shape = "Disc",
		ShapeStyle = "Volume", Direction = "Top", Locked = false, Delay = M.T_IGNITE + 0.1, Tier = 2, Rate = 14,
		Life = { 0.45, 0.7 }, Speed = { 10, 17 }, Accel = Vector3.new(0, -34, 0), Spread = 30,
		Size = { { 0, 0.1 }, { 0.2, 0.34, 0.08 }, { 1, 0.06 } }, Transparency = { { 0, 0 }, { 0.75, 0.1 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 12 })
	Kit.emitter(emberC, manual({ Name = "SurgeEmber", Texture = TX.dot, Shape = "Disc", ShapeStyle = "Volume",
		Direction = "Top", Life = { 1.1, 1.8 }, Speed = { 14, 28 }, Accel = Vector3.new(0, -6, 0), Drag = 1.2, Spread = 26,
		Size = { { 0, 0.2, 0.05 }, { 0.6, 0.14 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 16 }))

	-- the nine foxfire lanterns: a ring on the floor, lit one by one by the reveal comet
	for i = 1, M.TAILS do
		local a = (i - 1) * math.pi * 2 / M.TAILS
		local lp = Vector3.new(M.LANTERN_R * math.sin(a), 0.12, -M.LANTERN_R * math.cos(a))
		local tOn = M.T_COMET + (M.T_COMET_END - M.T_COMET) * (i - 1) / M.TAILS
		local lh = M.HERO and M.LANTERN_H or 0 -- nf5: floating over the pond (M.start bobs them)
		local la = Kit.attachment(floor, "L" .. i, CFrame.new(lp + Vector3.new(0, lh - 0.08, 0)))
		if M.HERO then
			-- the lantern's light on the water under it, and a ring now and then where its light drips
			local lpool = Kit.attachment(floor, "LP" .. i, CFrame.new(lp - Vector3.new(0, 0.06, 0)))
			loopE(lpool, flatS({ Name = "LanternPool", Texture = TX.glow, Delay = tOn, Tier = 1, Rate = 2, Life = { 0.8, 1.0 },
				Size = { { 0, 1.6 }, { 1, 1.8 } }, Transparency = { { 0, 1 }, { 0.3, 0.45 }, { 0.7, 0.5 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.6, ZOffset = 0.05 }))
			loopE(lpool, flatS({ Name = "LanternDrip", Texture = TX.ring, Delay = tOn + 0.3 + 0.1 * i, Tier = 2, Rate = 0.8,
				Life = { 1.1, 1.4 }, Size = { { 0, 0.3 }, { 1, 2.4 } }, Transparency = { { 0, 0.25 }, { 1, 1 } },
				Color = { { 0, P.ice }, { 1, P.gold } }, LE = 1, Brightness = 2, ZOffset = 0.055 }))
		end
		loopE(la, { Name = "LanternFlame", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
			Locked = false, Delay = tOn, Tier = 1, Rate = 24, Life = { 0.28, 0.48 }, Speed = { 4, 8 }, Accel = Vector3.new(0, 12, 0),
			Drag = 3, Spread = 9, Rotation = { 90, 90 }, Size = { { 0, 0 }, { 0.2, 0.85, 0.25 }, { 0.65, 0.55, 0.15 }, { 1, 0 } },
			Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
			Color = { { 0, P.pale }, { 0.25, P.gold }, { 0.7, P.amber }, { 1, P.vermilion } }, LE = 1, Brightness = 2, ZOffset = 0.2 })
		loopE(la, { Name = "LanternCore", Texture = TX.glowCore, Delay = tOn, Tier = 1, Rate = 16, Life = { 0.08, 0.12 },
			Size = { { 0, 0.5 }, { 1, 0.6 } }, Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 3.5, ZOffset = 0.3 })
		local lo = Kit.attachment(floor, "LO" .. i, CFrame.new(lp + Vector3.new(0, 0.85 + lh, 0)))
		loopE(lo, { Name = "LanternOutline", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
			Orientation = "FacingCameraWorldUp", Delay = tOn + 0.04, Tier = 1, Rate = 9, Life = { 0.15, 0.2 },
			Rotation = { -6, 6 }, Size = { { 0, 0.85, 0.1 }, { 1, 1.0, 0.12 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
			Color = { { 0, P.pale }, { 0.6, P.gold }, { 1, P.amber } }, LE = 0.5, Brightness = 2.2, ZOffset = 0.15 })
		loopE(la, { Name = "LanternEmber", Texture = TX.dot, Locked = false, Delay = tOn, Tier = 2, Rate = 6, Life = { 0.7, 1.2 },
			Speed = { 2, 5 }, Spread = 25, Accel = Vector3.new(0, 4, 0), Drag = 0.8, Size = { { 0, 0.14 }, { 1, 0 } },
			Color = { { 0, P.white }, { 1, P.gold } }, LE = 1, Brightness = 15 })
		-- lit-up flash when the comet passes (intro cue), beat flare, surge pillar
		Kit.emitter(la, { Name = "LanternLight", Texture = TX.glint, Delay = tOn, Count = 1, Life = 0.16,
			Rotation = { -20, 20 }, Size = { { 0, 0.3 }, { 0.3, 2.4, 0.3 }, { 1, 0.2 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 0.5 })
		Kit.emitter(la, manual({ Name = "LanternFlare", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
			Life = { 0.2, 0.34 }, Speed = { 12, 20 }, Accel = Vector3.new(0, 10, 0), Drag = 4, Spread = 12, Rotation = { 90, 90 },
			Size = { { 0, 0 }, { 0.2, 1.1, 0.3 }, { 0.7, 0.6 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.1 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 3 }))
		Kit.emitter(la, manual({ Name = "LanternPillar", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Top",
			Life = { 0.25, 0.42 }, Speed = { 30, 48 }, Drag = 3, Spread = 5, Squash = { { 0, 1.5 }, { 1, 2.5 } },
			Size = { { 0, 0.2 }, { 0.2, 1.1 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 6 }))
	end

	------------------------------------------------------------------ AMBIENT (near volume, far fireflies)
	local near = Kit.carrier(fx, "NearBox", CFrame.new(0, 8, 2), Vector3.new(18, 14, 16))
	near:SetAttribute("FloorOff", 8)
	loopE(near, { Name = "Sparkle", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "OneShot", Locked = false,
		Delay = M.T_IGNITE + 0.2, Tier = 1, Rate = 16, Life = { 0.5, 0.9 }, Speed = { 0.2, 0.8 },
		Size = { { 0, 0 }, { 0.5, 0.6, 0.15 }, { 1, 0 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 12, ZOffset = 0.5 })
	local far = Kit.carrier(fx, "FarBox", CFrame.new(0, 12, 0), Vector3.new(46, 24, 46))
	far:SetAttribute("FloorOff", 12)
	loopE(far, { Name = "Fireflies", Texture = TX.dot, Locked = false, Delay = M.T_IGNITE + 0.3, Tier = 2, Rate = 22,
		Life = { 3, 5 }, Speed = { 0.3, 1 }, Spread = 180, Accel = Vector3.new(0, 0.8, 0),
		Size = { { 0, 0 }, { 0.2, 0.13 }, { 0.8, 0.1 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0.2 } },
		Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 14 })

	------------------------------------------------------------------ nf3: THE NIGHT BEHIND THE FAN (the dark partner)
	-- Sol's RNG's top tier keeps its darkness local (study A: the black pool and dark fog stay round the player under a
	-- blue daytime sky). A slab of slow indigo smoke, normal blend (LE 0), that the module keeps on the far side of the
	-- fan from the camera (M.start), so the foxfire and the white mask burn against a night even at noon and the smoke
	-- never veils the tails. A faint violet swirl inside it gives the dark some depth.
	-- tuned live in nf3a: Rate 8 / 0.3 / size 9 left a faint smudge; 16 / 0.12 / size 12 holds a night behind the fan
	local neb = Kit.carrier(fx, "NebulaBox", CFrame.new(0, 9.5, 7), Vector3.new(30, 12, 3))
	loopE(neb, { Name = "Nebula", Texture = TX.smoke, Locked = false, Delay = M.T_IGNITE - 0.25, Tier = 1, Rate = 16,
		Life = { 3.2, 4.2 }, Speed = { 0.1, 0.5 }, Spread = 180, Rotation = { -180, 180 },
		RotSpeed = M.HERO and { 8, 14 } or { -10, 10 }, -- nf5: the hero's night turns one way, a slow galaxy
		Size = { { 0, 6 }, { 0.4, 10, 2 }, { 1, 12 } }, Transparency = { { 0, 1 }, { 0.25, 0.12 }, { 0.75, 0.2 }, { 1, 1 } },
		Color = { { 0, "#1b0f4a" }, { 0.5, "#0e0830" }, { 1, "#07051a" } }, LE = 0, Brightness = 1, ZOffset = -2 })
	loopE(neb, { Name = "NebulaGlow", Texture = TX.swirlSmoke, Locked = false, Delay = M.T_IGNITE, Tier = 2, Rate = 5,
		Life = { 3.0, 4.0 }, Speed = { 0.1, 0.4 }, Spread = 180, Rotation = { -180, 180 },
		RotSpeed = M.HERO and { 10, 18 } or { -16, 16 },
		Size = { { 0, 3 }, { 0.5, 6, 1 }, { 1, 7 } }, Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 0.7, 0.68 }, { 1, 1 } },
		Color = { { 0, P.crimson }, { 1, P.wine } }, LE = 1, Brightness = M.HERO and 1.6 or 1.2, ZOffset = -1.8 })
	-- stars in the night: the darkness reads as a sky the fox came from, not a smudge
	loopE(neb, { Name = "NebulaStars", Texture = TX.glint, Locked = false, Delay = M.T_IGNITE + 0.2, Tier = 1, Rate = M.HERO and 26 or 14,
		Life = { 1.2, 2.4 }, Speed = { 0, 0.15 }, Spread = 180, Rotation = { -20, 20 },
		Size = { { 0, 0 }, { 0.3, 0.32, 0.14 }, { 0.6, 0.12 }, { 0.75, 0.3, 0.1 }, { 1, 0 } },
		Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 6, ZOffset = -1.5 })
	if M.HERO then
		local nebC = Kit.attachment(neb, "NebC", CFrame.new(0, 1.5, 0))
		loopE(nebC, { Name = "NebulaVortex", Texture = TX.swirlSmoke, Delay = M.T_IGNITE - 0.2, Tier = 1, Rate = 1.3,
			Life = { 4.5, 5.5 }, Rotation = { -180, 180 }, RotSpeed = { 14, 20 }, Size = { { 0, 8 }, { 0.5, 10 }, { 1, 11 } },
			Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.4 }, { 1, 1 } }, Color = { { 0, "#221459" }, { 1, "#0b0828" } },
			LE = 0, Brightness = 1, ZOffset = -2.2 })
		loopE(nebC, { Name = "NebulaArms", Texture = TX.swirl, Delay = M.T_IGNITE, Tier = 1, Rate = 1.0, Life = { 4, 5 },
			Rotation = { -180, 180 }, RotSpeed = { 12, 16 }, Size = { { 0, 10.5 }, { 0.5, 12 }, { 1, 13 } },
			Transparency = { { 0, 1 }, { 0.3, 0.38 }, { 0.7, 0.48 }, { 1, 1 } },
			Color = { { 0, P.vermilion }, { 0.5, P.azure }, { 1, P.amber } }, LE = 1, Brightness = 1.8, ZOffset = -1.9 })
		loopE(nebC, { Name = "NebulaHeart", Texture = TX.glow, Delay = M.T_IGNITE, Tier = 1, Rate = 1.2, Life = { 2.5, 3.0 },
			Size = { { 0, 6 }, { 1, 7 } }, Transparency = { { 0, 1 }, { 0.3, 0.45 }, { 0.7, 0.5 }, { 1, 1 } },
			Color = { { 0, P.crimson }, { 1, P.amber } }, LE = 1, Brightness = 2, ZOffset = -1.95 })
		-- nebula gas lit from inside along the night's rim, where it shows past the fan: violet, azure and blue clouds,
		-- so the night has a coloured edge instead of a smoke blob's outline
		local rimCols = { { P.vermilion, P.crimson }, { P.azure, P.amber }, { P.hot, P.vermilion } }
		for j = 1, 10 do
			local a = (j - 0.5) / 10 * math.pi * 2
			local ra = Kit.attachment(neb, "NebRim" .. j, CFrame.new(12.5 * math.cos(a), 1.2 + 5.6 * math.sin(a), 0))
			local cc = rimCols[(j % 3) + 1]
			loopE(ra, { Name = "NebulaRim", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Locked = false,
				Delay = M.T_IGNITE + 0.05 * j, Tier = j % 2 == 0 and 2 or 1,
				Rate = 1.6, Life = { 3, 4 }, Speed = { 0.4, 1.0 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { 8, 16 },
				Size = { { 0, 2.5 }, { 0.5, 4.6, 1 }, { 1, 5.8 } }, Transparency = { { 0, 1 }, { 0.3, 0.48 }, { 0.7, 0.58 }, { 1, 1 } },
				Color = { { 0, cc[1] }, { 1, cc[2] } }, LE = 1, Brightness = 2.3, ZOffset = -1.8 })
		end
		loopE(neb, { Name = "NebulaTeal", Texture = TX.swirlSmoke, Locked = false, Delay = M.T_IGNITE + 0.1, Tier = 2, Rate = 2.5,
			Life = { 3, 4 }, Speed = { 0.1, 0.4 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { 10, 18 },
			Size = { { 0, 3 }, { 0.5, 5.5, 1 }, { 1, 6.5 } }, Transparency = { { 0, 1 }, { 0.3, 0.7 }, { 0.7, 0.75 }, { 1, 1 } },
			Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 1, ZOffset = -1.85 })
		loopE(neb, { Name = "NebulaWisp", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Locked = false,
			Delay = M.T_IGNITE, Tier = 1, Rate = 6, Life = { 3, 4 }, Speed = { 1.2, 2.5 }, Spread = 180, Drag = 0.3,
			Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Size = { { 0, 2 }, { 0.5, 4, 1 }, { 1, 5.5 } },
			Transparency = { { 0, 1 }, { 0.25, 0.35 }, { 0.7, 0.5 }, { 1, 1 } }, Color = { { 0, "#1a0f48" }, { 1, "#07051a" } },
			LE = 0, Brightness = 1, ZOffset = -2.05 })
		loopE(neb, { Name = "NebulaBigStar", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "OneShot", Locked = false,
			Delay = M.T_IGNITE + 0.3, Tier = 1, Rate = 2.5, Life = { 1.5, 2.5 }, Speed = { 0, 0.1 }, Spread = 180,
			Size = { { 0, 0 }, { 0.3, 0.7, 0.2 }, { 0.7, 0.3 }, { 1, 0 } }, Color = { { 0, P.white }, { 1, P.ice } },
			LE = 1, Brightness = 9, ZOffset = -1.4 })
		loopE(neb, { Name = "ShootingStar", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Left", Locked = false,
			Delay = M.T_IGNITE + 1, Tier = 2, Rate = 0.45, Life = { 0.4, 0.55 }, Speed = { 34, 48 }, Spread = 20,
			Accel = Vector3.new(0, -10, 0), Squash = { { 0, 3 }, { 1, 4 } }, Size = { { 0, 0.06 }, { 0.2, 0.5 }, { 1, 0.04 } },
			Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.pale } },
			LE = 1, Brightness = 10, ZOffset = -1.3 })
		if M.AURORA_ON then -- nf9: set aside (M.AURORA_ON); M.start skips it when AuroraC is missing
		local au = Kit.carrier(fx, "AuroraC", CFrame.new(0, 9.8, 9), Vector3.new(1, 1, 1))
		for k, C in ipairs(M.AURORA) do
			local L = (C.p1 - C.p0).Magnitude
			local n = math.max(4, math.round(L / M.AURORA_SEG))
			for i = 1, n do
				local s = (i - 0.5) / n
				-- tallest mid-curtain, shorter toward the ends (nf8f: one height made the rows a flat-topped block)
				local h = C.w * (C.wk[1] + (C.wk[2] - C.wk[1]) * s) * (0.5 + 0.5 * math.sin(math.pi * s) ^ 0.7)
				local sz = h / 1.5 -- the sprite's strands cover about three quarters of its height
				local seg = Kit.carrier(fx, "AuroraSeg" .. k .. "_" .. i, CFrame.new(0, -60, 0),
					Vector3.new(L / n * 1.3, h * 0.08, 1.4))
				seg:SetAttribute("S", s)
				seg:SetAttribute("SZ", sz)
				loopE(seg, { Name = "AuroraRay", Texture = M.AURORA_RAY_TEX, Orientation = "FacingCameraWorldUp",
					Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Locked = false, Delay = M.T_AURORA, Tier = 1,
					Rate = 0, Life = { 1.8, 3.0 }, Speed = { 0.2, 0.7 }, Spread = 4, Rotation = { -3, 3 },
					Size = { { 0, sz * 0.88, sz * 0.1 }, { 1, sz * 1.02, sz * 0.1 } },
					Transparency = { { 0, 1 }, { 0.28, 0.45 }, { 0.7, 0.55 }, { 1, 1 } },
					Color = { { 0, C.tint }, { 1, C.tint } }, LE = 1, Brightness = C.br, ZOffset = C.z })
				loopE(seg, { Name = "AuroraNight", Texture = TX.smoke, Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
					Locked = false, Delay = M.T_AURORA, Tier = 1, Rate = 0, Life = { 3.0, 4.0 }, Speed = { 0.1, 0.4 },
					Spread = 20, Rotation = { -180, 180 }, RotSpeed = { -6, 6 },
					Size = { { 0, sz * 0.5 }, { 0.5, sz * 0.72, sz * 0.08 }, { 1, sz * 0.8 } },
					Transparency = { { 0, 1 }, { 0.3, 0.68 }, { 0.7, 0.74 }, { 1, 1 } },
					Color = { { 0, "#1a0f4c" }, { 0.5, "#100936" }, { 1, "#0a0624" } }, LE = 0, Brightness = 1,
					ZOffset = C.z - 0.8 })
			end
		end
		-- stars in the curtains' night (the night smoke's own stars, higher up)
		local sky = Kit.carrier(fx, "AuroraSky", CFrame.new(0, 26, 9), Vector3.new(40, 20, 2))
		loopE(sky, { Name = "AuroraStars", Texture = TX.glint, Shape = "Box", ShapeStyle = "Volume", Locked = false,
			Delay = M.T_AURORA + 0.6, Tier = 2, Rate = 9, Life = { 1.2, 2.4 }, Speed = { 0, 0.1 }, Spread = 180,
			Size = { { 0, 0 }, { 0.3, 0.22, 0.1 }, { 0.7, 0.12 }, { 1, 0 } }, Color = { { 0, P.white }, { 1, P.ice } },
			LE = 1, Brightness = 9, ZOffset = -1.5 })
		end -- M.AURORA_ON
	end

	------------------------------------------------------------------ THE REVEAL COMET (runs round the floor ring)
	local ch, ct = att("CometH"), att("CometT")
	Kit.trail(drive, ch, ct, { Name = "CometTrail", Life = 0.5, Width = { { 0, 1 }, { 1, 0 } }, FaceCamera = true,
		Color = { { 0, P.white }, { 0.3, P.pale }, { 1, P.amber } }, Transparency = { { 0, 0.05 }, { 0.6, 0.4 }, { 1, 1 } },
		LE = 1, Brightness = 4 })
	Kit.emitter(ch, manual({ Name = "CometCore", Texture = TX.glowCore, Locked = true, Rate = 30, Life = { 0.07, 0.1 },
		Size = { { 0, 0.85 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 0.6 }))
	Kit.emitter(ch, manual({ Name = "CometDust", Texture = TX.dot, VelInherit = 0.2, Rate = 60, Life = { 0.4, 0.8 },
		Speed = { 0.4, 1.5 }, Spread = 180, Accel = Vector3.new(0, 3, 0), Drag = 1.2, Size = { { 0, 0.16 }, { 0.5, 0.1 }, { 1, 0 } },
		Color = { { 0, P.white }, { 0.6, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 15 }))
	Kit.emitter(ch, manual({ Name = "CometPop", Texture = TX.glint, Life = 0.2, Rotation = { -30, 30 },
		Size = { { 0, 0.5 }, { 0.3, 4.2, 0.4 }, { 1, 0.3 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 7, ZOffset = 1 }))

	------------------------------------------------------------------ THE TAILS
	local rootA = att("RootA")
	loopE(rootA, { Name = "RootGlow", Texture = TX.glowCore, Delay = M.T_IGNITE, Tier = 1, Rate = 14, Life = { 0.1, 0.15 },
		Size = { { 0, 1.3 }, { 1, 1.5 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 4, ZOffset = 0.3 })
	loopE(rootA, { Name = "RootFlame", Texture = TX.blob, Flipbook = "4x4", FlipMode = "OneShot", Locked = false,
		Delay = M.T_IGNITE, Tier = 1, Rate = 12, Life = { 0.3, 0.5 }, Speed = { 2, 4 }, Spread = 40, Accel = Vector3.new(0, 8, 0),
		Drag = 2, Size = { { 0, 0.6 }, { 0.4, 1.4 }, { 1, 1.7 } }, Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 2.6, ZOffset = 0.2 })
	if M.HERO then
		loopE(rootA, { Name = "RootRays", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
			Delay = M.T_IGNITE + 0.05, Tier = 2, Rate = 14, Life = { 0.25, 0.4 }, Speed = { 22, 34 }, Drag = 4, Spread = 75,
			Squash = { { 0, 1.5 }, { 1, 2.4 } }, Size = { { 0, 0.1 }, { 0.2, 0.55 }, { 1, 0.06 } },
			Transparency = { { 0, 0 }, { 0.7, 0.25 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.pale } },
			LE = 1, Brightness = 8, ZOffset = -0.5 })
		loopE(rootA, { Name = "RootBloom", Texture = TX.glow, Delay = M.T_IGNITE, Tier = 1, Rate = 3, Life = { 0.7, 0.9 },
			Size = { { 0, 5 }, { 1, 5.6 } }, Transparency = { { 0, 1 }, { 0.3, 0.62 }, { 0.7, 0.66 }, { 1, 1 } },
			Color = { { 0, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 1.4, ZOffset = -3 })
	end
	-- ignition (intro cues at the root)
	Kit.emitter(rootA, { Name = "IgniteFlash", Texture = TX.glint, Delay = M.T_IGNITE, Count = 1, Life = 0.12,
		Rotation = { -10, 10 }, Size = { { 0, 1 }, { 0.35, 16, 0.5 }, { 1, 2 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 2 })
	Kit.emitter(rootA, { Name = "IgniteStar", Texture = TX.starburst, Delay = M.T_IGNITE + 0.01, Count = 1, Life = 0.28,
		Rotation = { -180, 180 }, Size = { { 0, 2 }, { 1, 22 } }, Transparency = { { 0, 0.1 }, { 0.5, 0.4 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 3, ZOffset = 1.5 })
	Kit.emitter(rootA, { Name = "IgniteNeedle", Texture = TX.spindle, Orientation = "VelocityParallel", Delay = M.T_IGNITE + 0.01,
		Count = 44, Life = { 0.22, 0.36 }, Speed = { 36, 58 }, Drag = 4, Spread = 180, Squash = { { 0, 1.5 }, { 1, 2.4 } },
		Size = { { 0, 0.15 }, { 0.2, 0.65 }, { 1, 0.08 } }, Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 9 })
	Kit.emitter(rootA, { Name = "IgniteEmber", Texture = TX.dot, Delay = M.T_IGNITE + 0.02, Count = 30, Life = { 0.8, 1.4 },
		Speed = { 8, 20 }, Drag = 2, Spread = 180, Accel = Vector3.new(0, 3, 0), Size = { { 0, 0.2 }, { 0.6, 0.13 }, { 1, 0 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 16 })

	for i = 1, M.TAILS do
		local tp = tailParams(i)
		local k0 = 0.012 * math.abs(i - 5)
		local tA, tM, tE = att("T" .. i .. "_A"), att("T" .. i .. "_M"), att("T" .. i .. "_E")
		-- the flame body (ragged band), braided fur strands flowing to the tip, the white-hot core, the dark wine partner
		-- behind: two beams each (root half, tip half) so the width can swell in the middle. Strip textures light only the
		-- middle of their width, so tailFrame sets each width at STRIP_K times the width that should show (nf1a: rods).
		-- The tail runs gold at the root to white at the tip: one hue plus white (study C: one strict colour rule).
		-- LE below 1 on the body and fur: on a daylight sky, additive gold clips to cream (nf1c); half-painted it stays gold.
		-- The white-hot stays in the cores (LE 1).
		local body = { Texture = TX.ragged, TextureLength = 4.2, TextureSpeed = 2.2, LE = 0.45, Brightness = 1.4, FaceCamera = true,
			Segments = 16, ZOffset = 0 }
		local function spec(base, extra)
			local s = table.clone(base)
			for k, v in pairs(extra) do s[k] = v end
			return s
		end
		mbeam(drive, tA, tM, spec(body, { Name = "T" .. i .. "_BodyA", Color = { { 0, P.amber }, { 1, P.gold } },
			Transparency = { { 0, 0.85 }, { 0.35, 0.4 }, { 1, 0.3 } } }))
		mbeam(drive, tM, tE, spec(body, { Name = "T" .. i .. "_BodyB", Color = { { 0, P.gold }, { 0.7, P.pale }, { 1, P.ivory } },
			Transparency = { { 0, 0.3 }, { 0.75, 0.38 }, { 1, 0.9 } } }))
		local fur = { Texture = TX.strands, TextureLength = 3.2, TextureSpeed = 2.8, LE = 0.6, Brightness = 1.0, FaceCamera = true,
			Segments = 16, ZOffset = 0.08 }
		mbeam(drive, tA, tM, spec(fur, { Name = "T" .. i .. "_FurA", Color = { { 0, P.amber }, { 1, P.gold } },
			Transparency = { { 0, 0.92 }, { 0.4, 0.55 }, { 1, 0.42 } } }))
		mbeam(drive, tM, tE, spec(fur, { Name = "T" .. i .. "_FurB", Color = { { 0, P.gold }, { 1, P.pale } },
			Transparency = { { 0, 0.42 }, { 0.7, 0.5 }, { 1, 1 } } }))
		local core = { Texture = TX.energyV, TextureLength = 3, TextureSpeed = 3.4, LE = 1, Brightness = 2.6, FaceCamera = true,
			Segments = 14, ZOffset = 0.15 }
		mbeam(drive, tA, tM, spec(core, { Name = "T" .. i .. "_CoreA", Color = { { 0, P.white }, { 1, P.ivory } },
			Transparency = { { 0, 0.5 }, { 1, 0.1 } } }))
		mbeam(drive, tM, tE, spec(core, { Name = "T" .. i .. "_CoreB", Color = { { 0, P.ivory }, { 1, P.pale } },
			Transparency = { { 0, 0.1 }, { 0.8, 0.45 }, { 1, 1 } } }))
		local ink = { Texture = TX.soft, TextureLength = 5, TextureSpeed = 1.3, LE = 0, Brightness = 1, FaceCamera = true,
			Segments = 12, ZOffset = -0.7 }
		mbeam(drive, tA, tM, spec(ink, { Name = "T" .. i .. "_InkA", Color = { { 0, P.wine }, { 1, P.plum } },
			Transparency = { { 0, 0.94 }, { 0.4, 0.66 }, { 1, 0.6 } } }))
		mbeam(drive, tM, tE, spec(ink, { Name = "T" .. i .. "_InkB", Color = { { 0, P.plum }, { 1, P.wine } },
			Transparency = { { 0, 0.6 }, { 0.7, 0.7 }, { 1, 1 } } }))
		-- the flame volume shed along the tail: tongues, a saturated mass, embers (not locked: they trail as it sways)
		local mul = { 0.6, 0.85, 1.0, 0.95, 0.75 }
		for k, u in ipairs(M.TIP_U) do
			local pa = att("T" .. i .. "_P" .. k)
			pa:SetAttribute("U", u)
			local m = mul[k] * (tp.len / M.TAIL_L)
			local outer = u > 0.6
			if not M.HERO then
				loopE(pa, { Name = "TailFlame", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
					Delay = M.T_IGNITE + k0 + 0.02 * k, Tier = 1, Rate = 16, Life = { 0.22, 0.4 }, Speed = { 6, 11 },
					Accel = Vector3.new(0, 12, 0), Drag = 4, Spread = 28, Rotation = { 90, 90 },
					Size = { { 0, 0 }, { 0.2, 1.9 * m, 0.4 * m }, { 0.65, 1.25 * m, 0.25 * m }, { 1, 0 } },
					Transparency = { { 0, 1 }, { 0.1, 0.25 }, { 0.6, 0.5 }, { 1, 1 } },
					Color = outer and { { 0, P.pale }, { 0.35, P.gold }, { 0.8, P.amber }, { 1, P.amber } }
						or { { 0, P.ivory }, { 0.35, P.pale }, { 0.8, P.gold }, { 1, P.amber } },
					LE = 1, Brightness = outer and 1.4 or 1.6, ZOffset = 0.2 })
			end
			if M.HERO then
				local fm = M.FUR_R[k] * 0.95
				loopE(pa, { Name = "TailFur", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top", Locked = false,
					Delay = M.T_IGNITE + k0 + 0.03 * k, Tier = 1, Rate = 14, Life = { 0.4, 0.7 }, Speed = { 0.4, 1.2 },
					Accel = Vector3.new(0, 1.5, 0), Drag = 3, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -30, 30 },
					Size = { { 0, 0.9 * fm }, { 0.4, 1.6 * fm, 0.3 * fm }, { 1, 2.0 * fm } },
					Transparency = { { 0, 1 }, { 0.25, 0.5 }, { 0.7, 0.68 }, { 1, 1 } },
					Color = { { 0, P.pale }, { 0.5, P.gold }, { 1, P.amber } },
					LE = 0.85, Brightness = 1.6, ZOffset = 0.3 })
				if k >= 2 then
					loopE(pa, { Name = "TailTendril", Texture = TX.swirlSmoke, Direction = "Top", Locked = false,
						Delay = M.T_IGNITE + 0.2 + 0.03 * k, Tier = 1, Rate = 7, Life = { 0.8, 1.2 }, Speed = { 1.5, 3 },
						Accel = Vector3.new(0, 2.5, 0), Drag = 1.5, Spread = 50, Rotation = { -180, 180 }, RotSpeed = { -70, 70 },
						Size = { { 0, 0.7 * fm }, { 0.4, 1.9 * fm }, { 1, 2.6 * fm } },
						Transparency = { { 0, 1 }, { 0.12, 0.45 }, { 1, 0.75 } },
						Color = { { 0, P.pale }, { 0.4, P.gold }, { 0.75, P.amber }, { 1, P.vermilion } },
						LE = 1, Brightness = 1.5, ZOffset = 0.25 })
				end
				local fb = 1.4 * (0.55 + 0.6 * M.FUR_R[k]) -- nf4c x1.4 (nf4b: flames too thin and short for 18-stud tails)
				loopE(pa, { Name = "TailBlaze", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
					Delay = M.T_IGNITE + k0 + 0.02 * k, Tier = 1, Rate = 28, Life = { 0.22, 0.38 }, Speed = { 6, 12 },
					Accel = Vector3.new(0, 6, 0), Drag = 3, Spread = 28, Rotation = { 90, 90 },
					Size = { { 0, 0 }, { 0.2, 0.95 * fb, 0.25 * fb }, { 0.65, 0.6 * fb, 0.15 * fb }, { 1, 0 } },
					Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
					Color = outer and { { 0, P.pale }, { 0.3, P.gold }, { 0.75, P.amber }, { 1, P.vermilion } }
						or { { 0, P.gold }, { 0.35, P.amber }, { 0.75, P.vermilion }, { 1, P.crimson } },
					LE = 1, Brightness = 2.2, ZOffset = 0.35 })
				-- light running up the tail: thin streaks along the curve
				loopE(pa, { Name = "TailStream", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
					Delay = M.T_IGNITE + 0.1 + 0.02 * k, Tier = 2, Rate = 9, Life = { 0.2, 0.34 }, Speed = { 12, 20 }, Drag = 2,
					Spread = 14, Squash = { { 0, 1.4 }, { 1, 2.2 } }, Size = { { 0, 0.08 }, { 0.2, 0.42 }, { 1, 0.05 } },
					Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.pale } },
					LE = 1, Brightness = 10, ZOffset = 0.4 })
				-- glitter: twinkling four-point stars round the fur
				loopE(pa, { Name = "TailGlitter", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "Random", Locked = false,
					Delay = M.T_IGNITE + 0.15, Tier = 2, Rate = 7, Life = { 0.4, 0.8 }, Speed = { 0.5, 2 }, Spread = 180, Drag = 1,
					Rotation = { -20, 20 }, Size = { { 0, 0 }, { 0.2, 0.5, 0.2 }, { 1, 0 } },
					Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 9, ZOffset = 0.5 })
				-- a soft halo behind the silhouette (on the centre line, pushed back so the fur covers its middle)
				local ca = att("T" .. i .. "_C" .. k)
				loopE(ca, { Name = "TailNight", Texture = TX.smoke, Locked = false, Delay = M.T_IGNITE - 0.1 + k0, Tier = 1,
					Rate = 4, Life = { 0.9, 1.3 }, Speed = { 0, 0.3 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { -12, 12 },
					Size = { { 0, 1.9 * M.FUR_R[k] + 0.9 }, { 1, 2.3 * M.FUR_R[k] + 1.1 } },
					Transparency = { { 0, 1 }, { 0.25, 0.22 }, { 0.75, 0.32 }, { 1, 1 } },
					Color = { { 0, "#1b0f4a" }, { 0.5, "#0e0830" }, { 1, "#07051a" } }, LE = 0, Brightness = 1, ZOffset = -2.2 })
				loopE(ca, { Name = "TailHalo", Texture = TX.glowSoft, Delay = M.T_IGNITE + k0, Tier = 1, Rate = 5, Life = { 0.45, 0.6 },
					Size = { { 0, 1.6 * M.FUR_R[k] + 0.6 }, { 1, 1.8 * M.FUR_R[k] + 0.6 } },
					Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 0.7, 0.55 }, { 1, 1 } },
					Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 2.4, ZOffset = -1.6 })
				loopE(ca, { Name = "TailOutline", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
					Orientation = "FacingCameraWorldUp", Delay = M.T_IGNITE + 0.1 + k0, Tier = 1, Rate = 10, Life = { 0.15, 0.21 },
					Rotation = { -8, 8 }, Size = { { 0, 1.45 * M.FUR_R[k] + 0.5, 0.15 }, { 1, 1.6 * M.FUR_R[k] + 0.5, 0.2 } },
					Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
					Color = { { 0, P.pale }, { 0.5, P.gold }, { 1, P.amber } }, LE = 0.5, Brightness = 2.6, ZOffset = -1.4 })
			else
				-- the fur: soft wispy puffs shed off the tail (nf1a used opaque-edged blobs at LE -0.7: orange popcorn)
				loopE(pa, { Name = "TailFur", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top", Locked = false,
					Delay = M.T_IGNITE + k0 + 0.03 * k, Tier = 1, Rate = 3, Life = { 0.45, 0.75 }, Speed = { 1.5, 4 },
					Accel = Vector3.new(0, 6, 0), Drag = 3, Spread = 60, Rotation = { -180, 180 }, RotSpeed = { -40, 40 },
					Size = { { 0, 0.9 * m }, { 0.4, 2.0 * m, 0.3 * m }, { 1, 2.5 * m } },
					Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.7, 0.65 }, { 1, 1 } },
					Color = { { 0, P.pale }, { 0.4, P.gold }, { 1, P.amber } },
					LE = 0.4, Brightness = 1.0, ZOffset = -0.4 })
			end
			loopE(pa, { Name = "TailEmber", Texture = TX.dot, Direction = "Top", Locked = false, Delay = M.T_IGNITE + 0.1,
				Tier = 1, Rate = M.HERO and 6 or 3, Life = { 0.5, 1.0 }, Speed = { 2, 5 }, Spread = 60, Accel = Vector3.new(0, 6, 0), Drag = 1,
				Size = { { 0, 0.16, 0.05 }, { 0.6, 0.11 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 15 })
			if k == 3 then
				loopE(pa, { Name = "TailSmoke", Texture = TX.smoke, Direction = "Top", Locked = false, Delay = M.T_IGNITE + 0.15,
					Tier = 1, Rate = 1.4, Life = { 0.8, 1.1 }, Speed = { 0.5, 1.5 }, Spread = 180, Rotation = { -180, 180 },
					RotSpeed = { -25, 25 }, Size = { { 0, 1.6 * m }, { 0.5, 3.0 * m }, { 1, 3.6 * m } },
					Transparency = { { 0, 1 }, { 0.25, 0.62 }, { 0.7, 0.7 }, { 1, 1 } }, Color = { { 0, P.wine }, { 1, P.plum } },
					LE = -0.8, Brightness = 2.2, ZOffset = -2.2 })
			end
		end
		-- the foxfire orb on the curled tip (nf1); nf2g: not with the fur meshes, where an orb and a flame on every
		-- upturned tip made the nine tails a candelabra (nf2f)
		if not M.HERO then
			loopE(tE, { Name = "TipCore", Texture = TX.glowCore, Delay = M.T_IGNITE + 0.2, Tier = 1, Rate = 22, Life = { 0.07, 0.11 },
				Size = { { 0, 0.75 }, { 1, 0.9 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 7, ZOffset = 0.6 })
			loopE(tE, { Name = "TipOutline", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
				Orientation = "FacingCameraWorldUp", Delay = M.T_IGNITE + 0.2, Tier = 1, Rate = 11, Life = { 0.14, 0.2 },
				Rotation = { -8, 8 }, Size = { { 0, 1.2, 0.15 }, { 1, 1.45, 0.2 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.6, P.pale }, { 1, P.gold } }, LE = 0.5, Brightness = 2.6, ZOffset = 0.3 })
			loopE(tE, { Name = "TipWisp", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top", Locked = false,
				Delay = M.T_IGNITE + 0.25, Tier = 2, Rate = 9, Life = { 0.45, 0.8 }, Speed = { 2, 5 }, Accel = Vector3.new(0, 10, 0),
				Drag = 3, Spread = 25, Size = { { 0, 0.5 }, { 0.4, 1.3 }, { 1, 1.7 } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.4, P.pale }, { 0.8, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 2, ZOffset = 0.1 })
		else
			loopE(tE, { Name = "TipFire", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
				Delay = M.T_IGNITE + 0.2 + k0, Tier = 1, Rate = 34, Life = { 0.28, 0.45 }, Speed = { 8, 14 }, Accel = Vector3.new(0, 8, 0),
				Drag = 3, Spread = 14, Rotation = { 90, 90 }, -- nf4d: spread 20 -> 14, white -> ice, Br 2.4 -> 2 (nf4c: white urchins up close)
				Size = { { 0, 0 }, { 0.2, 2.2, 0.45 }, { 0.65, 1.4, 0.25 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.12 }, { 0.6, 0.4 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 0.35, P.gold }, { 0.7, P.amber }, { 1, P.vermilion } }, LE = 1, Brightness = 2, ZOffset = 0.45 })
			loopE(tE, { Name = "TipGlow", Texture = TX.glow, Delay = M.T_IGNITE + 0.2, Tier = 1, Rate = 4, Life = { 0.4, 0.6 },
				Size = { { 0, 2.0 }, { 1, 2.3 } }, Transparency = { { 0, 1 }, { 0.3, 0.55 }, { 0.7, 0.6 }, { 1, 1 } },
				Color = { { 0, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 1.8, ZOffset = -0.5 }) -- nf7c pale -> gold
			loopE(tE, { Name = "TipSpark", Texture = TX.dot, Direction = "Top", Locked = false, Delay = M.T_IGNITE + 0.25,
				Tier = 2, Rate = 12, Life = { 0.5, 1.0 }, Speed = { 4, 10 }, Spread = 40, Accel = Vector3.new(0, 4, 0), Drag = 1.5,
				Size = { { 0, 0.15, 0.05 }, { 0.6, 0.1 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 15 })
			local rh = att("T" .. i .. "_RH")
			Kit.emitter(rh, manual({ Name = "RunStreak", Texture = TX.glowCore, Rate = 120, Life = { 0.32, 0.45 }, Speed = { 0, 0.2 },
				Spread = 180, Size = { { 0, 0.8 }, { 0.3, 0.58 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.6, 0.15 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.2, P.ice }, { 0.55, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 6, ZOffset = 0.5 }))
			Kit.emitter(rh, manual({ Name = "RunHalo", Texture = TX.glow, Rate = 45, Life = { 0.25, 0.35 }, Speed = { 0, 0.1 },
				Size = { { 0, 1.5 }, { 1, 0.6 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.6, ZOffset = 0.45 }))
			Kit.emitter(rh, manual({ Name = "RunCore", Texture = TX.glowCore, Locked = true, Rate = 30, Life = { 0.07, 0.1 },
				Size = { { 0, 1.05 }, { 1, 1.15 } }, Color = { { 0, P.white }, { 1, P.ice } }, LE = 1, Brightness = 10, ZOffset = 0.6 }))
			Kit.emitter(rh, manual({ Name = "RunSpark", Texture = TX.dot, VelInherit = 0.15, Rate = 24, Life = { 0.3, 0.6 },
				Speed = { 0.5, 2 }, Spread = 180, Drag = 1.5, Size = { { 0, 0.12 }, { 1, 0 } },
				Color = { { 0, P.white }, { 0.5, P.ice }, { 1, P.pale } }, LE = 1, Brightness = 14 }))
		end
		Kit.emitter(tE, manual({ Name = "TipBurst", Texture = TX.glint, Life = { 0.12, 0.18 }, Rotation = { -30, 30 },
			Size = { { 0, 0.4 }, { 0.3, 2.4, 0.4 }, { 1, 0.3 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 6, ZOffset = 1 }))
		Kit.emitter(tE, manual({ Name = "TipNeedle", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Top",
			Life = { 0.2, 0.32 }, Speed = { 18, 30 }, Drag = 4, Spread = 40, Size = { { 0, 0.1 }, { 0.2, 0.42 }, { 1, 0.05 } },
			Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } },
			LE = 1, Brightness = 9 }))
		if M.HERO then
			Kit.emitter(tE, manual({ Name = "TipFlare", Texture = TX.glow, Life = { 0.3, 0.4 },
				Size = { { 0, 1.2 }, { 0.3, 3.6 }, { 1, 3.0 } }, Transparency = { { 0, 0.35 }, { 0.5, 0.55 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.6, ZOffset = 0.8 }))
		else
			Kit.emitter(tE, manual({ Name = "TipFlare", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
				Orientation = "FacingCameraWorldUp", Life = { 0.26, 0.34 }, Size = { { 0, 1.4 }, { 0.35, 3.4 }, { 1, 2.6 } },
				Transparency = { { 0, 0.1 }, { 0.5, 0.3 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } },
				LE = 1, Brightness = 3, ZOffset = 0.8 }))
		end
	end

	------------------------------------------------------------------ THE STAR JEWEL (centre)
	local jc = att("JewelC")
	local jt = att("JewelTip")
	local TJ = M.T_JEWEL + 0.3
	local JS = M.MASK_ON and 1 or (M.PEARL_ON and M.PEARL_JS or M.JEWEL_S) -- nf4: without the mask the jewel is the focal point, bigger
	if not M.PEARL_ON then -- nf9g: the pearl forms from the tails' light pouring in, not from a shrinking ring
		Kit.emitter(jc, { Name = "JewelForm", Texture = TX.ringSwirl, Delay = M.T_JEWEL, Count = 1, Life = 0.32,
			Rotation = { -180, 180 }, RotSpeed = { 320, 360 }, Size = { { 0, 7 }, { 1, 0.4 } }, Transparency = { { 0, 1 }, { 0.3, 0.1 }, { 1, 0.3 } },
			Color = { { 0, P.pale }, { 1, P.white } }, LE = 1, Brightness = 3, ZOffset = 1 })
	end
	Kit.emitter(jc, { Name = "JewelPop", Texture = TX.glint, Delay = TJ, Count = 1, Life = 0.14, Rotation = { -20, 20 },
		Size = { { 0, 0.5 }, { 0.3, 9, 0.4 }, { 1, 0.4 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 8, ZOffset = 2 })
	loopE(jc, { Name = "JewelCore", Texture = TX.glowCore, Delay = TJ, Tier = 1, Rate = 26, Life = { 0.08, 0.12 },
		Size = M.PEARL_ON and { { 0, 0.42 }, { 1, 0.48 } } or { { 0, 0.7 * JS }, { 1, 0.8 * JS } },
		Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = M.PEARL_ON and 6 or 9, ZOffset = 1 }) -- nf2j 0.95: a bulb over the head
	if not M.PEARL_ON then
		loopE(jc, { Name = "JewelSoul", Texture = TX.blob, Flipbook = "4x4", FlipMode = "OneShot", Delay = TJ, Tier = 1, Rate = 10,
			Life = { 0.3, 0.45 }, Rotation = { -180, 180 }, Size = { { 0, 0.95 * JS }, { 1, 1.15 * JS } },
			Transparency = { { 0, 1 }, { 0.25, 0.25 }, { 0.75, 0.35 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.ivory }, { 1, P.gold } },
			LE = 1, Brightness = 2.4, ZOffset = 0.6 })
		loopE(jc, { Name = "JewelGlow", Texture = TX.glow, Delay = TJ, Tier = 1, Rate = 3, Life = { 0.6, 0.8 },
			Size = { { 0, 2.4 * JS }, { 1, 2.8 * JS } }, Transparency = { { 0, 1 }, { 0.3, 0.62 }, { 0.7, 0.62 }, { 1, 1 } },
			Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = M.MASK_ON and 1.3 or 2, ZOffset = -0.5 })
	end
	if not M.MASK_ON and not M.PEARL_ON then
		loopE(jc, { Name = "JewelStar", Texture = TX.glint, Delay = TJ + 0.05, Tier = 1, Rate = 2.5, Life = { 0.7, 0.9 },
			Rotation = { -12, 12 }, RotSpeed = { -14, 14 }, Size = { { 0, 3.2 }, { 0.5, 3.8 }, { 1, 3.4 } },
			Transparency = { { 0, 1 }, { 0.3, 0.35 }, { 0.7, 0.4 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.ice } },
			LE = 1, Brightness = 3.5, ZOffset = 0.9 })
	end
	-- the dark mass behind the brightest point: a deliberate stack of plum smoke, here and nowhere else
	loopE(jc, { Name = "JewelBack", Texture = TX.glowSoft, Delay = M.T_JEWEL + 0.15, Tier = 1, Rate = 4, Life = { 0.8, 1.0 },
		Size = M.PEARL_ON and { { 0, M.PEARL_R * 2.1 }, { 1, M.PEARL_R * 2.2 } } or { { 0, 3.4 * JS }, { 1, 3.6 * JS } },
		Transparency = M.PEARL_ON and { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.2 }, { 1, 1 } } or { { 0, 1 }, { 0.3, 0.32 }, { 0.7, 0.32 }, { 1, 1 } },
		Color = { { 0, P.plum }, { 1, P.ink } }, LE = 0, Brightness = 1, ZOffset = -4.5 })
	loopE(jc, { Name = "JewelHalo", Texture = TX.smoke, Delay = M.T_JEWEL + 0.15, Tier = 1, Rate = 4, Life = { 1.1, 1.5 },
		Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Size = { { 0, 2.2 }, { 0.5, 3.0 }, { 1, 3.4 } },
		Transparency = { { 0, 1 }, { 0.25, 0.4 }, { 0.75, 0.45 }, { 1, 1 } }, Color = { { 0, P.plum }, { 1, P.ink } },
		LE = -0.8, Brightness = 2.4, ZOffset = -4 })
	if not M.PEARL_ON then -- nf9: the pearl's crown takes the teardrop's flame point
		loopE(jt, { Name = "JewelFlame", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
			Orientation = "FacingCameraWorldUp", Delay = TJ, Tier = 1, Rate = 12, Life = { 0.15, 0.21 }, Rotation = { -5, 5 },
			Size = { { 0, 0.9 * JS, 0.1 }, { 1, 1.05 * JS, 0.12 } }, Transparency = { { 0, 1 }, { 0.3, 0.15 }, { 0.7, 0.25 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 0.6, Brightness = 3, ZOffset = 0.7 })
	end
	if M.PEARL_ON then
		local R = M.PEARL_R
		local TP = M.T_JEWEL + 0.35
		local pcar = Kit.carrier(fx, "PearlC", CFrame.new(M.JEWEL), Vector3.new(1.2 * R, 1.2 * R, 1.2 * R))
		local prim = Kit.carrier(fx, "PearlRimC", CFrame.new(M.JEWEL), Vector3.new(2.12 * R, 2.12 * R, 2.12 * R))
		local W = M.PEARL_FIRE and { core = P.white, gold = P.pale, amber = P.gold, rose = P.amber, ember = P.vermilion } or M.PEARL_W
		-- stars twinkling on its skin
		loopE(prim, { Name = "PearlGlint", Texture = TX.glint, Shape = "Sphere", ShapeStyle = "Surface", Delay = TP + 0.2, Tier = 1,
			Rate = 7, Life = { 0.35, 0.6 }, Speed = { 0, 0 }, Rotation = { -20, 20 },
			Size = { { 0, 0 }, { 0.35, R * 0.16, R * 0.05 }, { 1, 0 } }, Color = { { 0, P.white }, { 1, W.core } },
			LE = 1, Brightness = 7, ZOffset = 0.6 })
		-- the halo the far camera reads: a warm glow round its silhouette (the sprite's middle is hidden inside the jewel)
		loopE(pcar, { Name = "PearlHalo", Texture = TX.glow, Delay = TP, Tier = 1, Rate = 3, Life = { 0.9, 1.1 },
			Size = { { 0, R * 2.0 }, { 1, R * 2.1 } }, Transparency = { { 0, 1 }, { 0.3, 0.55 }, { 0.7, 0.55 }, { 1, 1 } },
			Color = { { 0, W.gold }, { 1, W.amber } }, LE = 1, Brightness = 1.0, ZOffset = -0.6 })
		-- the halo of fire (kaen): flames standing on a teardrop that follows the jewel's outline, leaning out and up;
		-- M.start lays the points out facing the viewer every frame and lights them as the jewel forms. Two layers per
		-- root: licking tongues (the edge) and flame-blob bodies (the mass), so it reads as fire, not a ring of spikes
		for k = 1, M.PEARL_KAEN and #M.PEARL_HALO or 0 do
			local ph = att("PH" .. k)
			local h = M.PEARL_HALO[k].h
			loopE(ph, { Name = "HaloFire", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
				Locked = false, Delay = TP, Tier = 1, Rate = 0, Life = { 0.3, 0.5 }, Speed = { 4 * h, 7 * h }, Drag = 2.5, Spread = 10,
				Rotation = { 90, 90 }, Accel = Vector3.new(0, 7, 0),
				Size = { { 0, 0 }, { 0.2, R * 0.6 * h, R * 0.1 }, { 0.65, R * 0.4 * h }, { 1, 0 } }, -- nf10c 0.5 / 0.34
				Transparency = { { 0, 1 }, { 0.1, 0.1 }, { 0.6, 0.3 }, { 1, 1 } },
				Color = { { 0, W.core }, { 0.3, W.gold }, { 0.6, W.amber }, { 0.85, W.rose }, { 1, W.ember } }, LE = 1,
				Brightness = 2.2, ZOffset = -0.2 })
			loopE(ph, { Name = "HaloBody", Texture = TX.blob, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top",
				Locked = false, Delay = TP, Tier = 1, Rate = 0, Life = { 0.35, 0.55 }, Speed = { 2, 4 }, Drag = 2, Spread = 18,
				Rotation = { -15, 15 }, Accel = Vector3.new(0, 6, 0),
				Size = { { 0, R * 0.18 * h }, { 0.3, R * 0.32 * h, R * 0.06 }, { 1, R * 0.2 * h } },
				Transparency = { { 0, 1 }, { 0.15, 0.2 }, { 0.6, 0.4 }, { 1, 1 } },
				Color = { { 0, W.gold }, { 0.5, W.amber }, { 1, W.rose } }, LE = 1, Brightness = 1.6, ZOffset = -0.3 })
		end
		if M.PEARL_FIRE then
			loopE(jc, { Name = "FireHeart", Texture = TX.glowCore, Delay = TP, Tier = 1, Rate = 30, Life = { 0.06, 0.1 },
				Size = { { 0, R * 0.38 }, { 1, R * 0.44 } }, Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 6, ZOffset = 1.2 })
			loopE(jc, { Name = "FireGlow", Texture = TX.glow, Delay = TP, Tier = 1, Rate = 4, Life = { 0.5, 0.7 },
				Size = { { 0, R * 1.7 }, { 1, R * 1.85 } }, Transparency = { { 0, 1 }, { 0.3, 0.45 }, { 0.7, 0.5 }, { 1, 1 } },
				Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1.6, ZOffset = -1.6 }) -- nf11b: behind the solid body
			local FB = { disc = 6631155345, roll = 16860219678, rag = 16860307403, crescent = 120150903567427 }
			loopE(jc, { Name = "FireDisc", Texture = FB.disc, Delay = TP, Tier = 1, Rate = 5, Life = { 0.5, 0.5 },
				Size = { { 0, R * 0.78 }, { 1, R * 0.78 } }, Transparency = { { 0, 1 }, { 0.08, 0 }, { 0.92, 0 }, { 1, 1 } },
				Color = { { 0, "#3fc8ff" }, { 1, "#3fc8ff" } }, LE = 0, Brightness = 4, ZOffset = -1 })
			loopE(jc, { Name = "FireRoll", Texture = FB.roll, Flipbook = "4x4", FlipMode = "OneShot", Orientation = "VelocityParallel",
				Delay = TP, Tier = 1, Rate = 20, Life = { 0.5, 1 }, Speed = { 0.004, 0.004 }, Spread = 180, RotSpeed = { -100, 100 },
				Accel = Vector3.new(0, 5, 0),
				Size = { { 0, R * 0.4 }, { 0.2, R * 0.8 }, { 0.4, R * 1.15 }, { 0.7, R * 1.5 }, { 1, R * 1.67 } },
				Transparency = { { 0, 0 }, { 0.2, 0.31 }, { 0.4, 0.58 }, { 0.6, 0.8 }, { 0.8, 0.95 }, { 1, 1 } },
				Color = { { 0, "#e8fbff" }, { 0.06, "#8fe6ff" }, { 0.3, "#2fb0ff" }, { 0.6, "#3f5cff" }, { 1, "#6a3cff" } },
				LE = 0, Brightness = 5, ZOffset = -1 })
			loopE(jc, { Name = "FireRag", Texture = FB.rag, Flipbook = "4x4", FlipMode = "OneShot", Orientation = "VelocityParallel",
				Delay = TP, Tier = 1, Rate = 20, Life = { 0.5, 1 }, Speed = { 0.0012, 0.0012 }, Spread = 180, Rotation = { -180, 180 },
				Size = { { 0, R * 1.9, R * 0.45 }, { 1, R * 1.9, R * 0.45 } }, Transparency = { { 0, 0.2 }, { 1, 0.2 } },
				Color = { { 0, "#5a3aff" }, { 1, "#5a3aff" } }, LE = 0.2, Brightness = 5, ZOffset = -1 })
			loopE(jc, { Name = "FireSwirl", Texture = FB.crescent, Orientation = "VelocityPerpendicular", Delay = TP, Tier = 1,
				Rate = 20, Life = { 0.5, 1 }, Speed = { 0.0012, 0.0012 }, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { 360, 360 },
				Size = { { 0, 0 }, { 0.2, R * 0.68 }, { 0.4, R * 1.27 }, { 0.7, R * 1.94 }, { 1, R * 2.2 } },
				Transparency = { { 0, 0 }, { 0.2, 0.52 }, { 0.4, 0.78 }, { 0.6, 0.92 }, { 1, 1 } },
				Color = { { 0, "#c9f6ff" }, { 1, "#7fd8ff" } }, LE = 0.2, Brightness = 5, ZOffset = -1.1 })			-- tongues licking off its skin, curling up into the flame point (the tongue sprite lies on its side: Rotation 90)
			loopE(prim, { Name = "FireLick", Texture = TX.tongue, Orientation = "VelocityParallel", Shape = "Sphere",
				ShapeStyle = "Surface", ShapeInOut = "Outward", Delay = TP, Tier = 1, Locked = false, Rate = 30, Life = { 0.3, 0.5 },
				Speed = { 2, 4 }, Accel = Vector3.new(0, 18, 0), Drag = 2, Rotation = { 90, 90 },
				Size = { { 0, 0 }, { 0.2, R * 0.38, R * 0.08 }, { 0.65, R * 0.26 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
				Color = { { 0, P.white }, { 0.3, P.pale }, { 0.6, P.gold }, { 0.85, P.amber }, { 1, P.vermilion } }, LE = 1,
				Brightness = 2, ZOffset = 0.1 })			-- sparks thrown off it
			loopE(prim, { Name = "FireSpark", Texture = TX.dot, Shape = "Sphere", ShapeStyle = "Surface", ShapeInOut = "Outward",
				Delay = TP + 0.1, Tier = 2, Locked = false, Rate = 18, Life = { 0.5, 1.0 }, Speed = { 3, 8 }, Accel = Vector3.new(0, 8, 0),
				Drag = 1.5, Size = { { 0, 0.18, 0.05 }, { 0.6, 0.12 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
				Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 6, ZOffset = 0.5 })
			-- the beat's and the surge's burst of flame out of the ball
			Kit.emitter(prim, manual({ Name = "FireBurst", Texture = FB.roll, Flipbook = "4x4", FlipMode = "OneShot", Shape = "Sphere",
				ShapeStyle = "Surface", ShapeInOut = "Outward", Life = { 0.4, 0.65 }, Speed = { 8, 14 }, Drag = 3,
				Accel = Vector3.new(0, 10, 0), RotSpeed = { -100, 100 }, Size = { { 0, R * 0.3 }, { 0.3, R * 0.6 }, { 1, R * 0.2 } },
				Transparency = { { 0, 0 }, { 0.4, 0.3 }, { 1, 1 } },
				Color = { { 0, "#e8fbff" }, { 0.15, "#8fe6ff" }, { 0.45, "#2fb0ff" }, { 0.75, "#3f5cff" }, { 1, "#6a3cff" } }, LE = 0, Brightness = 2.5 }))
		end
		-- the crown: foxfire rising off the top to the jewel's flame point (the tongue sprite lies on its side: Rotation
		-- 90 as on the tails' tip fire; nf9b without it drew a white zig-zag spring)
		local crown = att("PearlCrown")
		loopE(crown, { Name = "PearlCrownFire", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
			Locked = false, Delay = TP, Tier = 1, Rate = 22, Life = { 0.32, 0.5 }, Speed = { 6, 10 }, Drag = 3, Spread = 10,
			Rotation = { 90, 90 }, Accel = Vector3.new(0, 8, 0),
			Size = { { 0, 0 }, { 0.2, R * (M.PEARL_FIRE and 0.62 or 0.5), R * 0.1 }, { 0.65, R * (M.PEARL_FIRE and 0.4 or 0.32) }, { 1, 0 } },
			Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
			Color = { { 0, W.core }, { 0.35, W.gold }, { 0.7, W.amber }, { 1, W.rose } }, LE = 1, Brightness = 2.2, ZOffset = 0.5 })
		Kit.emitter(crown, manual({ Name = "PearlErupt", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top",
			Life = { 0.4, 0.65 }, Speed = { 9, 15 }, Drag = 2, Spread = 10, Rotation = { 90, 90 }, Accel = Vector3.new(0, 10, 0),
			Size = { { 0, R * 0.3 }, { 0.15, R * 0.9, R * 0.15 }, { 0.6, R * 0.55 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.06, 0.05 }, { 0.6, 0.3 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.3, W.core }, { 0.6, W.gold }, { 0.85, W.amber }, { 1, W.rose } }, LE = 1, Brightness = 3, ZOffset = 0.6 }))
		Kit.emitter(prim, manual({ Name = "PearlCrack", Texture = TX.spindle, Orientation = "VelocityParallel", Shape = "Sphere",
			ShapeStyle = "Surface", ShapeInOut = "Outward", Life = { 0.3, 0.45 }, Speed = { 5, 9 }, Drag = 2,
			Squash = { { 0, 2.2 }, { 1, 2.8 } }, Size = { { 0, 0.15 }, { 0.15, R * 0.55 }, { 1, 0 } },
			Transparency = { { 0, 0.4 }, { 0.15, 0 }, { 0.7, 0.3 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.4, W.core }, { 1, W.gold } }, LE = 1, Brightness = 5, ZOffset = 0.7 }))
		-- the tails' light flowing in: from every tail tip, streaks and dust aimed at the pearl (M.start aims them each
		-- frame and sets their speed so they arrive as they fade)
		for i = 1, M.TAILS do
			local ps = att("PS" .. i)
			loopE(ps, { Name = "PearlStream", Texture = TX.spindle, Orientation = "VelocityParallel", Direction = "Front",
				Locked = false, Delay = TP, Tier = 1, Rate = 0, Life = { M.PEARL_FLOW, M.PEARL_FLOW }, Speed = { 10, 10 },
				Spread = 5, Size = { { 0, 0.08 }, { 0.2, 0.3, 0.06 }, { 0.85, 0.22 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.85, 0.2 }, { 1, 1 } },
				Color = { { 0, P.ice }, { 0.45, P.white }, { 0.8, W.core }, { 1, W.gold } }, LE = 1, Brightness = 7, ZOffset = 0.4 })
			loopE(ps, { Name = "PearlDust", Texture = TX.glint, Direction = "Front", Locked = false, Delay = TP, Tier = 2,
				Rate = 0, Life = { M.PEARL_FLOW, M.PEARL_FLOW }, Speed = { 10, 10 }, Spread = 9, Rotation = { -30, 30 },
				Size = { { 0, 0 }, { 0.2, 0.18, 0.06 }, { 1, 0 } }, Color = { { 0, P.pale }, { 1, P.white } },
				LE = 1, Brightness = 8, ZOffset = 0.4 })
		end
	end
	-- beat and surge at the jewel
	Kit.emitter(jc, manual({ Name = "JewelPulse", Texture = TX.ringFringe, Life = 0.45, Rotation = { -180, 180 },
		Size = { { 0, 1 }, { 1, 7 } }, Transparency = { { 0, 0.1 }, { 0.6, 0.5 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 3, ZOffset = 0.8 }))
	Kit.emitter(jc, manual({ Name = "JewelSpark", Texture = TX.spindle, Orientation = "VelocityParallel", Life = { 0.18, 0.3 },
		Speed = { 20, 34 }, Drag = 4, Spread = 180, Size = { { 0, 0.1 }, { 0.2, 0.45 }, { 1, 0.05 } },
		Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.5, P.ivory }, { 1, P.pale } }, LE = 1, Brightness = 9 }))
	Kit.emitter(jc, manual({ Name = "SurgeFlash", Texture = TX.glint, Life = 0.16, Rotation = { -15, 15 },
		Size = { { 0, 2 }, { 0.25, 10, 0.4 }, { 1, 1 } }, Transparency = { { 0, 0 }, { 1, 1 } }, -- nf2j 18: a lens-flare line across the screen
		Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 9, ZOffset = 3 }))
	Kit.emitter(jc, manual({ Name = "SurgeStar", Texture = TX.starburst, Life = 0.3, Rotation = { -180, 180 },
		Size = { { 0, 3 }, { 1, 34 } }, Transparency = { { 0, 0.05 }, { 0.5, 0.35 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 3.5, ZOffset = 2 }))
	-- the surge shock: a crisp gold ring with a dark wake just behind it (nf1e used a soft fringed ring 40 wide: it
	-- read as a grey soap bubble in daylight)
	Kit.emitter(jc, manual({ Name = "SurgeDome", Texture = TX.ringCrisp, Life = 0.32, Rotation = { -180, 180 },
		Size = { { 0, 2 }, { 0.5, 11 }, { 1, 14 } }, Transparency = { { 0, 0.15 }, { 0.5, 0.45 }, { 1, 1 } },
		Color = { { 0, P.pale }, { 0.3, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 2.4, ZOffset = 1.5 }))
	Kit.emitter(jc, manual({ Name = "SurgeDomeInk", Texture = TX.ringSwirl, Life = 0.4, Rotation = { -180, 180 },
		RotSpeed = { 60, 90 }, Size = { { 0, 2 }, { 0.6, 10 }, { 1, 13 } }, Transparency = { { 0, 0.35 }, { 0.6, 0.55 }, { 1, 1 } },
		Color = { { 0, P.wine }, { 1, P.plum } }, LE = 0, Brightness = 0.8, ZOffset = 1.2 }))
	Kit.emitter(jc, manual({ Name = "JewelImplode", Texture = TX.ringSwirl, Life = 0.4, Rotation = { -180, 180 },
		RotSpeed = { -360, -300 }, Size = { { 0, 9 }, { 1, 0.3 } }, Transparency = { { 0, 1 }, { 0.2, 0.1 }, { 1, 0.4 } },
		Color = { { 0, P.pale }, { 1, P.white } }, LE = 1, Brightness = 3, ZOffset = 1 }))
	-- the teardrop of light round the jewel (two strokes, rebuilt facing the viewer)
	for _, n in ipairs({ "JS1", "JS2" }) do
		local a0, a1 = att(n .. "_0"), att(n .. "_1")
		mbeam(drive, a0, a1, { Name = n .. "_Glow", Texture = TX.soft, TextureLength = 3, TextureSpeed = 1.4, Width = 1.5,
			Color = { { 0, P.pale }, { 1, P.gold } }, Transparency = { { 0, 0.3 }, { 1, 0.3 } }, LE = 1, Brightness = 1.9,
			FaceCamera = true, Segments = 12, ZOffset = 0.5 })
		mbeam(drive, a0, a1, { Name = n .. "_Core", Texture = TX.energyV, TextureLength = 2, TextureSpeed = 2.6, Width = 0.6,
			Color = { { 0, P.white }, { 1, P.ivory } }, Transparency = { { 0, 0.05 }, { 1, 0.05 } }, LE = 1, Brightness = 3.2,
			FaceCamera = true, Segments = 12, ZOffset = 0.55 })
	end
	-- two precessing rings with an electron each
	for r = 1, 2 do
		local a0, a1 = att("JR" .. r .. "_A"), att("JR" .. r .. "_B")
		for hh = 1, 2 do
			mbeam(drive, a0, a1, { Name = "JR" .. r .. "_H" .. hh, Texture = TX.strands, TextureLength = 2.4, TextureSpeed = 2,
				Width = 0.34, Color = { { 0, P.gold }, { 1, P.pale } }, Transparency = { { 0, 0.15 }, { 1, 0.15 } }, LE = 1,
				Brightness = 2.2, FaceCamera = true, Segments = 20, ZOffset = 0.3 })
		end
		loopE(a0, { Name = "Electron", Texture = TX.glowCore, Delay = TJ + 0.1 * r, Tier = 1, Rate = 24, Life = { 0.06, 0.1 },
			Size = { { 0, 0.38 }, { 1, 0.42 } }, Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 9, ZOffset = 0.7 })
		loopE(a0, { Name = "ElectronDust", Texture = TX.dot, Locked = false, VelInherit = 0.35, Delay = TJ + 0.1 * r, Tier = 2,
			Rate = 22, Life = { 0.4, 0.7 }, Speed = { 0.2, 0.8 }, Spread = 180, Drag = 1.2, Size = { { 0, 0.12 }, { 0.5, 0.08 }, { 1, 0 } },
			Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 14 })
	end
	-- the inhale: needles converging on the jewel from a sphere round it (a part the module moves)
	local inC = Kit.carrier(fx, "InhaleC", CFrame.new(0, 9, 2.6), Vector3.new(22, 22, 22))
	inC:SetAttribute("Follow", "Jewel")
	Kit.emitter(inC, manual({ Name = "InhaleNeedle", Texture = TX.spindle, Orientation = "VelocityParallel", Shape = "Sphere",
		ShapeStyle = "Surface", ShapeInOut = "Inward", Life = { 0.3, 0.4 }, Speed = { 28, 38 }, Squash = { { 0, 1.2 }, { 1, 2 } },
		Size = { { 0, 0.1 }, { 0.3, 0.55 }, { 1, 0.08 } }, Transparency = { { 0, 1 }, { 0.2, 0.1 }, { 1, 0.4 } },
		Color = { { 0, P.pale }, { 1, P.white } }, LE = 1, Brightness = 8 }))
	Kit.emitter(inC, manual({ Name = "InhaleDust", Texture = TX.dot, Shape = "Sphere", ShapeStyle = "Surface",
		ShapeInOut = "Inward", Life = { 0.38, 0.45 }, Speed = { 22, 30 }, Size = { { 0, 0.18 }, { 1, 0.06 } },
		Transparency = { { 0, 1 }, { 0.2, 0 }, { 1, 0.3 } }, Color = { { 0, P.gold }, { 1, P.white } }, LE = 1, Brightness = 14 }))

	------------------------------------------------------------------ THE MASK (the crown that acts)
	for _, s in ipairs(STROKES) do
		local st = STROKE_STYLE[s.kind]
		local a0, a1 = att("MS_" .. s.name .. "_0"), att("MS_" .. s.name .. "_1")
		mbeam(drive, a0, a1, { Name = "MS_" .. s.name .. "_Glow", Texture = TX.soft, TextureLength = 3, TextureSpeed = 1.2,
			Width = st.glowW * M.MASK_S, Color = st.glowC, Transparency = { { 0, st.glowT or 0.25 }, { 1, st.glowT or 0.25 } }, LE = 1,
			Brightness = st.glowBr, FaceCamera = true, Segments = 12, ZOffset = 0.4 })
		if st.solid then
			mbeam(drive, a0, a1, { Name = "MS_" .. s.name .. "_Core", Width = st.coreW * M.MASK_S, Color = st.coreC,
				Transparency = { { 0, 0.05 }, { 1, 0.05 } }, LE = 0, Brightness = 1, FaceCamera = true, Segments = 12, ZOffset = 0.5 })
		else
			mbeam(drive, a0, a1, { Name = "MS_" .. s.name .. "_Core", Texture = TX.energyV, TextureLength = 2.2, TextureSpeed = 2.4,
				Width = st.coreW * M.MASK_S, Color = st.coreC, Transparency = { { 0, 0.05 }, { 1, 0.05 } }, LE = 1, Brightness = st.coreBr,
				FaceCamera = true, Segments = 12, ZOffset = 0.45 })
		end
	end
	-- the slit pupils (dark), the irises (ivory to gold), a catchlight
	for _, side in ipairs({ "L", "R" }) do
		local p0, p1 = att("MPupil" .. side .. "_0"), att("MPupil" .. side .. "_1")
		mbeam(drive, p0, p1, { Name = "MPupil" .. side, Width = 0.2, Color = { { 0, P.ink }, { 1, P.ink } },
			Transparency = { { 0, 0 }, { 1, 0 } }, LE = 0, Brightness = 1, FaceCamera = true, Segments = 2, ZOffset = 0.55 })
		local e = att("MEye" .. side)
		loopE(e, { Name = "Iris", Texture = TX.glowCore, Delay = M.T_EYES + 0.1, Tier = 1, Rate = 26, Life = { 0.07, 0.11 },
			Size = { { 0, 0.62 }, { 1, 0.7 } }, Color = { { 0, P.ivory }, { 1, P.gold } }, LE = 1, Brightness = 6, ZOffset = 0.5 })
		loopE(e, { Name = "IrisGlint", Texture = TX.glint, Delay = M.T_EYES + 0.2, Tier = 1, Rate = 8, Life = { 0.2, 0.3 },
			Rotation = { -10, 10 }, Size = { { 0, 0.4 }, { 0.5, 0.75 }, { 1, 0.4 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 5, ZOffset = 0.6 })
		Kit.emitter(e, manual({ Name = "EyeFlash", Texture = TX.glint, Life = 0.22, Rotation = { -15, 15 },
			Size = { { 0, 0.6 }, { 0.3, 4.2, 0.4 }, { 1, 0.4 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 6, ZOffset = 1 }))
		-- foxfire off the ear tip, and flame filling the ear
		local tip = att("MEarTip" .. side)
		if not M.HERO then
			loopE(tip, { Name = "EarFire", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random", Orientation = "FacingCameraWorldUp",
				Delay = M.T_MASK + 0.4, Tier = 1, Rate = 10, Life = { 0.15, 0.2 }, Rotation = { -8, 8 }, Size = { { 0, 0.9 }, { 1, 1.1 } },
				Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } }, Color = { { 0, P.pale }, { 0.6, P.amber }, { 1, P.vermilion } },
				LE = 0.5, Brightness = 2.6, ZOffset = 0.5 })
		end
		local ewk = M.HERO and 0.65 or 1
		loopE(tip, { Name = "EarWisp", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top", Locked = false,
			Delay = M.T_MASK + 0.45, Tier = 1, Rate = 9 * ewk, Life = { 0.5, 0.8 }, Speed = { 2.5, 5 }, Accel = Vector3.new(0, 9, 0), Drag = 2.5,
			Spread = 18, Size = { { 0, 0.45 * ewk }, { 0.4, 1.1 * ewk }, { 1, 1.5 * ewk } }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 1, 1 } },
			Color = { { 0, P.pale }, { 0.4, P.amber }, { 0.8, P.vermilion }, { 1, P.crimson } }, LE = 1, Brightness = 2, ZOffset = 0.2 })
		local ear = att("MEar" .. side)
		loopE(ear, { Name = "EarFill", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
			Delay = M.T_MASK + 0.35, Tier = 1, Rate = 14, Life = { 0.2, 0.32 }, Speed = { 3, 6 }, Accel = Vector3.new(0, 8, 0), Drag = 3,
			Spread = 14, Rotation = { 90, 90 }, Size = { { 0, 0 }, { 0.25, 0.9, 0.2 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 1, 1 } },
			Color = { { 0, P.hot }, { 0.5, P.vermilion }, { 1, P.crimson } }, LE = 1, Brightness = 2.2, ZOffset = 0.3 })
		-- foxfire licking off the jaw
		local lick = att("MLick" .. side)
		loopE(lick, { Name = "JawLick", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = false,
			Delay = M.T_MASK + 0.3, Tier = 2, Rate = 12, Life = { 0.22, 0.36 }, Speed = { 4, 8 }, Accel = Vector3.new(0, 10, 0), Drag = 3,
			Spread = 22, Rotation = { 90, 90 }, Size = { { 0, 0 }, { 0.25, 0.85, 0.2 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 1, 1 } },
			Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 2.2, ZOffset = 0.3 })
	end
	-- the face behind the strokes: a pale glowing kitsune face (two boxes the module turns to the viewer: brow-and-
	-- cheeks, and the muzzle). nf1a filled it with dark smoke and the face read as a soot smudge; the red marks and the
	-- dark eye rims are what read against it now
	local S = M.MASK_S
	for _, def in ipairs({ { "MaskFaceU", Vector3.new(6.6 * S, 4.0 * S, 0.3), 22 }, { "MaskFaceL", Vector3.new(3.4 * S, 4.2 * S, 0.3), 13 } }) do
		local part = Kit.carrier(fx, def[1], CFrame.new(0, 12, 2.6), def[2])
		part:SetAttribute("Follow", "Mask")
		loopE(part, { Name = "Face", Texture = TX.glowSoft, Shape = "Box", ShapeStyle = "Volume", Delay = M.T_MASK - 0.05, Tier = 1,
			Rate = def[3], Life = { 0.6, 0.9 }, Size = { { 0, 2.0 * S }, { 1, 2.4 * S } },
			Transparency = { { 0, 1 }, { 0.25, 0.7 }, { 0.75, 0.72 }, { 1, 1 } },
			Color = { { 0, P.ivory }, { 1, P.pale } }, LE = 1, Brightness = 0.9, ZOffset = -3 })
	end
	local mc = att("MaskC")
	loopE(mc, { Name = "MaskGlow", Texture = TX.glow, Delay = M.T_MASK, Tier = 1, Rate = 2.4, Life = { 0.9, 1.1 },
		Size = { { 0, 5.4 * S }, { 1, 6 * S } }, Transparency = { { 0, 1 }, { 0.3, 0.7 }, { 0.7, 0.7 }, { 1, 1 } }, -- nf2h: 9.5 S read as a disc
		Color = { { 0, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 1, ZOffset = -5 })
	Kit.emitter(mc, manual({ Name = "MaskShock", Texture = TX.ringCrisp, Life = 0.32, Rotation = { -180, 180 },
		Size = { { 0, 2.5 }, { 0.3, 6 }, { 1, 8 } }, Transparency = { { 0, 0.25 }, { 0.5, 0.5 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 2.2, ZOffset = 1 }))
	Kit.emitter(mc, manual({ Name = "MaskEmber", Texture = TX.dot, Life = { 0.8, 1.4 }, Speed = { 3, 9 }, Drag = 1.5,
		Spread = 180, Accel = Vector3.new(0, 6, 0), Size = { { 0, 0.2 }, { 0.6, 0.13 }, { 1, 0 } },
		Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.vermilion } }, LE = 1, Brightness = 15 }))
	-- the brush: a spark that runs along each stroke as the mask paints itself in
	local brush = att("MBrush")
	Kit.emitter(brush, manual({ Name = "BrushSpark", Texture = TX.glowCore, Locked = true, Rate = 40, Life = { 0.06, 0.09 },
		Size = { { 0, 0.7 }, { 1, 0.5 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 1 }))
	Kit.emitter(brush, manual({ Name = "BrushDust", Texture = TX.dot, VelInherit = 0.15, Rate = 70, Life = { 0.3, 0.6 },
		Speed = { 0.5, 2 }, Spread = 180, Accel = Vector3.new(0, 3, 0), Drag = 1.5, Size = { { 0, 0.14 }, { 1, 0 } },
		Color = { { 0, P.white }, { 1, P.gold } }, LE = 1, Brightness = 15 }))

	------------------------------------------------------------------ THE NINE WISPS (kitsunebi with comet trails)
	for i = 1, M.TAILS do
		local h, tt = att("W" .. i .. "_H"), att("W" .. i .. "_T")
		Kit.trail(drive, h, tt, { Name = "W" .. i .. "_Trail", Life = 0.3, Width = { { 0, 0.8 }, { 1, 0 } }, FaceCamera = true,
			Color = { { 0, P.ivory }, { 0.3, P.pale }, { 0.7, P.gold }, { 1, P.amber } }, Transparency = { { 0, 0.2 }, { 0.5, 0.55 }, { 1, 1 } },
			LE = 1, Brightness = 2 })
		Kit.emitter(h, manual({ Name = "WispCore", Texture = TX.glowCore, Locked = true, Rate = 22, Life = { 0.07, 0.11 },
			Size = { { 0, 0.55 }, { 1, 0.65 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 0.6 }))
		Kit.emitter(h, manual({ Name = "WispFlame", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random", Locked = true,
			Orientation = "FacingCameraWorldUp", Rate = 10, Life = { 0.14, 0.19 }, Rotation = { -8, 8 }, Size = { { 0, 0.7 }, { 1, 0.8 } },
			Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.3 }, { 1, 1 } }, Color = { { 0, P.pale }, { 0.6, P.gold }, { 1, P.amber } },
			LE = 0.5, Brightness = 2.4, ZOffset = 0.4 }))
		Kit.emitter(h, manual({ Name = "WispDust", Texture = TX.dot, VelInherit = 0.25, Rate = 18, Life = { 0.5, 0.9 },
			Speed = { 0.2, 0.8 }, Spread = 180, Drag = 1.2, Accel = Vector3.new(0, 2, 0), Size = { { 0, 0.13 }, { 0.5, 0.09 }, { 1, 0 } },
			Color = { { 0, P.white }, { 0.5, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 14 }))
		Kit.emitter(h, manual({ Name = "WispFlare", Texture = TX.glint, Life = 0.16, Rotation = { -30, 30 },
			Size = { { 0, 0.3 }, { 0.3, 1.9, 0.3 }, { 1, 0.2 } }, Transparency = { { 0, 0 }, { 1, 1 } },
			Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 6, ZOffset = 1 }))
	end

	------------------------------------------------------------------ OUTRO (fired on Stop)
	Kit.emitter(rootA, { Name = "EndFlash", Texture = TX.glint, Outro = true, Delay = 0.46, Count = 1, Life = 0.14,
		Rotation = { -10, 10 }, Size = { { 0, 1 }, { 0.3, 12, 0.4 }, { 1, 0.5 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 8, ZOffset = 2 })
	Kit.emitter(floor, flatS({ Name = "EndShock", Texture = TX.ringCrisp, Outro = true, Delay = 0.48, Count = 1, Life = 0.5,
		Rotation = { -180, 180 }, Size = { { 0, 2 }, { 1, R * 1.9 } }, Transparency = { { 0, 0 }, { 0.5, 0.35 }, { 1, 1 } },
		Color = { { 0, P.white }, { 0.3, P.pale }, { 1, P.amber } }, LE = 1, Brightness = 2.6, ZOffset = 0.05 }))
	Kit.emitter(emberC, { Name = "EndEmber", Texture = TX.dot, Outro = true, Delay = 0.48, Count = 40, Shape = "Disc",
		ShapeStyle = "Volume", Direction = "Top", Life = { 1.0, 1.6 }, Speed = { 8, 18 }, Accel = Vector3.new(0, -4, 0), Drag = 1.2,
		Spread = 30, Size = { { 0, 0.18 }, { 0.6, 0.12 }, { 1, 0 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } },
		LE = 1, Brightness = 15 })

	if M.HERO then
		local CUT = { Rim = true, RimFine = true, ArcRing = true, PondRipple = true, LanternDrip = true, PawRipple = true,
			PulseRipple = true, PulseRing = true }
		for _, e in ipairs(fx:GetDescendants()) do
			if e:IsA("ParticleEmitter") and CUT[e.Name] then e:Destroy() end
		end
	end

	if M.BETA then
		local applied, failed = 0, 0
		for _, e in ipairs(fx:GetDescendants()) do
			if e:IsA("ParticleEmitter") then
				local b = BFX[e.Name]
				if b then
					if e.Name == "Paw" then e.Texture = "rbxassetid://" .. BT.pawE end -- burns away in fragments
					if applyBeta(e, b) then applied += 1 else failed += 1 end
				end
			end
		end
		fx:SetAttribute("BetaApplied", applied)
		fx:SetAttribute("BetaFailed", failed)
	end

	fx.PrimaryPart = fx.PrimaryPart or drive
	return fx
end

local template
local function getTemplate()
	if not template or template:GetAttribute("NinefoldVersion") ~= M.VERSION then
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

local function yawOnly(cf)
	local _, ry = cf:ToOrientation()
	return CFrame.new(cf.Position) * CFrame.fromOrientation(0, ry, 0)
end

----------------------------------------------------------------------------------------------------
-- start
----------------------------------------------------------------------------------------------------
function M.start(target: Instance, opts)
	opts = opts or {}
	local speed = math.max(opts.speed or 1, 0.01)
	local rig = target:IsA("Model") and target or nil
	local hrp = rig and (rig:FindFirstChild("HumanoidRootPart") or rig.PrimaryPart) or target
	assert(hrp and hrp:IsA("BasePart"), "Ninefold.start needs a character or a BasePart")
	if active[target] then active[target]:Stop(true) end
	local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
	local rng = Random.new()

	local floorY = floorUnder(hrp, { rig or hrp })
	local yaw0 = yawOnly(hrp.CFrame)
	local fx = getTemplate():Clone()
	local drive = fx:FindFirstChild("Drive")
	local function D(name) return drive:FindFirstChild(name) end
	-- parts that follow the floor point under the wearer, and parts that follow the jewel or the mask
	local floorParts, followJewel, followMask = {}, {}, {}
	for _, d in ipairs(fx:GetChildren()) do
		if d:IsA("BasePart") then
			if d:GetAttribute("FloorOff") then table.insert(floorParts, { part = d, off = d.CFrame }) end
			if d:GetAttribute("Follow") == "Jewel" then table.insert(followJewel, d) end
			if d:GetAttribute("Follow") == "Mask" then table.insert(followMask, { part = d, name = d.Name }) end
		end
	end
	local floorCF = CFrame.new(hrp.Position.X, floorY, hrp.Position.Z) * (yaw0 - yaw0.Position)
	local lastFloorPos
	local function placeFloor()
		local p = Vector3.new(hrp.Position.X, floorY, hrp.Position.Z)
		if lastFloorPos and (p - lastFloorPos).Magnitude < 0.02 then return end
		lastFloorPos = p
		floorCF = CFrame.new(p) * (yaw0 - yaw0.Position)
		for _, f in ipairs(floorParts) do f.part.CFrame = floorCF * f.off end
	end
	placeFloor()
	local nebPart = fx:FindFirstChild("NebulaBox")
	local auPart = fx:FindFirstChild("AuroraC")
	local auSky = fx:FindFirstChild("AuroraSky")
	local aurora, auYaw = {}, nil
	if auPart then
		for k, C in ipairs(M.AURORA) do
			local segs, i = {}, 1
			while true do
				local p = fx:FindFirstChild("AuroraSeg" .. k .. "_" .. i)
				if not p then break end
				table.insert(segs, { part = p, s = p:GetAttribute("S"), sz = p:GetAttribute("SZ"),
					ray = p:FindFirstChild("AuroraRay"), night = p:FindFirstChild("AuroraNight") })
				i += 1
			end
			aurora[k] = { C = C, segs = segs }
		end
	end
	fx.Parent = Kit.container()

	-- review speed: the module's own bursts and trails slowed with everything else (Kit.loop slows its loop layers)
	if speed < 1 then
		for _, d in ipairs(fx:GetDescendants()) do
			if d:IsA("ParticleEmitter") and (d:GetAttribute("Tier") or 1) >= 9 then
				d.TimeScale = math.clamp(d.TimeScale * speed, 0, 1)
			elseif d:IsA("Trail") then
				d.Lifetime = d.Lifetime / speed
			elseif d:IsA("Beam") and (d:GetAttribute("Tier") or 1) >= 9 then
				d.TextureSpeed = d.TextureSpeed * speed
			end
		end
	end

	-- rim light on the wearer: outline only (a fill hides every particle on the body)
	local HL_C = Kit.hex(P.pale)
	local hl
	if rig then
		hl = Instance.new("Highlight")
		hl.Name = "NinefoldRim"
		hl.DepthMode = Enum.HighlightDepthMode.Occluded
		hl.FillColor = Kit.hex(P.gold)
		hl.OutlineColor = HL_C
		hl.FillTransparency = 1
		hl.OutlineTransparency = 1
		hl.Parent = rig
	end

	------------------------------------------------------------------ THE WEARER'S POWER
	local bodyFx, bodyInst, bodyOn, bodyShells = {}, {}, false, {}
	local SHELL_C, SHELL_HOT = Color3.fromRGB(95, 216, 255), Color3.fromRGB(230, 250, 255) -- nf12: cyan foxfire skin (nf1-nf11 gold)
	local bodyInk, inkK, inkFace = {}, -1, false
	local INK = Color3.fromRGB(16, 20, 46)
	if rig then
		local function add(parent, s)
			local e = Kit.emitter(parent, manual(s))
			e.Enabled = false
			if speed < 1 then e.TimeScale = math.clamp(speed, 0, 1) end
			table.insert(bodyFx, e)
			table.insert(bodyInst, e)
			return e
		end
		local function batt(part, name, cf)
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
				add(p, { Name = "NF_Flame", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top",
					Rate = head and 4 or 13, Life = { 0.35, 0.6 }, Speed = { 2, 4.5 }, Accel = Vector3.new(0, 14, 0), Spread = 25,
					Rotation = { -30, 30 }, Size = { { 0, 0.4 }, { 0.4, head and 0.7 or 1.2 }, { 1, 0.25 } },
					Transparency = { { 0, 1 }, { 0.15, 0.25 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.amber } },
					LE = 1, Brightness = 2.6, ZOffset = 0.3 })
				add(p, { Name = "NF_Spark", Texture = TX.sparkle, Flipbook = "4x4", FlipMode = "OneShot", ShapeStyle = "Surface",
					Locked = true, Rate = head and 3 or 5, Life = { 0.3, 0.5 }, Size = { { 0, 0 }, { 0.5, 0.42, 0.12 }, { 1, 0 } },
					Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 10, ZOffset = 0.4 })
			end
		end
		-- the shell: a ForceField copy of every limb, a tenth bigger, welded on
		local shellF = Instance.new("Folder")
		shellF.Name = "NF_Shells"
		for _, p in ipairs(rig:GetChildren()) do
			if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 1 and p.Archivable
				and (p.Name == "Head" or p.Name:find("Torso") or p.Name:find("Arm") or p.Name:find("Leg") or p.Name:find("Hand")
					or p.Name:find("Foot")) then
				local sh = p:Clone()
				for _, c in ipairs(sh:GetChildren()) do c:Destroy() end
				sh.Name = "NF_Shell"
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
		if M.WEARER_INK ~= false then
			for _, p in ipairs(rig:GetChildren()) do
				if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Name ~= "Katana" and p.Transparency < 1
					and p.Name:sub(1, 3) ~= "NF_" then
					table.insert(bodyInk, { p, p.Color, (p.Name == "Head" and p:IsA("MeshPart")) and p.TextureID or nil })
				end
			end
		end
		local headP = rig:FindFirstChild("Head")
		if headP and headP:IsA("BasePart") then
			local sz = headP.Size
			for _, sx in ipairs({ -1, 1 }) do
				-- gold slit eyes, streaming light back
				local a = batt(headP, "NF_Eye", CFrame.new(sx * sz.X * 0.105, sz.Y * 0.13, -sz.Z * 0.6))
				add(a, { Name = "NF_EyeGlow", Texture = TX.glowCore, Locked = true, Rate = 30, Life = { 0.06, 0.1 },
					Size = { { 0, 0.32 }, { 1, 0.38 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 12, ZOffset = 1.5 })
				add(a, { Name = "NF_EyeTrail", Texture = TX.glowCore, Direction = "Back", Rate = 50, Life = { 0.3, 0.45 },
					Speed = { 1.4, 2.2 }, Spread = 6, Accel = Vector3.new(0, 1.2, 0), Size = { { 0, 0.15 }, { 1, 0.02 } },
					Transparency = { { 0, 0.1 }, { 1, 1 } }, Color = { { 0, P.white }, { 0.3, P.pale }, { 1, P.amber } },
					LE = 1, Brightness = 6, ZOffset = 1.3 })
				-- fox ears with a shape: three tapered beams each, a dark wine rim, the gold ear, the red inner ear (a tapered
				-- beam is a triangle). nf1a-nf1d's flame-only ears smeared into the bright tail roots behind the head.
				local function earAtt(name, x, y, z)
					return batt(headP, name, CFrame.new(sx * sz.X * x, sz.Y * y, z))
				end
				local function earBeam(name, a0, a1, w0, col, le, tr, z)
					local b = Kit.beam(headP, a0, a1, { Name = name, Width0 = w0, Width1 = 0.03, Color = col, Transparency = tr,
						LE = le, Brightness = 1.6, FaceCamera = true, Segments = 2, ZOffset = z })
					b.Enabled = false
					table.insert(bodyFx, b)
					table.insert(bodyInst, b)
					return b
				end
				local kB, kT = earAtt("NF_EarInkB", 0.3, 0.4, 0.05), earAtt("NF_EarInkT", 0.5, 1.22, 0.08)
				local gB, gT = earAtt("NF_EarB", 0.3, 0.44, 0.05), earAtt("NF_EarT", 0.48, 1.14, 0.08)
				local rB, rT = earAtt("NF_EarInB", 0.31, 0.5, 0.05), earAtt("NF_EarInT", 0.45, 0.98, 0.08)
				earBeam("NF_EarInk", kB, kT, sz.X * 0.8, { { 0, P.wine }, { 1, P.plum } }, 0, 0.25, 0.3)
				earBeam("NF_EarGold", gB, gT, sz.X * 0.64, { { 0, P.gold }, { 1, P.ivory } }, 0.6, 0.02, 0.35)
				earBeam("NF_EarRed", rB, rT, sz.X * 0.3, { { 0, P.crimson }, { 1, P.vermilion } }, 0, 0.05, 0.4)
				-- foxfire flickering off the tip
				add(gT, { Name = "NF_FoxEar", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Locked = true,
					Rate = 22, Life = { 0.14, 0.2 }, Speed = { 2.6, 3.4 }, Spread = 8, Rotation = { 90, 90 },
					Size = { { 0, 0.4 }, { 0.35, 0.5 }, { 1, 0.05 } }, Transparency = { { 0, 0.3 }, { 0.2, 0.05 }, { 1, 0.5 } },
					Color = { { 0, P.white }, { 0.4, P.pale }, { 1, P.gold } }, LE = 1, Brightness = 3, ZOffset = 0.6 })
				add(gT, { Name = "NF_FoxEarTip", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
					Orientation = "FacingCameraWorldUp", Locked = true, Rate = 12, Life = { 0.12, 0.18 }, Size = { { 0, 0.45 }, { 1, 0.55 } },
					Transparency = { { 0, 0.6 }, { 0.3, 0.2 }, { 1, 1 } }, Color = { { 0, P.pale }, { 0.6, P.gold }, { 1, P.amber } }, LE = 0.5,
					Brightness = 2.4, ZOffset = 0.5 })
			end
		end
		for _, n in ipairs({ "Left Arm", "Right Arm", "LeftHand", "RightHand" }) do
			local arm = rig:FindFirstChild(n)
			if arm and arm:IsA("BasePart") then
				local y = n:find("Arm") and (-arm.Size.Y * 0.5 - 0.15) or -0.1
				local a = batt(arm, "NF_Hand", CFrame.new(0, y, 0))
				add(a, { Name = "NF_HandRoll", Texture = FIRE_ROLL, Flipbook = "4x4", FlipMode = "OneShot",
					Orientation = "VelocityParallel", Rate = 22, Life = { 0.4, 0.7 }, Speed = { 0.004, 0.004 }, Spread = 180,
					RotSpeed = { -100, 100 }, Accel = Vector3.new(0, 4, 0), Size = { { 0, 0.25 }, { 0.3, 0.5 }, { 1, 0.8 } },
					Transparency = { { 0, 0 }, { 0.3, 0.35 }, { 0.7, 0.85 }, { 1, 1 } }, Color = FIRE_LADDER, LE = 0, Brightness = 5,
					ZOffset = 0.55 })
				add(a, { Name = "NF_HandOrb", Texture = TX.glowCore, Locked = true, Rate = 14, Life = { 0.1, 0.15 },
					Size = { { 0, 0.42 }, { 1, 0.5 } }, Color = { { 0, P.white }, { 1, P.ivory } }, LE = 1, Brightness = 6, ZOffset = 0.7 })
				add(a, { Name = "NF_HandTongue", Texture = TX.tongue, Orientation = "VelocityParallel", Direction = "Top", Rate = 16,
					Life = { 0.25, 0.4 }, Speed = { 3, 5 }, Drag = 2, Spread = 12, Rotation = { 90, 90 }, Accel = Vector3.new(0, 10, 0),
					Size = { { 0, 0 }, { 0.2, 0.55, 0.12 }, { 0.65, 0.35 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.15 }, { 0.6, 0.4 }, { 1, 1 } },
					Color = { { 0, P.white }, { 0.3, P.pale }, { 0.6, P.gold }, { 1, P.amber } }, LE = 1, Brightness = 2.2, ZOffset = 0.6 })
				add(a, { Name = "NF_HandSpark", Texture = TX.spindle, Orientation = "VelocityParallel", Rate = 8,
					Life = { 0.2, 0.32 }, Speed = { 5, 10 }, Spread = 180, Drag = 2, Size = { { 0, 0.08 }, { 0.2, 0.3 }, { 1, 0.05 } },
					Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, P.white }, { 1, P.pale } }, LE = 1, Brightness = 10, ZOffset = 0.6 })
			end
		end
		local hrp0 = rig:FindFirstChild("HumanoidRootPart") or rig.PrimaryPart
		local headB = rig:FindFirstChild("Head")
		if hrp0 and hrp0:IsA("BasePart") then
			local footY, topY = math.huge, -math.huge
			for _, p in ipairs(rig:GetChildren()) do
				if p:IsA("BasePart") and p ~= hrp0 and p.Transparency < 1 and p.Name ~= "Katana" then
					footY = math.min(footY, p.Position.Y - p.Size.Y / 2)
					topY = math.max(topY, p.Position.Y + p.Size.Y / 2)
				end
			end
			if footY == math.huge then footY, topY = hrp0.Position.Y - 3, hrp0.Position.Y + 2.5 end
			local bot, top = footY - hrp0.Position.Y, topY - hrp0.Position.Y
			local function bpart(name, off, size)
				local p = Instance.new("Part")
				p.Name = name
				p.Size = size
				p.Transparency = 1
				p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.Massless, p.CastShadow = false, false, false, false, true, false
				p.CFrame = hrp0.CFrame * off
				local w = Instance.new("WeldConstraint")
				w.Part0, w.Part1 = hrp0, p
				w.Parent = p
				p.Parent = rig
				table.insert(bodyInst, p)
				return p
			end
			local base = bpart("NF_FlameBase", CFrame.new(0, bot + 0.3, 0), Vector3.new(2.7, 0.4, 1.9))
			local lick = bpart("NF_LickBox", CFrame.new(0, 0.2, 0.25), Vector3.new(3.1, 2.6, 1.4))
			local spine = batt(hrp0, "NF_Spine", CFrame.new(0, bot + 2.2, 0.45))
			local olAt = batt(hrp0, "NF_OutlineAt", CFrame.new(0, bot + 3.4, 0.1))
			local crown = batt(hrp0, "NF_Crown", CFrame.new(0, top + 0.2, 0))
			local C = { white = P.white, mint = P.ice, jade = "#3fc8ff", emerald = "#3f5cff", deep = "#6a3cff" }
			local function tongue(s)
				s.Texture = TX.tongue
				s.Orientation = "VelocityParallel"
				s.Shape = s.Shape or "Box"
				s.ShapeStyle = s.ShapeStyle or "Volume"
				s.Direction = "Top"
				s.Life = s.Life or { 0.3, 0.55 }
				s.Speed = s.Speed or { 15, 28 }
				s.Accel = s.Accel or Vector3.new(0, 64, 0)
				s.Drag = s.Drag or 5
				s.Spread = s.Spread or 13
				s.Rotation = { 90, 90 }
				s.LE = 1
				return s
			end
			add(base, tongue({ Name = "NF_BodyTongues", Rate = 52, Speed = { 6.75, 12.75 }, Accel = Vector3.new(0, 34, 0),
				Size = { { 0, 0 }, { 0.18, 2.1, 0.5 }, { 0.65, 1.38, 0.36 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.3 }, { 0.6, 0.5 }, { 1, 1 } },
				Color = { { 0, C.jade }, { 0.5, C.emerald }, { 1, C.deep } }, Brightness = 1.5, ZOffset = 0.7 }))
			add(base, tongue({ Name = "NF_BodyTonguesBack", Rate = 56, Speed = { 14.25, 25.5 }, Spread = 17,
				Size = { { 0, 0 }, { 0.18, 2.83, 0.73 }, { 0.65, 1.81, 0.51 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.2 }, { 0.6, 0.45 }, { 1, 1 } },
				Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, Brightness = 2.1, ZOffset = -0.9 }))
			add(lick, tongue({ Name = "NF_BodyLick", ShapeStyle = "Surface", Rate = 26, Life = { 0.2, 0.36 }, Speed = { 16.5, 30 },
				Accel = Vector3.new(0, 30, 0), Drag = 6, Spread = 26, Size = { { 0, 0 }, { 0.2, 2.47, 0.87 }, { 0.6, 1.45, 0.58 }, { 1, 0 } },
				Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.55, 0.3 }, { 1, 1 } }, Color = { { 0, C.mint }, { 0.35, C.jade }, { 1, C.emerald } },
				Brightness = 2.6, ZOffset = -0.6 }))
			add(base, tongue({ Name = "NF_BodyTonguesHot", Rate = 26, Spread = 9, Speed = { 11.25, 21 },
				Size = { { 0, 0 }, { 0.2, 1.38, 0.36 }, { 0.6, 0.8, 0.29 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
				Color = { { 0, C.white }, { 0.4, C.mint }, { 1, C.jade } }, Brightness = 2.4, ZOffset = -0.35 }))
			add(spine, { Name = "NF_BodyCore", Texture = TX.blob, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top", Rate = 24,
				Life = { 0.35, 0.5 }, Speed = { 6, 9.75 }, Spread = 6, Rotation = { -12, 12 }, Size = { { 0, 0.73 }, { 0.4, 2.76, 0.44 }, { 1, 0.87 } },
				Transparency = { { 0, 1 }, { 0.15, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.white }, { 0.6, C.mint }, { 1, C.jade } },
				LE = 1, Brightness = 3, ZOffset = -0.35 })
			add(olAt, { Name = "NF_BodyOutline", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
				Orientation = "FacingCameraWorldUp", Locked = true, Rate = 12, Life = { 0.15, 0.21 }, Rotation = { -5, 5 },
				Size = { { 0, 3.4, 0.28 }, { 1, 3.96, 0.36 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.28 }, { 1, 1 } },
				Color = { { 0, C.jade }, { 1, C.emerald } }, LE = 0.4, Brightness = 2.6, ZOffset = -0.4 })
			add(olAt, { Name = "NF_BodyFlare", Texture = TX.outline, Flipbook = "2x2", FlipMode = "Random",
				Orientation = "FacingCameraWorldUp", Locked = true, Rate = 4, Life = { 0.08, 0.12 }, Rotation = { -6, 6 },
				Size = { { 0, 3.4, 0.32 }, { 1, 3.96, 0.32 } }, Transparency = { { 0, 0.35 }, { 1, 1 } },
				Color = { { 0, C.white }, { 1, C.mint } }, LE = 1, Brightness = 3.2, ZOffset = -0.45 })
			add(base, { Name = "NF_BodyPuff", Texture = TX.smoke, Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Rate = 34,
				Life = { 0.3, 0.55 }, Speed = { 7, 13 }, Accel = Vector3.new(0, 42, 0), Spread = 12, Rotation = { -25, 25 },
				Size = { { 0, 0.5 }, { 0.35, 2.4, 0.3 }, { 1, 3.4, 0.4 } }, Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.55, 0.35 }, { 1, 1 } },
				Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, LE = -1.2, Brightness = 8, ZOffset = -0.7 })
			add(crown, { Name = "NF_BodyTopWisps", Texture = TX.wisp, Flipbook = "4x4", FlipMode = "OneShot", Direction = "Top",
				Rate = 10, Life = { 0.5, 0.8 }, Speed = { 6, 12 }, Accel = Vector3.new(0, 14, 0), Drag = 5, Spread = 24, Rotation = { -30, 30 },
				Size = { { 0, 0.6 }, { 0.5, 1.7, 0.3 }, { 1, 2.3 } }, Transparency = { { 0, 1 }, { 0.2, 0.25 }, { 0.6, 0.6 }, { 1, 1 } },
				Color = { { 0, C.mint }, { 0.5, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 2.2, ZOffset = -0.2 })
		end
	end
	-- the light, at the jewel
	local light = Instance.new("PointLight")
	light.Name = "NinefoldLight"
	light.Color = Kit.hex("#6fb8ff") -- nf3: foxfire (nf2 #ffc870)
	light.Range = 32
	light.Brightness = 0
	light.Shadows = false
	light.Parent = D("JewelC")
	local lightKick = 0

	-- the world grade (Sol's RNG auras recolour the world round the wearer): client only
	local grade
	if opts.world ~= false and RunService:IsClient() then
		grade = Instance.new("ColorCorrectionEffect")
		grade.Name = "NF_Twilight"
		grade.Parent = Lighting
	end
	local G_DIM = { br = -0.26, con = 0.12, sat = -0.12, tint = Color3.fromRGB(232, 222, 236) } -- nf1f sat -0.35 greyed the gold reveal wisps
	local G_TW = { br = -0.06, con = 0.1, sat = 0.1, tint = Color3.fromRGB(255, 243, 234) }
	local G_0 = { br = 0, con = 0, sat = 0, tint = Color3.new(1, 1, 1) }
	local function gmix(a, b, k)
		return { br = a.br + (b.br - a.br) * k, con = a.con + (b.con - a.con) * k, sat = a.sat + (b.sat - a.sat) * k,
			tint = a.tint:Lerp(b.tint, k) }
	end

	------------------------------------------------------------------ references
	local tails = {}
	for i = 1, M.TAILS do
		local tp = tailParams(i)
		local T = { p = tp, A = D("T" .. i .. "_A"), Mi = D("T" .. i .. "_M"), E = D("T" .. i .. "_E"), pts = {}, rip = -1 }
		for _, n in ipairs({ "BodyA", "BodyB", "FurA", "FurB", "CoreA", "CoreB", "InkA", "InkB" }) do T[n] = D("T" .. i .. "_" .. n) end
		T.cpts, T.blaze = {}, {}
		for k = 1, #M.TIP_U do
			T.pts[k] = D("T" .. i .. "_P" .. k)
			T.cpts[k] = D("T" .. i .. "_C" .. k)
			T.blaze[k] = T.pts[k]:FindFirstChild("TailBlaze")
		end
		T.tipFire = T.E:FindFirstChild("TipFire")
		local rh = D("T" .. i .. "_RH")
		if rh then -- nf5: the spiral runner
			T.run = { h = rh, fx = { rh:FindFirstChild("RunStreak"), rh:FindFirstChild("RunHalo"), rh:FindFirstChild("RunCore"),
				rh:FindFirstChild("RunSpark") },
				on = false }
		end
		T.burst = T.E:FindFirstChild("TipBurst")
		T.needle = T.E:FindFirstChild("TipNeedle")
		T.flare = T.E:FindFirstChild("TipFlare")
		tails[i] = T
	end
	local rootA = D("RootA")
	local jc, jt = D("JewelC"), D("JewelTip")
	local jewelFx = {}
	for _, n in ipairs({ "JewelPulse", "JewelSpark", "SurgeFlash", "SurgeStar", "SurgeDome", "SurgeDomeInk", "JewelImplode" }) do
		jewelFx[n] = jc:FindFirstChild(n)
	end
	local pearl
	if M.PEARL_ON and fx:FindFirstChild("PearlC") then
		local pc = fx:FindFirstChild("PearlC")
		local crown = D("PearlCrown")
		local rimC = fx:FindFirstChild("PearlRimC")
		pearl = { car = pc, rimC = rimC, crown = crown, fire = crown:FindFirstChild("PearlCrownFire"), erupt = crown:FindFirstChild("PearlErupt"),
			crack = rimC and rimC:FindFirstChild("PearlCrack"), fx = {}, streams = {}, shells = {}, rot = 0 }
		local halo = pc:FindFirstChild("PearlHalo")
		if halo then pearl.fx.PearlHalo = { e = halo, rate = halo.Rate, br = halo.Brightness } end
		local glint = rimC and rimC:FindFirstChild("PearlGlint")
		if glint then pearl.fx.PearlGlint = { e = glint, rate = glint.Rate, br = glint.Brightness } end
		for _, pair in ipairs({ { jc, "FireHeart" }, { jc, "FireGlow" }, { jc, "FireDisc" }, { jc, "FireRoll" },
			{ jc, "FireRag" }, { jc, "FireSwirl" }, { rimC, "FireLick" }, { rimC, "FireSpark" } }) do
			local e = pair[1] and pair[1]:FindFirstChild(pair[2])
			if e then pearl.fx[pair[2]] = { e = e, rate = e.Rate, br = e.Brightness } end
		end
		pearl.burst = rimC and rimC:FindFirstChild("FireBurst")
		pearl.halo = {}
		for k = 1, #M.PEARL_HALO do
			local ph = D("PH" .. k)
			if ph then pearl.halo[k] = { a = ph, e = ph:FindFirstChild("HaloFire"), b = ph:FindFirstChild("HaloBody"), p = M.PEARL_HALO[k] } end
		end
		pearl.tip = {}
		local tE5 = D("T" .. math.ceil(M.TAILS / 2) .. "_E")
		for _, n in ipairs({ "TipCore", "TipOutline", "TipWisp", "TipFire", "TipGlow" }) do
			local e = tE5 and tE5:FindFirstChild(n)
			if e then table.insert(pearl.tip, { e = e, rate = e.Rate }) end
		end
		for i = 1, M.TAILS do
			local ps = D("PS" .. i)
			pearl.streams[i] = { a = ps, streak = ps:FindFirstChild("PearlStream"), dust = ps:FindFirstChild("PearlDust") }
		end
		local hs = VS:FindFirstChild("Demos") and VS.Demos:FindFirstChild("NinefoldHero")
		local src = hs and hs:FindFirstChild("Pearl")
		if src and not src:IsA("MeshPart") then src = src:FindFirstChildWhichIsA("MeshPart", true) end
		if src and M.PEARL_MESH then
			local function prep(p)
				p.Anchored = true
				p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = false, false, false, false
				p.Transparency = 1
				p.Parent = fx
			end
			local body = src:Clone()
			body.Name = "PearlJewel"
			local sa = body:FindFirstChildOfClass("SurfaceAppearance")
			if sa then
				pcall(function()
					sa.EmissiveMaskContent = Content.fromUri(M.PEARL_EM)
					sa.EmissiveTint = M.PEARL_EM_TINT
					sa.Color = M.PEARL_TINT
					sa.EmissiveStrength = M.PEARL_EM_BASE
				end)
			end
			prep(body)
			local skin = src:Clone()
			skin:ClearAllChildren()
			skin.Name = "PearlSkin"
			skin.Material = Enum.Material.ForceField
			skin.TextureID = M.TAIL_FF_TEX
			skin.Color = M.PEARL_SKIN_C
			prep(skin)
			pearl.body, pearl.skin, pearl.sa, pearl.size = body, skin, sa, src.Size
		end
	end
	local shell = {}
	for _, n in ipairs({ "JS1", "JS2" }) do
		shell[n] = { a0 = D(n .. "_0"), a1 = D(n .. "_1"), glow = D(n .. "_Glow"), core = D(n .. "_Core") }
	end
	local rings = {}
	for r = 1, 2 do
		rings[r] = { a = D("JR" .. r .. "_A"), b = D("JR" .. r .. "_B"), h1 = D("JR" .. r .. "_H1"), h2 = D("JR" .. r .. "_H2"),
			r = r == 1 and 2.5 or 3.2, tilt = r == 1 and math.rad(64) or math.rad(-52), spin = r == 1 and 2.7 or -1.95,
			prec = r == 1 and 0.41 or -0.33 }
	end
	local inC = fx:FindFirstChild("InhaleC")
	local inFx = { needle = inC:FindFirstChild("InhaleNeedle"), dust = inC:FindFirstChild("InhaleDust") }
	local floorP = fx:FindFirstChild("Floor")
	local floorFx = {}
	for _, n in ipairs({ "PulseRing", "PulseRipple", "InhaleRing", "SurgeRing", "SurgeRingInk" }) do floorFx[n] = floorP:FindFirstChild(n) end
	local surgeEmber = fx:FindFirstChild("EmberC"):FindFirstChild("SurgeEmber")
	local lanterns = {}
	for i = 1, M.TAILS do
		local la = floorP:FindFirstChild("L" .. i)
		local lo = floorP:FindFirstChild("LO" .. i)
		lanterns[i] = { att = la, flare = la:FindFirstChild("LanternFlare"), pillar = la:FindFirstChild("LanternPillar"),
			lo = lo, base = la.Position, baseO = lo and lo.Position }
	end
	local sealE = floorP:FindFirstChild("Seal")
	if sealE and not M.HERO then sealE = nil end
	local pawA = floorP:FindFirstChild("PawA")
	local pawFx = pawA and { p = pawA:FindFirstChild("Paw"), r = pawA:FindFirstChild("PawRipple"),
		f = pawA:FindFirstChild("PawFlame"), d = pawA:FindFirstChild("PawDust") }
	local currents = {} -- nf7: the foxfire currents on the water
	for j = 1, M.TAILS do
		local a = floorP:FindFirstChild("FC" .. j)
		if a then
			currents[j] = { a = a, on = false, burst = a:FindFirstChild("CurrentBurst"),
				fx = { a:FindFirstChild("CurrentTrail"), a:FindFirstChild("CurrentGlow"), a:FindFirstChild("CurrentGlint"),
					a:FindFirstChild("CurrentFlame"), a:FindFirstChild("CurrentEmber") } }
		end
	end
	local shore = {} -- nf7h: the shore's flames, flared where an arm arrives
	for k = 1, M.SHORE_N do
		local a = floorP:FindFirstChild("SH" .. k)
		shore[k] = a and a:FindFirstChild("ShoreFlame")
	end
	local pawDist, pawN = 0, 0
	local function pawPos(nn) -- floor-local position of print nn, and its angle round the pond (counter-clockwise from above)
		local ang = nn * M.PAW_STEP / M.PAW_R
		local r = M.PAW_R + ((nn % 2 == 0) and 1 or -1) * M.PAW_SIDE
		return Vector3.new(r * math.cos(ang), 0.06, -r * math.sin(ang)), ang
	end
	if pawA then pawA.Position = (pawPos(0)) end
	local strokes = {}
	for _, s in ipairs(STROKES) do
		strokes[#strokes + 1] = { def = s, a0 = D("MS_" .. s.name .. "_0"), a1 = D("MS_" .. s.name .. "_1"),
			glow = D("MS_" .. s.name .. "_Glow"), core = D("MS_" .. s.name .. "_Core"), drawn = false }
	end
	local eyes = {}
	for _, side in ipairs({ "L", "R" }) do
		eyes[side] = { e = D("MEye" .. side), p0 = D("MPupil" .. side .. "_0"), p1 = D("MPupil" .. side .. "_1"),
			pupil = D("MPupil" .. side), tip = D("MEarTip" .. side), ear = D("MEar" .. side), lick = D("MLick" .. side) }
		eyes[side].flash = eyes[side].e:FindFirstChild("EyeFlash")
	end
	local maskC = D("MaskC")
	local maskFx = { shock = maskC:FindFirstChild("MaskShock"), ember = maskC:FindFirstChild("MaskEmber") }
	local brush = D("MBrush")
	local brushFx = { brush:FindFirstChild("BrushSpark"), brush:FindFirstChild("BrushDust") }
	local wisps = {}
	for i = 1, M.TAILS do
		local h = D("W" .. i .. "_H")
		wisps[i] = { p = wispParams(i), h = h, t = D("W" .. i .. "_T"), trail = D("W" .. i .. "_Trail"),
			fx = { h:FindFirstChild("WispCore"), h:FindFirstChild("WispFlame"), h:FindFirstChild("WispDust") },
			flare = h:FindFirstChild("WispFlare"), on = false }
	end
	local comet = { h = D("CometH"), t = D("CometT"), trail = D("CometTrail") }
	comet.fx = { comet.h:FindFirstChild("CometCore"), comet.h:FindFirstChild("CometDust") }
	comet.pop = comet.h:FindFirstChild("CometPop")

	local function emit(e, n) if e then e:Emit(n) end end
	local function setOn(list, on) for _, e in ipairs(list) do if e then e.Enabled = on end end end

	if not M.MASK_ON then
		for _, s in ipairs(strokes) do
			if s.glow then s.glow:Destroy() end
			if s.core then s.core:Destroy() end
			s.glow, s.core = nil, nil
		end
		for _, E in pairs(eyes) do
			for _, a in ipairs({ E.e, E.tip, E.ear, E.lick }) do
				for _, c in ipairs(a:GetChildren()) do c:Destroy() end
			end
			if E.pupil then E.pupil:Destroy() end
			E.pupil, E.flash = nil, nil
		end
		for _, f in ipairs(followMask) do f.part:Destroy() end
		table.clear(followMask)
		for _, c in ipairs(maskC:GetChildren()) do c:Destroy() end
		for _, c in ipairs(brush:GetChildren()) do c:Destroy() end
		maskFx, brushFx = {}, {}
	end

	------------------------------------------------------------------ hero meshes (nf2)
	local HEROSRC = M.HERO and VS:FindFirstChild("Demos") and VS.Demos:FindFirstChild("NinefoldHero")
	local heroF, heroTails, heroMask
	if HEROSRC and HEROSRC:FindFirstChild("Tail") and (HEROSRC:FindFirstChild("Mask") or not M.MASK_ON) then
		heroF = Instance.new("Folder")
		heroF.Name = "NinefoldHeroLive"
		local function prep(p)
			p.Anchored = true
			p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = false, false, false, false
		end
		heroTails = {}
		for i = 1, M.TAILS do
			local m = HEROSRC.Tail:Clone()
			m.Name = "HeroTail" .. i
			local root, body, glow = m:FindFirstChild("RootPart", true), m:FindFirstChild("TailBody", true), m:FindFirstChild("TailGlow", true)
			for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then prep(d) end end
			local bones = {}
			for b = 1, M.TAIL_BONES do bones[b] = m:FindFirstChild("B" .. b, true) end
			local sa = body:FindFirstChildOfClass("SurfaceAppearance")
			if sa then
				pcall(function()
					sa.EmissiveMaskContent = Content.fromUri(M.TAIL_EM)
					sa.EmissiveTint = Color3.fromRGB(225, 240, 255) -- nf3: cool (nf2 warm 255, 238, 210)
					sa.EmissiveStrength = M.TAIL_EM_BASE
				end)
			end
			local HT = { model = m, root = root, body = body, glow = glow, bones = bones, sa = sa, em = -1,
				relB = root.CFrame:ToObjectSpace(body.CFrame), relG = root.CFrame:ToObjectSpace(glow.CFrame),
				cum = {}, vis = -1, glowK = -1 }
			body.Transparency = 1
			glow.Material = Enum.Material.ForceField
			glow.TextureID = M.TAIL_FF_TEX
			glow.Color = M.TAIL_GLOW_C
			glow.Transparency = 1
			m.Parent = heroF
			heroTails[i] = HT
		end
		heroF.Parent = fx.Parent
	end
	if heroF and M.MASK_ON then
		local function prep(p)
			p.Anchored = true
			p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = false, false, false, false
		end
		local mm = HEROSRC.Mask:Clone()
		mm.Name = "HeroMask"
		local front, back = mm:FindFirstChild("MaskFront", true), mm:FindFirstChild("MaskBack", true)
		for _, d in ipairs(mm:GetDescendants()) do if d:IsA("BasePart") then prep(d) end end
		local msa = front:FindFirstChildOfClass("SurfaceAppearance")
		if msa then
			pcall(function()
				msa.EmissiveMaskContent = Content.fromUri(M.MASK_EM)
				msa.EmissiveTint = Color3.fromRGB(255, 255, 255) -- nf3: the paint's own colours glow (crimson marks, cyan eyes, gold leaf)
				msa.EmissiveStrength = M.MASK_EM_BASE
			end)
		end
		back.Color = M.MASK_BACK_C
		back.Material = Enum.Material.SmoothPlastic
		back.Reflectance = 0.12
		heroMask = { model = mm, front = front, back = back, posF = front.Position, posB = back.Position, sa = msa, em = -1,
			sizeF = front.Size, sizeB = back.Size, k = -1, vis = -1, rot = nil, popped = false }
		front.Transparency, back.Transparency = 1, 1
		-- warm key light in front of the face: the mask is lit for the viewer whatever the sun does
		local key = Instance.new("PointLight")
		key.Name = "MaskKey"
		key.Color = Color3.fromRGB(200, 226, 255) -- nf3: a cool foxfire key on the porcelain
		key.Range = 11
		key.Brightness = 0
		key.Shadows = false
		heroMask.keyAtt = Instance.new("Attachment")
		heroMask.keyAtt.Name = "MaskKeyAtt"
		heroMask.keyAtt.Parent = drive
		key.Parent = heroMask.keyAtt
		heroMask.key = key
		mm.Parent = heroF
		-- the painted mask replaces the drawn face: no face-fill puffs, no flame inside the painted ears
		for _, f in ipairs(followMask) do
			local e = f.part:FindFirstChild("Face")
			if e then e:Destroy() end
		end
		for _, side in ipairs({ "L", "R" }) do
			local ef = eyes[side].ear and eyes[side].ear:FindFirstChild("EarFill")
			if ef then ef:Destroy() end
		end
	end
	local frameDt = 1 / 60

	-- pose one hero tail along its curve: bones at equal arc length, +Y along the curve, +Z toward the fan normal
	local NS = 16
	local function heroTailPose(HT, p0, c1, c2, p3, nB)
		local cum = HT.cum
		cum[0] = 0
		local prev = p0
		for k = 1, NS do
			local p = bez(p0, c1, c2, p3, k / NS)
			cum[k] = cum[k - 1] + (p - prev).Magnitude
			prev = p
		end
		local sc = cum[NS] / M.TAIL_MESH_L
		local rcf = CFrame.new(p0)
		HT.root.CFrame = rcf
		HT.body.CFrame = rcf * HT.relB
		HT.glow.CFrame = rcf * HT.relG
		local parentW = rcf
		local j = 1
		local step = M.TAIL_MESH_L / M.TAIL_BONES
		for b = 1, M.TAIL_BONES do
			local s = (b - 1) * step * sc
			while j < NS and cum[j] < s do j += 1 end
			local s0, s1 = cum[j - 1], cum[j]
			local f = s1 > s0 and math.clamp((s - s0) / (s1 - s0), 0, 1) or 0
			local u = ((j - 1) + f) / NS
			local pos = bez(p0, c1, c2, p3, u)
			local tg = bezT(p0, c1, c2, p3, u)
			local y = tg.Magnitude > 1e-4 and tg.Unit or Vector3.yAxis
			local z = nB - y * nB:Dot(y)
			if z.Magnitude < 1e-3 then z = Vector3.zAxis - y * y.Z end
			z = z.Unit
			local W = CFrame.fromMatrix(pos, y:Cross(z), y, z)
			local bone = HT.bones[b]
			if bone then bone.CFrame = parentW:ToObjectSpace(W) end
			parentW = W
		end
	end

	------------------------------------------------------------------ state
	local t, spinT = 0, 0
	local levHome = rig and rig:GetPivot()
	local lev = opts.levitate or 0
	local beatT, surgeT, inT, stopT
	local nextBeat, beatN, inhaleAt = M.T_BEAT1, 0, nil
	local eyeOpen, blinkAt, blinkT = 0, 5 + rng:NextNumber() * 2, nil
	local glance, glanceTo, glanceAt = Vector2.zero, Vector2.zero, 3.6
	local twL, twR = -10, -10
	local cometDone, tailsOn, shellOn, ringsOn = false, false, false, false
	local pullK = 0

	local function surge()
		surgeT = t
		pullK = 0
		emit(jewelFx.SurgeFlash, 1)
		if pearl then
			emit(pearl.erupt, q >= 2 and 16 or 8)
			emit(pearl.burst, q >= 2 and 36 or 18)
			emit(pearl.crack, q >= 2 and 26 or 13)
		else
			emit(jewelFx.SurgeStar, 1)
			emit(jewelFx.SurgeDome, 1)
			emit(jewelFx.SurgeDomeInk, 1)
			emit(jewelFx.JewelSpark, 24)
		end
		emit(floorFx.SurgeRing, 1)
		emit(floorFx.SurgeRingInk, 1)
		emit(surgeEmber, q >= 2 and 40 or 20)
		for i = 1, M.TAILS do
			emit(tails[i].flare, 1)
			emit(tails[i].needle, q >= 2 and 14 or 7)
			for _, b in ipairs(tails[i].blaze) do emit(b, q >= 2 and 8 or 4) end -- nf4: every tail blazes up on the surge
			emit(tails[i].tipFire, q >= 2 and 18 or 9)
			emit(lanterns[i].pillar, q >= 2 and 14 or 7)
		end
		for _, s in pairs(eyes) do emit(s.flash, 1) end
		emit(maskFx.shock, 1)
		lightKick = math.max(lightKick, 7)
	end
	local function inhale()
		inT = t
		emit(inFx.needle, q >= 2 and 70 or 35)
		emit(inFx.dust, q >= 2 and 24 or 12)
		emit(floorFx.InhaleRing, 1)
	end
	local function beat()
		beatT = t
		beatN += 1
		nextBeat = t + M.BEAT + rng:NextNumber(-0.08, 0.08)
		if beatN % 3 == 0 then surge() end
		if (beatN + 1) % 3 == 0 then inhaleAt = nextBeat - 0.45 end
		emit(floorFx.PulseRing, 1)
		emit(floorFx.PulseRipple, 1)
		for _, C in ipairs(currents) do -- nf7c: the beat flares the currents (the hero has no beat ring)
			if C.on then
				emit(C.fx[2], 2)
				emit(C.fx[3], q >= 2 and 5 or 3)
			end
		end
		if pearl then
			for _, S in ipairs(pearl.streams) do
				emit(S.streak, q >= 2 and 6 or 3)
				emit(S.dust, q >= 2 and 8 or 4)
			end
		else
			emit(jewelFx.JewelPulse, 1)
			emit(jewelFx.JewelSpark, 10)
		end
		if beatN % 2 == 1 then twL = t else twR = t end
		lightKick = math.max(lightKick, 3)
	end

	------------------------------------------------------------------ per-frame drivers
	local function tailFrame(hcf, spreadK, lenK, widthK)
		local up = Vector3.yAxis
		local root = hcf * M.ROOT
		rootA.WorldCFrame = CFrame.new(root)
		local ripT = beatT
		for i, T in ipairs(tails) do
			local tp = T.p
			-- each tail leans back by its own angle (nf1e: one shared plane, so the fan collapsed to a line from the side)
			local tilt = tp.tilt
			local tiltUp = Vector3.new(0, math.cos(tilt), math.sin(tilt))
			local nrm = Vector3.new(0, -math.sin(tilt), math.cos(tilt)) -- this tail's fan normal, pointing back
			local th = tp.theta * spreadK
			local dl = (tiltUp * math.cos(th) + Vector3.xAxis * math.sin(th) + Vector3.zAxis * 0.25).Unit
			-- the tip curls back toward the vertical, so each tail sweeps out and then up like a flame (nf1a: straight
			-- spokes that read as a sparkler fan)
			local thT = th * M.TIP_CURL + (i % 2 == 0 and 0.07 or -0.07)
			local dtl = (tiltUp * math.cos(thT) + Vector3.xAxis * math.sin(thT) + Vector3.zAxis * 0.1).Unit
			local d = hcf:VectorToWorldSpace(dl)
			local dT = hcf:VectorToWorldSpace(dtl)
			local n = hcf:VectorToWorldSpace(nrm)
			local s = n:Cross(d).Unit
			local L = tp.len * lenK
			local sw1 = math.sin(t * tp.w + tp.ph + 1.2)
			local sw = math.sin(t * tp.w + tp.ph)
			local sw3 = math.sin(t * tp.w + tp.ph - 1.25)
			local ow1 = math.sin(t * tp.w2 + tp.ph2 + 1.1)
			local ow = math.sin(t * tp.w2 + tp.ph2)
			local ow3 = math.sin(t * tp.w2 + tp.ph2 - 1.1)
			local tipDir = (dT + n * 0.12).Unit
			local root = hcf * (M.ROOT + tp.rootOff)
			local p0 = root
			local th0 = th * M.BASE_CURL
			local d0 = hcf:VectorToWorldSpace((tiltUp * math.cos(th0) + Vector3.xAxis * math.sin(th0) + Vector3.zAxis * 0.2).Unit)
			local WV, WN = M.WAVE, M.WAVE_N
			local c1 = root + n * 1.0 + d0 * L * 0.38 + s * (WV[1] * L * sw1) + n * (WN[1] * L * ow1)
			local c2 = root + d * L * 0.8 + s * (WV[2] * L * sw) + n * (WN[2] * L * ow)
			local p3 = root + d * L * 0.6 + dT * L * 0.42 + s * (WV[3] * L * sw3) + n * (WN[3] * L * ow3)
			-- split at the middle (de Casteljau): two exact cubic halves
			local q1 = (p0 + c1) * 0.5
			local mid12 = (c1 + c2) * 0.5
			local r2 = (c2 + p3) * 0.5
			local q2 = (q1 + mid12) * 0.5
			local r1 = (mid12 + r2) * 0.5
			local m = (q2 + r1) * 0.5
			T.A.WorldCFrame = axisCF(p0, q1 - p0)
			T.Mi.WorldCFrame = axisCF(m, r1 - m)
			T.E.WorldCFrame = aimCF(p3, tipDir)
			local e1 = p3 - r2
			local tipAx = axisCF(p3, e1)
			-- the tip attachment carries emitters aimed along tipDir; the beam end needs its X along the curve: Beams read
			-- Attachment1's X axis, so build it so that X follows the curve and +Y points out of the tip as well as can be
			local xA = e1.Magnitude > 1e-4 and e1.Unit or tipDir
			local yA = tipDir - xA * xA:Dot(tipDir)
			if yA.Magnitude < 1e-3 then yA = tipAx.UpVector end
			T.E.WorldCFrame = CFrame.fromMatrix(p3, xA, yA.Unit)
			local cs0a, cs1a = (q1 - p0).Magnitude, (m - q2).Magnitude
			local cs0b, cs1b = (r1 - m).Magnitude, (p3 - r2).Magnitude
			local HT = heroTails and heroTails[i]
			if HT then heroTailPose(HT, p0, c1, c2, p3, n) end
			-- the beat ripple runs across the fan, tail by tail
			local rip = 0
			if ripT and beatN > 0 then
				local dt0 = t - (ripT + 0.045 * i)
				if dt0 >= 0 then
					rip = math.exp(-dt0 * 6)
					if T.rip ~= beatN then
						T.rip = beatN
						emit(T.burst, 1)
						emit(T.needle, q >= 2 and 6 or 3)
						for _, b in ipairs(T.blaze) do emit(b, q >= 2 and 3 or 2) end -- nf4: the ripple flares the sheath
						emit(T.tipFire, q >= 2 and 8 or 4)
						emit(lanterns[i].flare, q >= 2 and 8 or 4)
						emit(wisps[i].flare, 1)
					end
				end
			end
			local wk = widthK * (tp.len / M.TAIL_L) * (1 + 0.45 * rip)
			local W = M.TAIL_W * wk
			if HT then
				local vis = math.floor(clamp01(widthK) * 40 + 0.5) / 40
				if vis ~= HT.vis then
					HT.vis = vis
					HT.body.Transparency = 1 - vis
				end
				local gk = math.floor(clamp01(rip) * 20 + 0.5) / 20
				local gv = vis * (M.GLOW_REST + (1 - M.GLOW_REST) * gk)
				if gk ~= HT.glowK or vis ~= HT.glowVis then
					HT.glowK, HT.glowVis = gk, vis
					HT.glow.Transparency = 1 - gv
					HT.glow.Color = M.TAIL_GLOW_C:Lerp(Color3.new(1, 0.97, 0.9), gk * 0.7)
				end
				-- the fur flares with light on the beat ripple and on the surge
				if HT.sa then
					local seK = surgeT and math.exp(-(t - surgeT) * 3) or 0
					local em = math.floor(M.TAIL_EM_BASE * (1 + 1.5 * rip + 2.2 * seK) * 20 + 0.5) / 20
					if em ~= HT.em then
						HT.em = em
						HT.sa.EmissiveStrength = em
					end
				end
			end
			local function setW(b, w0, w1, c0, c1v)
				b.Width0, b.Width1 = w0, w1
				b.CurveSize0, b.CurveSize1 = c0, c1v
			end
			-- widths: W is the width that should show; strip textures need STRIP_K times it
			local K = M.STRIP_K
			setW(T.BodyA, 0.8 * wk * K, W * K, cs0a, cs1a)
			setW(T.BodyB, W * K, 0.5 * W * K, cs0b, cs1b)
			setW(T.FurA, 0.5 * wk * 1.7, 0.8 * W * 1.7, cs0a, cs1a)
			setW(T.FurB, 0.8 * W * 1.7, 0.3 * W * 1.7, cs0b, cs1b)
			setW(T.CoreA, 0.25 * wk * 2, 0.34 * W * 2, cs0a, cs1a)
			setW(T.CoreB, 0.34 * W * 2, 0.14 * W * 2, cs0b, cs1b)
			setW(T.InkA, 0.8 * wk * 2.6, 1.15 * W * 2.6, cs0a, cs1a)
			setW(T.InkB, 1.15 * W * 2.6, 0.6 * W * 2.6, cs0b, cs1b)
			-- emitters along the tail, aimed along the curve and up
			for k, pa in ipairs(T.pts) do
				local u = M.TIP_U[k]
				local pos = bez(p0, c1, c2, p3, u)
				local tg = bezT(p0, c1, c2, p3, u)
				local tu = tg.Magnitude > 1e-4 and tg.Unit or d
				if HT then
					local a = t * 6.3 + 2.5 * math.sin(t * 11.7 + k * 1.3 + i) + k * 1.7 + i * 0.9
					local sx = n:Cross(tu)
					sx = sx.Magnitude > 1e-3 and sx.Unit or s
					local nx = tu:Cross(sx)
					local ca = T.cpts[k]
					if ca then ca.WorldCFrame = CFrame.new(pos) end -- nf4: the halo rides the centre line
					pos += (sx * math.cos(a) + nx * math.sin(a)) * M.FUR_R[k]
				end
				pa.WorldCFrame = aimCF(pos, tu + up * 0.6)
			end
			local RN = T.run
			if RN then
				local on = widthK > 0.5 and not stopT and t > M.T_IGNITE + 0.5
				if on ~= RN.on then
					RN.on = on
					setOn(RN.fx, on)
				end
				if on then
					local ph = (t * M.RUN_RATE + i * 0.37) % 1
					if RN.ph and ph < RN.ph then -- out of the tip, back to the root
						emit(T.tipFire, q >= 2 and 10 or 5)
						emit(T.burst, 1)
					end
					RN.ph = ph
					local u = 0.03 + 0.93 * ph ^ 1.25
					local pos = bez(p0, c1, c2, p3, u)
					local tg = bezT(p0, c1, c2, p3, u)
					local tu = tg.Magnitude > 1e-4 and tg.Unit or d
					local sx = n:Cross(tu)
					sx = sx.Magnitude > 1e-3 and sx.Unit or s
					local nx = tu:Cross(sx)
					local th = ph * math.pi * 2 * M.RUN_TURNS + i * 1.3
					local hp = pos + (sx * math.cos(th) + nx * math.sin(th)) * (furR(u) * 1.2 + 0.4)
					RN.h.WorldCFrame = CFrame.new(hp)
				end
			end
		end
	end

	local function baseFrame(ddt)
		if sealE then sealE.Rotation = NumberRange.new((M.SEAL_SPIN * t) % 360) end
		if M.HERO then
			for i, L in ipairs(lanterns) do
				local b = 0.22 * math.sin(t * 1.7 + i * 0.7)
				L.att.Position = L.base + Vector3.new(0, b, 0)
				if L.lo then L.lo.Position = L.baseO + Vector3.new(0, b, 0) end
			end
			local rEnd = M.SEAL_R * 0.86
			for j, C in ipairs(currents) do
				local s = ((t - M.T_IGNITE) / M.CUR_PER + (j - 1) / M.TAILS) % 1
				local on = not stopT and t > M.T_IGNITE + 0.6 and s > 0.03 and s < 0.9
				if on ~= C.on then
					C.on = on
					setOn(C.fx, on)
					if not on and s >= 0.85 then -- nf7f: the arm splashes up at the crest's edge (emits use last frame's spot)
						emit(C.burst, q >= 2 and 14 or 8)
						emit(C.fx[3], q >= 2 and 6 or 3)
						emit(C.fx[5], q >= 2 and 10 or 5)
						local endAng = (j - 1) * math.pi * 2 / M.TAILS + M.CUR_SWEEP * s
						local kk = math.floor(endAng / (math.pi * 2 / M.SHORE_N) + 0.5)
						for dk = -1, 1 do
							emit(shore[(kk + dk) % M.SHORE_N + 1], dk == 0 and (q >= 2 and 8 or 5) or (q >= 2 and 4 or 2))
						end
					end
				end
				if on then
					local ang = (j - 1) * math.pi * 2 / M.TAILS + M.CUR_SWEEP * s
					local r = 1.0 + (rEnd - 1.0) * s ^ 0.85
					C.a.Position = Vector3.new(r * math.cos(ang), 0.15, -r * math.sin(ang))
				end
			end
		end
		if not pawFx or t < M.T_PAW or stopT then return end
		local seK = surgeT and math.exp(-(t - surgeT) * 3) or 0
		pawDist += ddt * M.PAW_SPEED * (1 + 1.3 * seK) -- the fox dashes on the surge
		if pawDist < M.PAW_STEP then return end
		pawDist -= M.PAW_STEP
		-- the attachment already stands on this print: an emit uses where the attachment was at the last frame
		local _, ang = pawPos(pawN)
		local tw = floorP.CFrame:VectorToWorldSpace(Vector3.new(-math.sin(ang), 0, -math.cos(ang)))
		-- measured 2026-12-08: a flat (VelocityPerpendicular, velocity up) sprite at Rotation 0 points its +V to world -Z,
		-- and +90 turns it to +X
		pawFx.p.Rotation = NumberRange.new(math.deg(math.atan2(tw.X, -tw.Z)))
		emit(pawFx.p, 1)
		emit(pawFx.r, 1)
		emit(pawFx.f, q >= 2 and 3 or 2)
		emit(pawFx.d, q >= 2 and 3 or 1)
		pawN += 1
		pawA.Position = (pawPos(pawN))
	end

	local function billboard(pos)
		local cam = RunService:IsClient() and workspace.CurrentCamera
		if cam then
			local dv = cam.CFrame.Position - pos
			local flat = Vector3.new(dv.X, 0, dv.Z)
			if flat.Magnitude > 1e-3 then
				return CFrame.lookAt(pos, pos + flat) * CFrame.Angles(math.atan2(dv.Y, flat.Magnitude) * 0.5, 0, 0)
			end
		end
		return CFrame.new(pos)
	end

	-- a stroke in a billboard frame: lookAt's -Z faces the viewer, so mask x maps to -X of the frame to keep the
	-- wearer's left on the viewer's right
	local function curveAtts(a0, a1, p0, c1, c2, p3)
		local d0, d1 = c1 - p0, p3 - c2
		a0.WorldCFrame = axisCF(p0, d0.Magnitude > 1e-4 and d0 or (p3 - p0))
		a1.WorldCFrame = axisCF(p3, d1.Magnitude > 1e-4 and d1 or (p3 - p0))
		return d0.Magnitude, d1.Magnitude
	end

	local function jewelFrame(hcf, pull, se)
		local jp = hcf * ((pearl and M.PEARL_AT or M.JEWEL) + Vector3.new(0, 0.35 * math.sin(t * 1.27), 0)) -- bobs with the mask that holds it
		local bb = billboard(jp)
		jc.WorldCFrame = bb
		local jk = M.MASK_ON and 1 or M.JEWEL_S
		jt.WorldCFrame = CFrame.new(bb * Vector3.new(0, 1.05 * jk * (1 - 0.3 * pull) * (1 + 0.3 * se), 0))
		for _, part in ipairs(followJewel) do part.CFrame = CFrame.new(jp) end
		light.Parent = jc
		-- the teardrop
		local k = shellOn and 1 or 0
		local sc = (1 - 0.3 * pull) * (1 + 0.35 * se) * (0.97 + 0.03 * math.sin(t * 3.1))
		local js = heroMask and 0.7 or (M.MASK_ON and 1 or M.JEWEL_S) -- nf2j: the teardrop shell smaller under the hero mask (a bulb over the head); nf4: the focal point
		local function pt(x, y) return bb * Vector3.new(-x * sc * js, y * sc * js, 0) end
		local pts = {
			JS1 = { pt(0, -1.2), pt(-1.65, -1.05), pt(-1.15, 0.95), pt(0, 2.05) },
			JS2 = { pt(0, -1.2), pt(1.65, -1.05), pt(1.15, 0.95), pt(0, 2.05) },
		}
		for n, sh in pairs(shell) do
			local p = pts[n]
			local s0, s1 = curveAtts(sh.a0, sh.a1, p[1], p[2], p[3], p[4])
			for _, b in ipairs({ sh.glow, sh.core }) do
				b.CurveSize0, b.CurveSize1 = s0, s1
				b.Enabled = k > 0
			end
			sh.glow.Width0, sh.glow.Width1 = 1.5 * sc * js, 1.5 * sc * js
			sh.core.Width0, sh.core.Width1 = 0.6 * sc * js, 0.6 * sc * js
		end
		-- the rings
		for _, R in ipairs(rings) do
			local rcf = CFrame.new(jp) * CFrame.Angles(0, R.prec * spinT, 0) * CFrame.Angles(R.tilt, 0, 0) * CFrame.Angles(0, R.spin * spinT, 0)
			local rr = R.r * (1 - 0.35 * pull) * (1 + 0.5 * se)
			local zt = rcf:VectorToWorldSpace(Vector3.zAxis)
			R.a.WorldCFrame = axisCF(rcf * Vector3.new(rr, 0, 0), zt)
			R.b.WorldCFrame = axisCF(rcf * Vector3.new(-rr, 0, 0), -zt)
			local c = rr * 4 / 3
			R.h1.CurveSize0, R.h1.CurveSize1 = c, c
			R.h2.CurveSize0, R.h2.CurveSize1 = -c, -c
			R.h1.Enabled, R.h2.Enabled = ringsOn and not M.HERO, ringsOn and not M.HERO
		end
		return jp
	end

	local function pearlFrame(hcf, jp, se, ddt)
		if not pearl then return end
		local TP = M.T_JEWEL + 0.35
		local fade = stopT and clamp01(1 - (t - stopT) / 0.5) or 1
		local form = clamp01((t - TP) / M.PEARL_FORM)
		form = 1 - (1 - form) ^ 3
		local vis = form * fade
		local fl, pinch = 0, 0
		if beatT then
			local arrive = M.PEARL_FLOW * 0.85
			local da = t - (beatT + arrive)
			if da >= 0 then fl = math.exp(-da * 4.5) else pinch = clamp01(1 + da / arrive) end
		end
		local r = M.PEARL_R * (0.15 + 0.85 * form) * (1 + 0.04 * math.sin(t * 2.3)) * (1 - 0.1 * pinch) * (1 + 0.22 * fl)
			* (1 + 0.35 * se)
		pearl.rot += ddt * (0.7 + 2 * fl + 2.5 * se)
		local car = CFrame.new(jp) * CFrame.Angles(0.35, pearl.rot, 0.2)
		pearl.car.CFrame = car
		pearl.car.Size = Vector3.one * (1.2 * r)
		if pearl.rimC then
			pearl.rimC.CFrame = car
			pearl.rimC.Size = Vector3.one * ((M.PEARL_FIRE and 1.8 or 2.12) * r) -- nf11: the fire licks off a skin at 0.9 r
		end
		local glowK = 1 + 0.6 * fl + 0.8 * se -- the light layers flare as the beat's light arrives and on the surge
		for n, F in pairs(pearl.fx) do
			F.e.Rate = vis > 0.01 and F.rate * vis * (n == "PearlGlint" and (1 + 3 * fl) or 1) or 0
			F.e.Brightness = F.br * glowK
		end
		if tailsOn then
			for _, E in ipairs(pearl.tip) do E.e.Rate = E.rate * (1 - 0.85 * vis) end
		end
		if pearl.body then
			local up = Vector3.yAxis
			local cf = CFrame.new(jp + up * (M.PEARL_MID * r)) * CFrame.Angles(0.04 * math.sin(t * 0.9), pearl.rot, 0.04 * math.cos(t * 0.7))
			pearl.body.Size = pearl.size * r
			pearl.body.CFrame = cf
			pearl.body.Transparency = vis > 0.01 and clamp01(1 - vis * 1.6) or 1
			local rs = r * 1.07
			pearl.skin.Size = pearl.size * rs
			pearl.skin.CFrame = CFrame.new(jp + up * (M.PEARL_MID * rs)) * CFrame.Angles(0, -0.6 * pearl.rot, 0)
			pearl.skin.Transparency = 1 - math.clamp(vis * (0.3 + 0.3 * fl + 0.35 * se), 0, 0.92) -- nf10b 0.5: a hard gold outline (a sticker)
			if pearl.sa then
				local em = M.PEARL_EM_BASE * (1 + 1.4 * fl + 1.6 * se) * (0.4 + 0.6 * vis)
				if math.abs(em - (pearl.em or -1)) > 0.02 then
					pearl.em = em
					pcall(function() pearl.sa.EmissiveStrength = em end)
				end
			end
		end
		-- the halo of foxfire: flame roots on a teardrop round the jewel, in the plane facing the camera, each flame
		-- leaning out from the jewel and up; they burn hotter as the beat's light arrives
		if pearl.halo[1] then
			local cam = workspace.CurrentCamera
			local L = cam and (jp - cam.CFrame.Position) or Vector3.new(0, 0, -1)
			L = L.Magnitude > 1e-3 and L.Unit or Vector3.new(0, 0, -1)
			local rv = L:Cross(Vector3.yAxis)
			rv = rv.Magnitude > 1e-3 and rv.Unit or Vector3.xAxis
			local uv = rv:Cross(L).Unit
			local hr = vis > 0.01 and 8 * vis * (1 + 1.5 * fl + 1.2 * se) or 0
			for _, H in ipairs(pearl.halo) do
				local p = H.p
				local pos = jp + rv * (p.x * r) + uv * (p.y * r)
				local dir = rv * p.dx + uv * p.dy
				local vx = dir:Cross(L)
				vx = vx.Magnitude > 1e-3 and vx.Unit or rv
				H.a.WorldCFrame = CFrame.fromMatrix(pos, vx, dir)
				H.e.Rate = hr
				if H.b then H.b.Rate = hr * 0.5 end
			end
		end
		-- the crown sits on the jewel's flame point
		pearl.crown.WorldCFrame = CFrame.new(jp + Vector3.new(0, r * (M.PEARL_FIRE and 0.72 or (M.PEARL_TIP - 0.15)), 0))
		if beatT and pearl.burst and pearl.beatSeen ~= beatT and t >= beatT + M.PEARL_FLOW * 0.85 then
			pearl.beatSeen = beatT
			pearl.burst:Emit(12)
		end
		pearl.fire.Rate = vis > 0.01 and 26 * vis * (1 + 1.2 * fl) or 0
		-- the streams: from each tail tip a curved path into the pearl (initial velocity v0 and a constant pull a, so a
		-- particle born at the tip reaches the centre in M.PEARL_FLOW: D = v0 T + a T^2 / 2). The pull is sideways, the
		-- same turn for every tail, so the nine streams spiral in like water into a drain, not nine straight spokes.
		local T = M.PEARL_FLOW
		local nrm = hcf.LookVector
		for i, S in ipairs(pearl.streams) do
			local tip = tails[i].E.WorldPosition
			local Dv = jp - tip
			local L = Dv.Magnitude
			if L > 0.5 then
				local side = Dv:Cross(nrm)
				side = side.Magnitude > 1e-3 and side.Unit or Vector3.xAxis
				local acc = side * (2 * L / (T * T))
				local v0 = Dv / T - acc * (T * 0.5)
				S.a.WorldCFrame = CFrame.lookAt(tip, tip + v0)
				local sp = v0.Magnitude
				S.streak.Speed = NumberRange.new(sp)
				S.dust.Speed = NumberRange.new(sp)
				S.streak.Acceleration = acc
				S.dust.Acceleration = acc
				local pour = (t >= TP - 0.3 and t < TP + M.PEARL_FORM + 0.3 and not stopT) and 5 or 1
				local on = tailsOn and not stopT
				S.streak.Rate = on and 1.4 * math.max(vis, 0.3) * pour or 0
				S.dust.Rate = on and 2 * math.max(vis, 0.3) * pour or 0
			end
		end
	end

	local function eyePts(def, open, side)
		local p0, p3 = def.p[1], def.p[4]
		local dir = p3 - p0
		local nrm = Vector2.new(-dir.Y, dir.X).Unit
		if nrm.Y < 0 then nrm = -nrm end
		-- an almond, fuller toward the nose and pointed at the outer corner (nf1a's rounder lids read as goggles)
		if def.name:sub(1, 4) == "EyeU" then
			return p0, p0 + dir * 0.25 + nrm * (0.74 * open + 0.04), p0 + dir * 0.68 + nrm * (0.52 * open + 0.04), p3
		else
			return p0, p0 + dir * 0.25 - nrm * (0.42 * open + 0.03), p0 + dir * 0.68 - nrm * (0.26 * open + 0.03), p3
		end
	end

	local function maskFrame(hcf, pull, se, stopK)
		local S = M.MASK_S * (1 + 0.16 * se) -- the spirit swells on the surge (nf1e: +6 %, unseen)
		local mp = hcf * (M.MASK + Vector3.new(0, 0.35 * math.sin(t * 1.27), 0))
		local bb = billboard(mp) * CFrame.Angles(0, 0, math.rad(3) * math.sin(t * 0.83))
		maskC.WorldCFrame = bb
		local function W(v) return bb * Vector3.new(-v.X * S, v.Y * S, 0) end
		-- the eyes: open, squint on the inhale, stare on the surge, blink now and then
		local want = 0
		if t >= M.T_EYES then want = easeOut3((t - M.T_EYES) / 0.4) end
		want = want * (1 - 0.62 * pull) + 0.3 * se
		if blinkT then
			local b = (t - blinkT) / 0.19
			if b >= 1 then blinkT = nil else want *= math.abs(b * 2 - 1) end
		end
		if stopT then want *= 1 - stopK end
		eyeOpen = want
		-- ears twitch on the beat (alternating)
		local function tw(t0) local x = t - t0 return x >= 0 and x < 0.6 and math.exp(-x * 9) * math.cos(x * 26) or 0 end
		local tl, tr = tw(twL), tw(twR)
		-- draw progress of each stroke (painted in during the reveal, burnt away on stop)
		for _, st in ipairs(strokes) do
			local def = st.def
			local p0, c1, c2, p3 = def.p[1], def.p[2], def.p[3], def.p[4]
			if def.kind == "eye" then p0, c1, c2, p3 = eyePts(def, eyeOpen, def.side) end
			if def.kind == "ear" then
				local twk = def.side < 0 and tl or tr
				local off = Vector2.new(def.side * 0.55 * twk, 0.2 * twk)
				if def.name:sub(1, 4) == "EarO" then p3 += off else p0 += off end
			end
			local w0, w1, w2, w3 = W(p0), W(c1), W(c2), W(p3)
			local s0, s1 = curveAtts(st.a0, st.a1, w0, w1, w2, w3)
			local style = STROKE_STYLE[def.kind]
			-- draw-in: stroke order 0..9, 0.09 s apart, each painted over 0.16 s
			local tStart = def.kind == "eye" and (M.T_EYES - 0.05) or (M.T_MASK + def.order * 0.075)
			local k = clamp01((t - tStart) / 0.16)
			if stopT then k = math.min(k, clamp01(1 - (stopK * 1.6 - (9 - def.order) * 0.04))) end
			local flare = 1
			if def.kind == "mark" then flare = 1 + 0.8 * se end
			if def.kind == "eye" then flare = 1 + 0.5 * se end
			st.glow.CurveSize0, st.glow.CurveSize1 = s0, s1
			st.core.CurveSize0, st.core.CurveSize1 = s0, s1
			local gw, cw = style.glowW * S * flare, style.coreW * S * flare
			local tp = style.taper or 1
			st.glow.Width0, st.glow.Width1 = gw, gw * (0.5 + 0.5 * tp)
			st.core.Width0, st.core.Width1 = cw, cw * tp
			local gT = style.glowT or 0.25
			if k <= 0 then
				st.glow.Enabled, st.core.Enabled = false, false
				st.drawn = false
			else
				st.glow.Enabled, st.core.Enabled = true, true
				if k < 1 then
					local a = math.max(0.002, k - 0.04)
					local b = math.min(0.998, k)
					if b <= a then b = a + 0.001 end
					local seqG = NumberSequence.new({ NumberSequenceKeypoint.new(0, gT), NumberSequenceKeypoint.new(a, gT),
						NumberSequenceKeypoint.new(b, 1), NumberSequenceKeypoint.new(1, 1) })
					local seqC = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(a, 0),
						NumberSequenceKeypoint.new(b, 1), NumberSequenceKeypoint.new(1, 1) })
					st.glow.Transparency = seqG
					st.core.Transparency = seqC
					st.drawn = false
					-- the brush rides the head of the stroke being painted
					brush.WorldCFrame = CFrame.new(bez(w0, w1, w2, w3, k))
				elseif not st.drawn then
					st.drawn = true
					st.glow.Transparency = NumberSequence.new(gT)
					st.core.Transparency = NumberSequence.new(0.05)
				end
			end
		end
		local painting = t >= M.T_MASK and t < M.T_MASK + 9 * 0.075 + 0.2 and not stopT
		setOn(brushFx, painting)
		-- eyes: iris, pupil slit, catchlight; ear tips; jaw licks
		for side, E in pairs(eyes) do
			local sx = side == "L" and 1 or -1
			local inner, outer = Vector2.new(-0.85 * sx, 0.35), Vector2.new(-3.0 * sx, 1.55)
			local c = (inner + outer) * 0.5 + Vector2.new(0, 0.12 * eyeOpen) + glance * 0.25
			local cw = W(c)
			E.e.WorldCFrame = CFrame.new(cw)
			local h = 0.36 * eyeOpen
			E.p0.WorldCFrame = axisCF(W(c + Vector2.new(0, -h)), bb.UpVector)
			E.p1.WorldCFrame = axisCF(W(c + Vector2.new(0, h)), bb.UpVector)
			E.pupil.Width0, E.pupil.Width1 = 0.2 * S, 0.2 * S
			E.pupil.Enabled = eyeOpen > 0.15
			local twk = side == "L" and tl or tr
			local tip = Vector2.new(M.EAR_TIP.X * sx + sx * -0.55 * twk, M.EAR_TIP.Y + 0.2 * twk)
			E.tip.WorldCFrame = aimCF(W(tip), bb.UpVector)
			E.ear.WorldCFrame = aimCF(W(Vector2.new(M.EAR_MID.X * sx, M.EAR_MID.Y)), bb.UpVector)
			E.lick.WorldCFrame = aimCF(W(Vector2.new(-3.9 * sx, -1.6)), bb.UpVector + bb.RightVector * (sx * 0.6))
		end
		for _, f in ipairs(followMask) do
			local off = f.name == "MaskFaceU" and Vector2.new(0, 0.7) or Vector2.new(0, -3.3)
			f.part.CFrame = bb * CFrame.new(-off.X * S, off.Y * S, 0.1)
		end
		return mp
	end

	-- the modelled mask (nf2): it turns to watch the viewer with a lag, like a head, instead of snapping as a sprite
	local function maskFrameHero(hcf, pull, se, stopK)
		local H = heroMask
		local mp = hcf * (M.MASK + Vector3.new(0, 0.35 * math.sin(t * 1.27), 0))
		local want = billboard(mp) * CFrame.Angles(0, 0, math.rad(3) * math.sin(t * 0.83))
		local rot = want - want.Position
		if H.rot then
			H.rot = H.rot:Lerp(rot, 1 - math.exp(-frameDt * speed * M.MASK_TURN))
		else
			H.rot = rot
		end
		local bb = CFrame.new(mp) * H.rot
		maskC.WorldCFrame = bb
		-- reveal: the mask forms at T_MASK, 25 % large, and settles; burns away on stop
		local rv = clamp01((t - M.T_MASK) / 0.45)
		if t >= M.T_MASK and not H.popped then
			H.popped = true
			emit(maskFx.shock, 1)
			emit(maskFx.ember, q >= 2 and 24 or 12)
			lightKick = math.max(lightKick, 4)
		end
		local vis = easeOut3(rv)
		if stopT then vis *= 1 - stopK end
		local k = M.MASK_K * (1 + 0.25 * (1 - easeOut3(rv))) * (1 + 0.1 * se)
		k = math.floor(k * 200 + 0.5) / 200
		if k ~= H.k then
			H.k = k
			H.front.Size = H.sizeF * k
			H.back.Size = H.sizeB * k
		end
		H.front.CFrame = bb * CFrame.new(H.posF * H.k)
		H.back.CFrame = bb * CFrame.new(H.posB * H.k)
		local v = math.floor(vis * 40 + 0.5) / 40
		if v ~= H.vis then
			H.vis = v
			H.front.Transparency = 1 - v
			H.back.Transparency = 1 - v
		end
		local K = H.k
		local function MP(x, y, z) return bb * Vector3.new(x * K, y * K, z * K) end
		if H.sa then
			local beatEnvM = beatT and math.exp(-(t - beatT) * 5) or 0
			local em = math.floor(M.MASK_EM_BASE * (1 + 0.4 * beatEnvM + 1.6 * se) * 20 + 0.5) / 20
			if em ~= H.em then
				H.em = em
				H.sa.EmissiveStrength = em
			end
		end
		H.keyAtt.WorldCFrame = bb * CFrame.new(0, 0.6 * K, -5)
		H.key.Brightness = 1.6 * vis
		-- the eyes glow inside the painted almonds: open, squint on the inhale, stare on the surge, blink
		local wantE = 0
		if t >= M.T_EYES then wantE = easeOut3((t - M.T_EYES) / 0.4) end
		wantE = wantE * (1 - 0.62 * pull) + 0.3 * se
		if blinkT then
			local b = (t - blinkT) / 0.19
			if b >= 1 then blinkT = nil else wantE *= math.abs(b * 2 - 1) end
		end
		if stopT then wantE *= 1 - stopK end
		eyeOpen = wantE
		local function tw(t0) local x = t - t0 return x >= 0 and x < 0.6 and math.exp(-x * 9) * math.cos(x * 26) or 0 end
		local tl, tr = tw(twL), tw(twR)
		for side, E in pairs(eyes) do
			local sx = side == "L" and 1 or -1
			local g = glance * 0.06
			local c = MP(0.6 * sx + g.X, 0.2 + g.Y, -0.72)
			E.e.WorldCFrame = CFrame.new(c)
			local hh = 0.15 * K * eyeOpen
			E.p0.WorldCFrame = axisCF(c - bb.UpVector * hh, bb.UpVector)
			E.p1.WorldCFrame = axisCF(c + bb.UpVector * hh, bb.UpVector)
			E.pupil.Enabled = false -- the slit is painted into the glowing iris (nf2b)
			local twk = side == "L" and tl or tr
			E.tip.WorldCFrame = aimCF(MP(1.26 * sx + 0.12 * sx * twk, 3.12 + 0.06 * twk, -0.42), bb.UpVector + bb.RightVector * (sx * 0.25))
			E.ear.WorldCFrame = aimCF(MP(1.0 * sx, 2.2, -0.42), bb.UpVector)
			E.lick.WorldCFrame = aimCF(MP(1.5 * sx, -0.2, -0.3), bb.UpVector + bb.RightVector * (sx * 0.6))
		end
		for _, f in ipairs(followMask) do f.part.CFrame = bb end
		return mp
	end

	local function wispFrame(hcf, pull, se, stopK)
		local base = hcf * Vector3.new(0, -3, 0)
		local rootW = hcf * M.ROOT
		for i, Wp in ipairs(wisps) do
			local p = Wp.p
			local a = p.a0 + p.w * spinT
			local r = p.r * (1 - 0.6 * pull) * (1 + 1.1 * se) * (1 + 0.8 * stopK)
			local hgt = p.h + (8.6 - p.h) * 0.5 * pull + 0.4 * math.sin(t * 1.9 + i)
			local orbitP = base + hcf:VectorToWorldSpace(CFrame.Angles(p.tilt, 0, p.roll) * Vector3.new(r * math.cos(a), 0, r * math.sin(a)))
				+ Vector3.new(0, hgt, 0)
			local pos = orbitP
			local on = t >= M.T_RISE and (not stopT or stopK < 1)
			if t < M.T_IGNITE then
				-- the reveal: rise from lantern i and converge on the tail root, spiralling in
				local u = clamp01((t - M.T_RISE) / (M.T_IGNITE - M.T_RISE))
				local la = lanterns[i].att.WorldPosition + Vector3.new(0, 0.8, 0)
				local e = u * u
				local rel = la - rootW
				local sp = CFrame.Angles(0, 1.6 * u, 0) * rel
				pos = rootW + sp * (1 - e) + Vector3.new(0, 2.2 * math.sin(math.pi * u), 0)
			elseif t < M.T_IGNITE + 0.7 then
				local u = easeOut3((t - M.T_IGNITE) / 0.7)
				pos = rootW:Lerp(orbitP, u)
			end
			Wp.h.WorldCFrame = CFrame.new(pos)
			Wp.t.WorldCFrame = CFrame.new(pos + Vector3.new(0, 0.32, 0))
			if on ~= Wp.on then
				Wp.on = on
				setOn(Wp.fx, on)
				Wp.trail.Enabled = on
			end
		end
	end

	local function cometFrame()
		local on = t >= M.T_COMET and t < M.T_COMET_END
		if on then
			local u = (t - M.T_COMET) / (M.T_COMET_END - M.T_COMET)
			local a = u * math.pi * 2
			local p = floorCF * Vector3.new(M.LANTERN_R * math.sin(a), 0.5, -M.LANTERN_R * math.cos(a))
			comet.h.WorldCFrame = CFrame.new(p)
			comet.t.WorldCFrame = CFrame.new(p + Vector3.new(0, 0.35, 0))
		end
		if on ~= (comet.on or false) then
			comet.on = on
			setOn(comet.fx, on)
			comet.trail.Enabled = on
			if not on and t >= M.T_COMET_END and not cometDone then
				cometDone = true
				emit(comet.pop, 1)
				for i = 1, M.TAILS do emit(lanterns[i].flare, q >= 2 and 8 or 4) end
			end
		end
	end

	------------------------------------------------------------------ the loop
	local h = { stopped = false, fx = fx, target = target }
	local conn
	local finished = false
	local function finish()
		if finished then return end
		finished = true
		if conn then conn:Disconnect() conn = nil end
		if hl then
			local th = hl
			TweenService:Create(th, TweenInfo.new(0.4 / speed), { OutlineTransparency = 1 }):Play()
			task.delay(0.45 / speed, function() th:Destroy() end)
		end
		if grade then grade:Destroy() grade = nil end
		if rig and lev > 0 and levHome then rig:PivotTo(levHome) end
		fx:Destroy()
		if heroF then heroF:Destroy() end
		for _, i in ipairs(bodyInst) do i:Destroy() end
		for _, b in ipairs(bodyInk) do
			if b[1].Parent then
				b[1].Color = b[2]
				if b[3] then b[1].TextureID = b[3] end
			end
		end
		if active[target] == h then active[target] = nil end
	end
	local loop = Kit.loop(fx, { quality = q, speed = speed, onDone = finish })

	local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
	local lastFloorCheck = 0
	conn = signal:Connect(function(dt)
		local ddt = dt * speed
		t += ddt
		local sEnv = surgeT and math.exp(-(t - surgeT) * 2.2) or 0
		spinT += ddt * (1 + 1.5 * sEnv)
		if rig and lev > 0 and levHome then
			local up = easeOut3((t - M.T_IGNITE) / 0.9)
			if stopT then up *= clamp01(1 - (t - stopT) / 0.45) end
			rig:PivotTo(levHome * CFrame.new(0, lev * up + 0.2 * up * math.sin(t * 1.9), 0))
		end
		if t - lastFloorCheck > 0.25 then
			lastFloorCheck = t
			placeFloor()
		end
		local hcf = yawOnly(hrp.CFrame)
		if nebPart then
			local cam = RunService:IsClient() and workspace.CurrentCamera
			local c = hcf * Vector3.new(0, 9.8, 2.6)
			local d = cam and (c - cam.CFrame.Position) or -hcf.LookVector
			d = Vector3.new(d.X, 0, d.Z)
			if d.Magnitude < 0.1 then d = -hcf.LookVector end
			d = d.Unit
			nebPart.CFrame = CFrame.lookAt(c + d * 5.5, c + d * 11)
		end
		local stopK = stopT and clamp01((t - stopT) / 0.45) or 0
		-- the inhale pulls everything in; the surge throws it out
		local pull = 0
		if inT and (not surgeT or surgeT < inT) then pull = clamp01((t - inT) / 0.4) ^ 2 end
		pullK = pull
		local se = surgeT and math.exp(-(t - surgeT) * 3) or 0
		local seOsc = surgeT and math.exp(-(t - surgeT) * 3.2) * math.cos((t - surgeT) * 7.5) or 0
		if auPart then
			local cam = RunService:IsClient() and workspace.CurrentCamera
			local c = hcf * Vector3.new(0, 9.8, 2.6)
			local d = cam and (c - cam.CFrame.Position) or -hcf.LookVector
			d = Vector3.new(d.X, 0, d.Z)
			if d.Magnitude < 0.1 then d = -hcf.LookVector end
			local yaw = math.atan2(-d.X, -d.Z)
			if not auYaw then auYaw = yaw end
			auYaw += ((yaw - auYaw + math.pi) % (2 * math.pi) - math.pi) * math.min(1, ddt * M.AURORA_FOLLOW)
			local dd = Vector3.new(-math.sin(auYaw), 0, -math.cos(auYaw))
			auPart.CFrame = CFrame.lookAt(c + dd * M.AURORA_BACK, c + dd * (M.AURORA_BACK + 1))
			if auSky then auSky.CFrame = auPart.CFrame * CFrame.new(0, 17, -3) end
			local bk = beatT and (t - beatT) or 99
			for k, A in ipairs(aurora) do
				local C = A.C
				local ph = k * 1.7
				local t0 = M.T_AURORA + 0.35 * (k - 1)
				local p0 = C.p0 + Vector3.new(1.2 * math.sin(t * 0.31 + ph), 0.5 * math.sin(t * 0.47 + ph * 1.3),
					0.9 * math.sin(t * 0.23 + ph * 0.7))
				local p1 = C.p1 + Vector3.new(1.0 * math.sin(t * 0.27 + ph * 2.1), 0.6 * math.sin(t * 0.41 + ph),
					0.9 * math.cos(t * 0.29 + ph))
				local along = p1 - p0
				local side = Vector3.new(along.X, 0, along.Z).Unit
				local wx = (bk < 1.8) and (k % 2 == 1 and bk / 1.3 or 1 - bk / 1.3) or nil
				for _, G in ipairs(A.segs) do
					local s = G.s
					local on = math.clamp((t - t0 - M.AURORA_UNROLL * s) / 0.6, 0, 1) * (1 - stopK)
					-- folds: the foot bows toward and away from the camera, slowly travelling along the curtain
					local fold = (C.f[1] * (1 - s) + C.f[2] * s) * math.sin(math.pi * s * 1.6 + t * 0.35 + ph)
					-- and waves up and down on screen, so the rays' feet trace a flowing hem
					local hemY = M.AURORA_WAVE * math.sin(math.pi * 2 * 1.1 * s + t * 0.45 + ph)
					local foot = p0 + along * s + Vector3.new(0, hemY, fold)
					G.part.CFrame = auPart.CFrame * CFrame.fromMatrix(foot + Vector3.new(0, G.sz * 0.56, 0), side, Vector3.yAxis)
					local endK = math.clamp(math.sin(math.pi * s) * 1.7, 0.25, 1)
					local wave = wx and math.exp(-((s - wx) / 0.14) ^ 2) * math.exp(-bk * 0.8) or 0
					if G.ray then
						G.ray.Rate = M.AURORA_RATE * endK * on * (1 + 0.6 * se + 0.7 * wave)
						G.ray.Brightness = C.br * (0.6 + 0.4 * endK) * (1 + 0.5 * se + 1.1 * wave)
					end
					if G.night then G.night.Rate = M.AURORA_NIGHT_RATE * endK * on end
				end
			end
		end
		-- the fan
		local spreadK, lenK, widthK = 0, 0.12, 0
		if t >= M.T_IGNITE then
			local u = (t - M.T_IGNITE) / 0.5
			spreadK = backOut(u, 1.6)
			lenK = 0.12 + 0.88 * easeOut3(u)
			widthK = math.min(1, clamp01(u) * 1.7)
		end
		spreadK *= (1 - 0.55 * pull) * (1 + 0.24 * seOsc)
		lenK *= (1 - 0.12 * pull) * (1 + 0.14 * se)
		if stopT then
			spreadK *= (1 - stopK) ^ 1.5
			lenK *= 1 - 0.85 * stopK * stopK
			widthK *= 1 - stopK
		end
		frameDt = dt
		if t >= M.T_IGNITE and not tailsOn and not stopT then
			tailsOn = true
			if not heroTails then
				for _, T in ipairs(tails) do
					for _, n in ipairs({ "BodyA", "BodyB", "FurA", "FurB", "CoreA", "CoreB", "InkA", "InkB" }) do T[n].Enabled = true end
				end
			end
		end
		if stopT and stopK >= 1 and tailsOn then
			tailsOn = false
			for _, T in ipairs(tails) do
				for _, n in ipairs({ "BodyA", "BodyB", "FurA", "FurB", "CoreA", "CoreB", "InkA", "InkB" }) do T[n].Enabled = false end
			end
		end
		tailFrame(hcf, math.max(spreadK, 0.001), lenK, widthK)
		baseFrame(ddt)
		-- jewel (shell and rings on after it forms)
		shellOn = t >= M.T_JEWEL + 0.3 and not (stopT and t > stopT + 0.4) and not pearl -- nf9: no teardrop round the pearl
		ringsOn = t >= M.T_JEWEL + 0.4 and not (stopT and t > stopT + 0.35)
		local jpNow = jewelFrame(hcf, pull, se)
		pearlFrame(hcf, jpNow, se, ddt)
		if stopT and not h.imploded and t > stopT + 0.32 then
			h.imploded = true
			emit(jewelFx.JewelImplode, 1)
		end
		if not M.MASK_ON then -- nf4: no mask
		elseif heroMask then maskFrameHero(hcf, pull, se, stopK) else maskFrame(hcf, pull, se, stopK) end
		if stopT and not h.burnt and t > stopT + 0.05 then
			h.burnt = true
			emit(maskFx.ember, q >= 2 and 40 or 20)
		end
		wispFrame(hcf, pull, se, stopK)
		cometFrame()
		-- eyes: glances and blinks
		if t >= glanceAt then
			glanceAt = t + rng:NextNumber(0.8, 2.0)
			glanceTo = rng:NextNumber() < 0.35 and Vector2.zero or Vector2.new(rng:NextNumber(-1, 1), rng:NextNumber(-0.4, 0.4))
		end
		glance = glance:Lerp(glanceTo, math.min(1, ddt * 9))
		if t >= blinkAt and t > M.T_EYES + 0.6 then
			blinkAt = t + rng:NextNumber(3, 6)
			if not inT or (surgeT and surgeT > inT) then blinkT = t end
		end
		-- body FX, shells, rim
		local wantBody = t > M.T_IGNITE and not stopT
		if wantBody ~= bodyOn then
			bodyOn = wantBody
			for _, e in ipairs(bodyFx) do e.Enabled = wantBody end
		end
		local beatEnv = beatT and math.exp(-(t - beatT) * 6) or 0
		if #bodyShells > 0 then
			local k = clamp01((t - M.T_IGNITE) / 0.5)
			if stopT then k *= clamp01(1 - (t - stopT) / 0.4) end
			local hot = math.min(1, beatEnv + se)
			local col = SHELL_C:Lerp(SHELL_HOT, hot)
			for _, sh in ipairs(bodyShells) do
				sh.Transparency = 1 - (0.35 + 0.35 * hot) * k -- nf12 0.35 at rest; nf1c at 0.1 turned the wearer into a cream statue
				sh.Color = col
			end
			if #bodyInk > 0 and k ~= inkK then
				inkK = k
				for _, b in ipairs(bodyInk) do
					b[1].Color = b[2]:Lerp(INK, k)
				end
				local wantFace = k < 0.5
				if wantFace ~= not inkFace then
					inkFace = not wantFace
					for _, b in ipairs(bodyInk) do
						if b[3] then b[1].TextureID = inkFace and "" or b[3] end
					end
				end
			end
		end
		if hl then
			local k = clamp01((t - M.T_IGNITE) / 0.3)
			if stopT then k *= clamp01(1 - (t - stopT) / 0.4) end
			hl.OutlineTransparency = 1 - k
			hl.OutlineColor = HL_C:Lerp(Color3.new(1, 1, 1), beatEnv)
		end
		-- the light
		local base = 1.4 * clamp01((t - M.T_IGNITE) / 0.4)
		if stopT then base *= clamp01(1 - (t - stopT) / 0.5) end
		lightKick = math.max(0, lightKick - ddt * 12)
		light.Brightness = base + lightKick + 0.1 * math.sin(t * 6.1) + 0.07 * math.sin(t * 11.3 + 1)
		-- the world grade: dim for the reveal, warm twilight while worn, a darker step on the inhale
		if grade then
			local g
			if t < M.T_IGNITE then
				g = gmix(G_0, G_DIM, easeOut3(t / 0.35))
			else
				g = gmix(G_DIM, G_TW, easeOut3((t - M.T_IGNITE) / 0.6))
			end
			if pull > 0 then g = gmix(g, { br = g.br - 0.08, con = g.con + 0.04, sat = g.sat, tint = g.tint }, pull) end
			if stopT then g = gmix(g, G_0, clamp01((t - stopT) / 0.6)) end
			grade.Brightness, grade.Contrast, grade.Saturation, grade.TintColor = g.br, g.con, g.sat, g.tint
		end
		-- the clock
		if not stopT then
			if t >= nextBeat then beat() end
			if inhaleAt and t >= inhaleAt then
				inhaleAt = nil
				inhale()
			end
		end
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
	assert(src, "Ninefold.demo needs workspace.VFXDemoStage.Caster (DemoStage.build)")
	local rig = src:Clone()
	rig.Name = "NinefoldDummy"
	local pivot = src:GetPivot()
	local cf, size = src:GetBoundingBox()
	local lift = pivot.Position.Y - (cf.Position.Y - size.Y / 2)
	rig:PivotTo(CFrame.new(M.DEMO_AT + Vector3.new(0, lift, 0)) * CFrame.Angles(0, math.rad(opts.yaw or 0), 0))
	rig.Parent = workspace
	demoRig = rig
	local h = M.start(rig, opts)
	return h, rig
end

-- review cameras in the demo rig's own frame (-Z = where it faces)
local CAMS = {
	front = { Vector3.new(0, 9, -46), Vector3.new(0, 9, 0), 70 },
	back = { Vector3.new(0, 11, 38), Vector3.new(0, 8, 0), 70 },
	side = { Vector3.new(44, 9, 4), Vector3.new(0, 9, 2), 70 },
	wide = { Vector3.new(0, 15, -64), Vector3.new(0, 10, 0), 70 },
	close = { Vector3.new(0, 6, -17), Vector3.new(0, 5.5, 0), 70 },
	mask = { Vector3.new(0, 14, -15), Vector3.new(0, 14, 2.6), 70 },
	low = { Vector3.new(0, 2.5, -32), Vector3.new(0, 10, 0), 70 },
	high = { Vector3.new(0, 34, -40), Vector3.new(0, 6, 0), 70 },
	q34 = { Vector3.new(-30, 10, -32), Vector3.new(0, 9, 1), 70 },
}
M.CAMS = CAMS
function M.cam(name, at)
	local s = CAMS[name or "front"] or CAMS.front
	local base
	if at then
		base = CFrame.new(at)
	elseif demoRig and demoRig.Parent then
		local hrp = demoRig:FindFirstChild("HumanoidRootPart") or demoRig.PrimaryPart
		base = CFrame.new(M.DEMO_AT) * (yawOnly(hrp.CFrame) - hrp.Position)
	else
		base = CFrame.new(M.DEMO_AT)
	end
	local cam = workspace.CurrentCamera
	cam.CameraType = Enum.CameraType.Scriptable
	cam.FieldOfView = s[3]
	cam.CFrame = CFrame.lookAt(base * s[1], base * s[2])
	return cam.CFrame
end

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
		local a = (opts.a0 or -math.pi / 2) + t / (opts.period or 26) * math.pi * 2
		local r = opts.radius or 50
		local pos = at + Vector3.new(r * math.cos(a), opts.height or 11, r * math.sin(a))
		cam.CFrame = CFrame.lookAt(pos, at + Vector3.new(0, opts.look or 9, 0))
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
