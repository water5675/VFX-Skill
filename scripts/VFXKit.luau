--!nonstrict
--[[
	VFXKit: authoring + runtime helpers for Roblox VFX.
	Part of the roblox-high-end-vfx-creator skill.  One ModuleScript, no dependencies.

	Authoring (build effects from code so they are portable and diffable):
		Kit.ns / Kit.cs / Kit.range / Kit.curve / Kit.hex     sequence helpers
		Kit.carrier / Kit.attachment                          invisible anchors
		Kit.emitter / Kit.beam / Kit.trail / Kit.light        instances with cue attributes
		Kit.retime / Kit.rescale / Kit.retint                 make variants of a finished effect

	Cue attributes (same convention as the reference library and the VFX Studio plugin):
		EmitDelay    seconds after the cue before the layer fires (default 0)
		EmitCount    particles for a one-frame burst (default 1)
		EmitDuration > 0 turns the layer into an "enabled window" of that length instead of a burst
		Tier         1 = always, 2 = medium and high quality, 3 = high quality only (default 1)
		             A tier decides whether a layer FIRES.  The layer's instance stays in every clone at every quality:
		             quality 1 lowers particles and enabled layers, not the instance count (measured on five effects:
		             evidence/tests/KIT11/README.md, "Quality and instances").  To lower instances, destroy the layers in
		             the clone before it plays (a stripped clone gets its own plan and pool).
		             A Tier above 3 never fires through Kit.play / Kit.loop: a module that drives a layer from its own
		             code may mark it so; Kit.estimate reports such layers as `moduleDriven`, not as cost.
		Loop         true = persistent layer, driven by Kit.loop (not fired by Kit.play)
		Outro        true = burst fired when a loop is stopped
		Role         free text, documentation only ("primary", "accent", "residue", ...)
	Beams / Trails: EmitDelay + EmitDuration = enabled window; WidthIn / WidthOut = seconds to open / close.
	Lights: Peak (brightness), EmitDelay, In, Hold, Out seconds.
	Sounds: EmitDelay.
	Mesh elements (Kit.mesh + a texture): MeshFx = true, EmitDelay, EmitDuration (time visible), FadeIn, FadeOut,
		Scale (studs per mesh unit), Scale0 / Scale1 (multipliers over the life), Ease, Spin (deg / s), Drift (studs / s), Gravity (studs / s^2, world down),
		PulseAmp / PulseHz, Alpha (part transparency while shown); on each Decal: Alpha, ScrollU / ScrollV (UV / s).
		Two ways to texture one, with different mapping:
		Kit.decal    flat projection through a face, clipped by the mesh; ignores mesh UVs; layers, glow, slide, per-layer fade
		Kit.surface  SurfaceAppearance: follows the mesh UVs (strips around rings, along arcs); Edit-mode build only; no scroll

	Runtime:
		Kit.play(root, opts)            fire every cue under root once; returns a cancellable handle
		Kit.spawn(template, cf, opts)   pooled clone + play + automatic return to the pool (opts.weldTo: follow a part)
		Kit.loop(root, opts)            start a persistent effect; handle:Stop() runs the outro and waits for particles
		Kit.weld(inst, part)            make every carrier of an effect follow a part; returns the unweld function
		Kit.timeline()                  time-ordered cue list
		Kit.syncToTrack(track, cues)    fire cues when an AnimationTrack passes their time (no markers needed)
		Kit.bindMarkers(track, map)     fire cues from animation markers
		Kit.shake / fovPunch / flash / hitStop      client-side "feel";  Kit.resetFeel() puts it all back at once
		Kit.projectile / Kit.orbit / Kit.meshFx     carrier motion
		Kit.estimate(root, quality?)    static cost estimate (at a quality level if given); root may be a list of
		                                roots and { root, count } entries for templates cloned at run time
]]

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local Kit = {}
Kit.VERSION = "1.1.0"
Kit.quality = 3 -- 1 low, 2 medium, 3 high
Kit.tierScale = { 0.45, 0.7, 1 } -- EmitCount / Rate multiplier per quality level
Kit.poolMax = 12 -- inactive clones kept per template
Kit._plans = setmetatable({}, { __mode = "k" })
Kit._pools = setmetatable({}, { __mode = "k" })

----------------------------------------------------------------------------------------------------
-- sequence helpers
----------------------------------------------------------------------------------------------------

function Kit.hex(s: string): Color3
	s = string.gsub(s, "#", "")
	return Color3.fromRGB(tonumber(string.sub(s, 1, 2), 16), tonumber(string.sub(s, 3, 4), 16), tonumber(string.sub(s, 5, 6), 16))
end

local function toColor(c): Color3
	if typeof(c) == "Color3" then return c end
	if type(c) == "string" then return Kit.hex(c) end
	if type(c) == "table" then return Color3.new(c[1], c[2], c[3]) end
	error("VFXKit: bad colour " .. tostring(c))
end
Kit.color = toColor

-- number | {{t, v, envelope?}, ...} -> NumberSequence (end points are added when missing)
function Kit.ns(v): NumberSequence
	if typeof(v) == "NumberSequence" then return v end
	if type(v) == "number" then return NumberSequence.new(v) end
	local pts = table.clone(v)
	table.sort(pts, function(a, b) return a[1] < b[1] end)
	if pts[1][1] > 0 then table.insert(pts, 1, { 0, pts[1][2], pts[1][3] }) end
	if pts[#pts][1] < 1 then table.insert(pts, { 1, pts[#pts][2], pts[#pts][3] }) end
	local kps = table.create(#pts)
	for i, p in ipairs(pts) do
		kps[i] = NumberSequenceKeypoint.new(math.clamp(p[1], 0, 1), p[2], p[3] or 0)
	end
	return NumberSequence.new(kps)
end

-- Color3 | "#rrggbb" | {{t, colour}, ...} -> ColorSequence
function Kit.cs(v): ColorSequence
	if typeof(v) == "ColorSequence" then return v end
	if typeof(v) == "Color3" or type(v) == "string" then return ColorSequence.new(toColor(v)) end
	if type(v[1]) == "number" then return ColorSequence.new(toColor(v)) end
	local pts = table.clone(v)
	table.sort(pts, function(a, b) return a[1] < b[1] end)
	if pts[1][1] > 0 then table.insert(pts, 1, { 0, pts[1][2] }) end
	if pts[#pts][1] < 1 then table.insert(pts, { 1, pts[#pts][2] }) end
	local kps = table.create(#pts)
	for i, p in ipairs(pts) do
		kps[i] = ColorSequenceKeypoint.new(math.clamp(p[1], 0, 1), toColor(p[2]))
	end
	return ColorSequence.new(kps)
end

function Kit.range(v): NumberRange
	if typeof(v) == "NumberRange" then return v end
	if type(v) == "number" then return NumberRange.new(v) end
	return NumberRange.new(v[1], v[2] or v[1])
end

-- Sample fn(t) (t in 0..1) into a NumberSequence: Kit.curve(function(t) return 1 - (1 - t) ^ 3 end, 8, 6) = ease-out to 6
function Kit.curve(fn, n: number?, scale: number?, envelope: number?): NumberSequence
	n = math.clamp(n or 8, 2, 20)
	local kps = table.create(n)
	for i = 0, n - 1 do
		local t = i / (n - 1)
		kps[i + 1] = NumberSequenceKeypoint.new(t, fn(t) * (scale or 1), envelope or 0)
	end
	return NumberSequence.new(kps)
end

--[[ Common shapes for Size / Transparency curves (Kit.curve) and for the mesh keys Ease and SpinEase.  Five keys, all
	map 0..1 to 0..1; a mesh key that names none of them falls back (Ease: outCubic; SpinEase: constant rate):
		outCubic    fast start, soft landing: 0.58 at t = 0.25, 0.88 at 0.5 (the default of a mesh element's Scale0 -> Scale1)
		outQuint    the same, harder: 0.76 at 0.25, 0.97 at 0.5 (a cut that is nearly there after a quarter of its life)
		inCubic     slow start, accelerating: 0.02 at 0.25, 0.13 at 0.5 (a fall, a gather, a closing ring)
		inOutSine   slow at both ends: 0.15 at 0.25, 0.5 at 0.5 (breathing, a calm travel)
		pop         up to 1 at t = 0.43 and back to 0 at 0.87 (a flash; for Size or Brightness shapes, not for a Scale that
		            should stay at its end value)
	There is no linear key and no overshoot ("back") key.  For a particle curve pass your own function to Kit.curve.  A
	mesh element takes keys of this table only (the key name is stored as an attribute and looked up when the effect
	is first played): for another shape add a function to Kit.ease under a new name when your module loads, before the
	first play (self-test: "a key added to Kit.ease"); do not replace one of the five. ]]
Kit.ease = {
	outCubic = function(t) return 1 - (1 - t) ^ 3 end,
	outQuint = function(t) return 1 - (1 - t) ^ 5 end,
	inCubic = function(t) return t ^ 3 end,
	inOutSine = function(t) return 0.5 - 0.5 * math.cos(math.pi * t) end,
	pop = function(t) return math.sin(math.pi * math.min(1, t * 1.15)) ^ 0.6 end, -- fast up, slow down
}

function Kit.tex(id): string
	if type(id) == "number" then return "rbxassetid://" .. tostring(id) end
	if type(id) == "string" and string.match(id, "^%d+$") then return "rbxassetid://" .. id end
	return id or ""
end

----------------------------------------------------------------------------------------------------
-- builders
----------------------------------------------------------------------------------------------------

local function cueAttrs(inst: Instance, s)
	if s.Count ~= nil then inst:SetAttribute("EmitCount", s.Count) end
	if s.Delay ~= nil then inst:SetAttribute("EmitDelay", s.Delay) end
	if s.Duration ~= nil then inst:SetAttribute("EmitDuration", s.Duration) end
	if s.Tier ~= nil then inst:SetAttribute("Tier", s.Tier) end
	if s.Role ~= nil then inst:SetAttribute("Role", s.Role) end
	if s.Loop then inst:SetAttribute("Loop", true) end
	if s.Outro then inst:SetAttribute("Outro", true) end
end

-- invisible anchored part that carries attachments / emitters
function Kit.carrier(parent: Instance, name: string, cf: CFrame?, size: Vector3?): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Transparency = 1
	p.Massless = true
	p.Size = size or Vector3.new(1, 1, 1)
	p.CFrame = cf or CFrame.identity
	p.Parent = parent
	return p
end

function Kit.attachment(parent: Instance, name: string, cf: CFrame?): Attachment
	local a = Instance.new("Attachment")
	a.Name = name
	if cf then a.CFrame = cf end
	a.Parent = parent
	return a
end

local FLIP = {
	["2x2"] = Enum.ParticleFlipbookLayout.Grid2x2,
	["4x4"] = Enum.ParticleFlipbookLayout.Grid4x4,
	["8x8"] = Enum.ParticleFlipbookLayout.Grid8x8,
}

--[[ spec keys (all optional except Texture):
	Name, Texture, Flipbook "2x2"|"4x4"|"8x8", FlipMode "OneShot"|"Loop"|"PingPong"|"Random", FlipFps, FlipRandomStart
	Life n|{a,b}, Size, Transparency, Color, Speed, Accel Vector3, Drag, Spread n|{x,y}, Rotation, RotSpeed
	LE (LightEmission, values outside 0..1 are allowed), LI (LightInfluence), Brightness, ZOffset, Squash
	Orientation "FacingCamera"|"FacingCameraWorldUp"|"VelocityParallel"|"VelocityPerpendicular"
	Shape "Box"|"Sphere"|"Cylinder"|"Disc", ShapeStyle "Volume"|"Surface", ShapeInOut "Outward"|"Inward"|"InAndOut", ShapePartial
	Direction (NormalId name), Locked, Rate, Enabled, VelInherit, TimeScale
	Count, Delay, Duration, Tier, Role, Loop, Outro  (cue attributes)

	Three keys that each cost a test agent a revision round (2026-12-05):
	  Squash      positive = thinner and taller (a needle along the velocity with VelocityParallel); negative = wider and
	              flatter (a "needle" with a negative Squash rendered as a wide glow ball).
	  Shape       "Cylinder" with Direction "Top" threw particles sideways, and a Cylinder Surface / Outward did not emit
	              radially (cause not isolated).  Use "Box" or "Disc" for anything that must leave along Direction, and
	              test a new shape with a five-particle burst first.
	  Brightness  a reference value belongs to the reference's sprite size.  Typical additive Brightness in the pack:
	              about 15 up to Size 6, 10 at 6-12, 5 at 12-25, 3 above (references/particle-systems.md, "Brightness
	              and sprite area").  Size is the sprite's half-width in studs.
]]
function Kit.emitter(parent: Instance, s): ParticleEmitter
	local e = Instance.new("ParticleEmitter")
	e.Name = s.Name or "Emitter"
	if s.Size == nil or s.Life == nil then -- both shape the look; a missing one is nearly always a slip in the spec
		warn(("VFXKit.emitter '%s': %s not given, 1 is used. A `--` comment inside a one-line spec hides every key after it."):format(
			e.Name, (s.Size == nil and s.Life == nil) and "Size and Life" or (s.Size == nil and "Size" or "Life")))
	end
	e.Enabled = s.Enabled == true
	e.Texture = Kit.tex(s.Texture)
	if s.Flipbook then
		e.FlipbookLayout = FLIP[s.Flipbook] or error("VFXKit: Flipbook must be 2x2, 4x4 or 8x8")
		e.FlipbookMode = Enum.ParticleFlipbookMode[s.FlipMode or "OneShot"]
		if s.FlipFps then e.FlipbookFramerate = Kit.range(s.FlipFps) end
		e.FlipbookStartRandom = s.FlipRandomStart == true
	end
	e.Lifetime = Kit.range(s.Life or 1)
	e.Size = Kit.ns(s.Size or 1)
	e.Transparency = Kit.ns(s.Transparency or 0)
	e.Color = Kit.cs(s.Color or Color3.new(1, 1, 1))
	e.Speed = Kit.range(s.Speed or 0)
	e.Acceleration = s.Accel or Vector3.zero
	e.Drag = s.Drag or 0
	local sp = s.Spread or 0
	if typeof(sp) == "Vector2" then
		e.SpreadAngle = sp
	elseif type(sp) == "table" then
		e.SpreadAngle = Vector2.new(sp[1], sp[2])
	else
		e.SpreadAngle = Vector2.new(sp, sp)
	end
	e.Rotation = Kit.range(s.Rotation or 0)
	e.RotSpeed = Kit.range(s.RotSpeed or 0)
	e.LightEmission = s.LE or 0
	e.LightInfluence = s.LI or 0
	e.Brightness = s.Brightness or 1
	e.ZOffset = s.ZOffset or 0
	if s.Squash then e.Squash = Kit.ns(s.Squash) end
	e.Orientation = Enum.ParticleOrientation[s.Orientation or "FacingCamera"]
	if s.Shape then e.Shape = Enum.ParticleEmitterShape[s.Shape] end
	if s.ShapeStyle then e.ShapeStyle = Enum.ParticleEmitterShapeStyle[s.ShapeStyle] end
	if s.ShapeInOut then e.ShapeInOut = Enum.ParticleEmitterShapeInOut[s.ShapeInOut] end
	if s.ShapePartial then e.ShapePartial = s.ShapePartial end
	e.EmissionDirection = Enum.NormalId[s.Direction or "Top"]
	e.LockedToPart = s.Locked == true
	e.Rate = s.Rate or 0
	e.VelocityInheritance = s.VelInherit or 0
	e.TimeScale = s.TimeScale or 1
	cueAttrs(e, s)
	e.Parent = parent
	return e
end

-- A Beam or a Trail draws a texture's X axis ACROSS its width and its Y axis along its length: the top of the image
-- sits at Attachment0 of a Beam and at the head of a Trail (measured: evidence/tests/AXIS/axis_particle_beam_trail_top.jpg).
-- The library strips that flow along X have a "_v" twin for that; in Studio the builders warn once when given the X one.
local sideways -- [texture id] = name of an X-flowing library strip that has a _v twin
local warnedAxis = {}
local function axisCheck(kind: string, name: string, tex: string)
	if tex == "" or warnedAxis[tex] or not RunService:IsStudio() then return end
	if not sideways then
		sideways = {}
		local mod = script.Parent and script.Parent:FindFirstChild("VFXAssets")
		local ok, A = pcall(function() return mod and require(mod) end)
		if ok and type(A) == "table" and type(A.tex) == "table" then
			for n, id in pairs(A.tex) do
				if A.tex[n .. "_v"] then sideways[id] = n end
			end
		end
	end
	local n = sideways[tex]
	if n then
		warnedAxis[tex] = true
		warn(string.format("[VFXKit] %s %q uses %s, which flows along the image's X axis. A %s draws X across its width, so it shows sideways: use %s_v.", kind, name, n, kind, n))
	end
end
Kit._axisWarned = warnedAxis -- read by the self test

--[[ spec: Texture, TextureMode "Wrap"|"Stretch"|"Static", TextureLength, TextureSpeed, Width | Width0/Width1,
	Curve0, Curve1, Segments, Color, Transparency, LE, LI, Brightness, FaceCamera, ZOffset, Enabled,
	Delay, Duration, WidthIn, WidthOut, Tier, Loop
	The texture's Y axis runs along the beam (top = Attachment0), its X axis across the width: use the "_v" strips. ]]
function Kit.beam(parent: Instance, a0: Attachment, a1: Attachment, s): Beam
	local b = Instance.new("Beam")
	b.Name = s.Name or "Beam"
	b.Attachment0, b.Attachment1 = a0, a1
	b.Texture = Kit.tex(s.Texture)
	axisCheck("Beam", b.Name, b.Texture)
	b.TextureMode = Enum.TextureMode[s.TextureMode or "Wrap"]
	b.TextureLength = s.TextureLength or 1
	b.TextureSpeed = s.TextureSpeed or 0
	b.Width0 = s.Width0 or s.Width or 1
	b.Width1 = s.Width1 or s.Width or 1
	b.CurveSize0 = s.Curve0 or 0
	b.CurveSize1 = s.Curve1 or 0
	b.Segments = s.Segments or 10
	b.Color = Kit.cs(s.Color or Color3.new(1, 1, 1))
	b.Transparency = Kit.ns(s.Transparency or 0)
	b.LightEmission = s.LE or 0
	b.LightInfluence = s.LI or 0
	b.Brightness = s.Brightness or 1
	b.FaceCamera = s.FaceCamera == true
	b.ZOffset = s.ZOffset or 0
	b.Enabled = s.Enabled == true
	cueAttrs(b, s)
	if s.WidthIn then b:SetAttribute("WidthIn", s.WidthIn) end
	if s.WidthOut then b:SetAttribute("WidthOut", s.WidthOut) end
	b.Parent = parent
	return b
end

--[[ spec: Texture, TextureMode, TextureLength, Life, MinLength, MaxLength, Width (NumberSequence = WidthScale),
	Color, Transparency, LE, LI, Brightness, FaceCamera, Enabled, Loop
	The texture's Y axis runs along the trail (top = the head, at the attachments), its X axis from Attachment0 to
	Attachment1: use the "_v" strips. ]]
function Kit.trail(parent: Instance, a0: Attachment, a1: Attachment, s): Trail
	local t = Instance.new("Trail")
	t.Name = s.Name or "Trail"
	t.Attachment0, t.Attachment1 = a0, a1
	t.Texture = Kit.tex(s.Texture)
	axisCheck("Trail", t.Name, t.Texture)
	t.TextureMode = Enum.TextureMode[s.TextureMode or "Stretch"]
	t.TextureLength = s.TextureLength or 1
	t.Lifetime = s.Life or 0.4
	t.MinLength = s.MinLength or 0.05
	if s.MaxLength then t.MaxLength = s.MaxLength end
	t.WidthScale = Kit.ns(s.Width or 1)
	t.Color = Kit.cs(s.Color or Color3.new(1, 1, 1))
	t.Transparency = Kit.ns(s.Transparency or 0)
	t.LightEmission = s.LE or 0
	t.LightInfluence = s.LI or 0
	t.Brightness = s.Brightness or 1
	t.FaceCamera = s.FaceCamera == true
	t.Enabled = s.Enabled == true
	cueAttrs(t, s)
	t.Parent = parent
	return t
end

-- spec: Color, Range, Peak, Delay, In, Hold, Out, Shadows, Loop (for a steady light use Brightness instead of Peak)
function Kit.light(parent: Instance, s): PointLight
	local l = Instance.new("PointLight")
	l.Name = s.Name or "Light"
	l.Color = toColor(s.Color or Color3.new(1, 1, 1))
	l.Range = s.Range or 16
	l.Shadows = s.Shadows == true
	l.Brightness = s.Brightness or 0
	l.Enabled = true
	if s.Peak then l:SetAttribute("Peak", s.Peak) end
	l:SetAttribute("In", s.In or 0.03)
	l:SetAttribute("Hold", s.Hold or 0)
	l:SetAttribute("Out", s.Out or 0.25)
	cueAttrs(l, s)
	l.Parent = parent
	return l
end

----------------------------------------------------------------------------------------------------
-- mesh elements (MeshPart + Decal layers; shown, scaled, spun, scrolled and faded by the cue player)
----------------------------------------------------------------------------------------------------

Kit.meshFolder = nil -- Folder with the MeshPart templates; default: <VFXKit's parent>.Meshes

local function vec3(v, default: Vector3?): Vector3
	if typeof(v) == "Vector3" then return v end
	if type(v) == "number" then return Vector3.new(v, v, v) end
	if type(v) == "table" then return Vector3.new(v[1], v[2], v[3]) end
	return default or Vector3.one
end

local function vec2(v, default: Vector2?): Vector2
	if typeof(v) == "Vector2" then return v end
	if type(v) == "number" then return Vector2.new(v, v) end
	if type(v) == "table" then return Vector2.new(v[1], v[2]) end
	return default or Vector2.zero
end

-- size a mesh to `scale` studs per mesh unit and keep its pivot on the mesh's own origin
local function applyMeshScale(part: BasePart, unit: Vector3, unitPivot: CFrame, scale: Vector3)
	part.Size = Vector3.new(math.max(unit.X * scale.X, 0.001), math.max(unit.Y * scale.Y, 0.001), math.max(unit.Z * scale.Z, 0.001))
	part.PivotOffset = CFrame.new(unitPivot.Position * scale) * unitPivot.Rotation
end

-- Model with an invisible PrimaryPart at cf: the recommended root of an effect that has more than one part
function Kit.root(name: string, cf: CFrame?): Model
	local m = Instance.new("Model")
	m.Name = name
	local p = Kit.carrier(m, "Root", cf or CFrame.identity, Vector3.new(0.2, 0.2, 0.2))
	m.PrimaryPart = p
	return m
end

--[[ A mesh element.  name = a MeshPart in the mesh folder (ring_flat, crescent_flat, sphere, ...) or pass a BasePart
	in s.Template.  The part is created hidden; Kit.play / Kit.loop show and animate it from these keys:
		Scale      studs per mesh unit, number | Vector3 (kit meshes have radius / half-length 1)
		CFrame     where the mesh origin goes (world space at build time; the element then follows the effect root)
		Material   "Neon" (default) | "SmoothPlastic" | "ForceField" | "Glass" ...
		Color      part colour;  Alpha = part transparency while shown (default 1: only the Decal layers show)
		Delay, Duration (seconds visible, default 0.3), FadeIn, FadeOut (seconds; a Loop element uses them at start / stop)
		Scale0, Scale1   multipliers of Scale at the start and the end (number | Vector3, default 1), Ease (key of Kit.ease:
		           "outCubic" (default), "outQuint", "inCubic", "inOutSine", "pop"; the list and its numbers are at Kit.ease)
		Spin       Vector3 degrees / second around the element's own axes;  Drift  Vector3 studs / second, own axes
		SpinEase   a Kit.ease key ("outCubic", "outQuint", ...): the same total turn (Spin x Duration) is eased over
		           the life instead of running at a constant rate (a cut that whips round and settles); not for loops
		Gravity    number, studs / second^2 pulling the element down in world space (debris arcs: Drift up and out + Gravity)
		Pulse      { amplitude, hz } size pulse (for Loop elements)
		FadeOut lies inside Duration (the last FadeOut seconds); a Loop element fades when it is stopped.
		Tier, Role, Loop
		Playback speed: every key above runs on the element's own clock = real time x the `speed` of the Kit.play /
		Kit.spawn / Kit.loop call that showed it, so Drift, Spin, Gravity, the Scale ease and the fades describe the same
		path at 0.25x as at 1x (self-test: "gravity ... at speed 0.25").  The speed is NOT inherited from anywhere else:
		a stage loop started as Kit.loop(inst, { quality = q }) inside a slowed sequence runs at real speed, and its
		falling element lands four times too early on a 0.25x review pass (seen in the blind trial; the sequence and
		projectile starter templates of 1.0.0 started their loops this way, fixed in 1.1.0).  Pass the cast's speed to
		every Kit.loop and Kit.spawn of a staged effect.  An element that must land on a cue of the cast clock whatever
		happened before (a late start, a compressed lead-up) is better driven from that clock by your module (PivotTo
		per frame on the loop's root) than by Gravity.
	Which mesh (26 templates, references/mesh-vfx.md section 5; sheets assets/meshes/_sheets):
		quad            flat 2 x 2 rectangle for a rectangular picture (a ground lane, a decal mark); pivot at its centre
		wave_blade      a fin for a ground wave that must read from the side; pivot at the tail, U runs tail to tip
		arch_ribbon     a rib standing on the ground (a gate, a fire arch); pivot on the ground between its feet
		crescent_shell  a crescent with a raised inner edge: use it when the camera may sit in the cut plane, where
		                crescent_flat / crescent_wide turn into a line
		disc_planar     square drawings through Kit.decal;  ring_flat, ring_band, dome, tube: strips through Kit.surface ]]
function Kit.mesh(parent: Instance, name: string, s): BasePart
	s = s or {}
	local template = s.Template
	if not template then
		local folder = Kit.meshFolder or (script.Parent and script.Parent:FindFirstChild("Meshes"))
		template = folder and folder:FindFirstChild(name)
		if not template then
			error("VFXKit: mesh '" .. tostring(name) .. "' not found in " .. (folder and folder:GetFullName() or "<VFXKit parent>.Meshes"))
		end
	end
	local p = template:Clone()
	p.Name = s.Name or name
	p.Anchored = true
	p.CanCollide, p.CanQuery, p.CanTouch = false, false, false
	p.CastShadow = false
	p.Massless = true
	p.Material = Enum.Material[s.Material or "Neon"]
	p.Color = toColor(s.Color or Color3.new(1, 1, 1))
	local unit = template:GetAttribute("UnitSize") or template.Size
	local unitPivot = template:GetAttribute("UnitPivot") or template.PivotOffset
	local scale = vec3(s.Scale)
	p:SetAttribute("MeshFx", true)
	p:SetAttribute("UnitSize", unit)
	p:SetAttribute("UnitPivot", unitPivot)
	p:SetAttribute("Scale", scale)
	p:SetAttribute("Alpha", s.Alpha or 1)
	p:SetAttribute("EmitDuration", s.Duration or 0.3)
	if s.Delay ~= nil then p:SetAttribute("EmitDelay", s.Delay) end
	if s.FadeIn then p:SetAttribute("FadeIn", s.FadeIn) end
	if s.FadeOut then p:SetAttribute("FadeOut", s.FadeOut) end
	if s.Scale0 ~= nil then p:SetAttribute("Scale0", vec3(s.Scale0)) end
	if s.Scale1 ~= nil then p:SetAttribute("Scale1", vec3(s.Scale1)) end
	if s.Ease then p:SetAttribute("Ease", s.Ease) end
	if s.Spin then p:SetAttribute("Spin", vec3(s.Spin)) end
	if s.SpinEase then p:SetAttribute("SpinEase", s.SpinEase) end
	if s.Drift then p:SetAttribute("Drift", vec3(s.Drift)) end
	if s.Gravity then p:SetAttribute("Gravity", s.Gravity) end
	if s.Pulse then
		p:SetAttribute("PulseAmp", s.Pulse[1])
		p:SetAttribute("PulseHz", s.Pulse[2])
	end
	if s.Tier ~= nil then p:SetAttribute("Tier", s.Tier) end
	if s.Role ~= nil then p:SetAttribute("Role", s.Role) end
	if s.Loop then p:SetAttribute("Loop", true) end
	if s.Outro then p:SetAttribute("Outro", true) end
	applyMeshScale(p, unit, unitPivot, scale)
	p:PivotTo(s.CFrame or CFrame.identity)
	p.Transparency = 1 -- hidden until played
	p.Parent = parent
	return p
end

--[[ A texture layer on a mesh element (a Decal: blends with alpha, can glow, slide and stack with ZIndex).

	A Decal IGNORES THE MESH UVs.  It is projected flat through one face of the part's bounding box, and it shows only on
	the triangles that look toward that face (tested 2026-12-04, testing/mesh-technique-tests.md).  So:
	  - on a flat mesh (ring_flat, disc, disc_planar, crescent_flat, crescent_wide) the mesh is a cut-out mask: the
	    picture is stretched over the bounding rectangle and clipped by the mesh outline.  Use square drawings made for
	    that footprint (rings, circles, a crescent drawn where the mesh is).  A strip texture does NOT wrap around a ring
	    or run along an arc: it shows as straight stripes.  For that use Kit.surface.
	  - on a curved mesh (dome, sphere, tube, cone_swirl, ring_band, spike) one face covers only part of the surface.
	    Faces = "All" puts the layer on all six faces (a box projection, with stretching where the surface turns).
	    Kit.surface is usually the better tool there.

		Texture    asset id;  Color (tint);  Alpha = decal transparency while shown (default 0);  ZIndex (higher = on top)
		Emissive   strength of the glow (0 = none; 5..20 reads as light and feeds Bloom);  EmissiveTint
		Mask       emissive mask texture (default: the same texture).  Give a coloured picture a GREY mask (white where
		           it should glow) and put the colour in EmissiveTint: a saturated colour map used as its own mask
		           barely glowed (observed 2026-12-05).  White-plus-alpha textures are fine as their own mask.
		Faces      "Top" (default) | "All" | { "Top", "Front", ... }: which faces of the part carry the layer
		           On a Part's Top face the top of the picture pointed to +Z of the part (observed 2026-12-05 on plain
		           Parts passed as Template; check with an asymmetric picture before lining a drawing up with a lane).
		Repeat     Vector2 | {u, v}: how many times the picture repeats across the face (sets UVScale = 1 / Repeat)
		UVScale    Vector2 | {u, v}: SIZE of one tile, as the engine defines it (3 = the picture three times larger,
		           1/3 = three repeats); a negative value draws nothing.  Prefer Repeat.
		UVOffset;  Scroll  Vector2 | {u, v} UV units per second (slides the flat projection; it does not flow along the mesh)
	Returns the Decal (with several faces: the first one; the others are named the same). ]]
function Kit.decal(part: BasePart, s): Decal
	local faces = s.Faces
	if faces == "All" then
		faces = { "Top", "Bottom", "Front", "Back", "Left", "Right" }
	elseif type(faces) == "string" then
		faces = { faces }
	end
	if faces and #faces > 1 then
		local first
		for _, face in ipairs(faces) do
			local one = table.clone(s)
			one.Faces = face
			local d = Kit.decal(part, one)
			first = first or d
		end
		return first
	end
	local d = Instance.new("Decal")
	d.Name = s.Name or "Layer"
	d.Face = Enum.NormalId[(faces and faces[1]) or "Top"]
	d.Texture = Kit.tex(s.Texture)
	d.Color3 = toColor(s.Color or Color3.new(1, 1, 1))
	d.ZIndex = s.ZIndex or 1
	if s.Repeat then
		local r = vec2(s.Repeat, Vector2.one)
		d.UVScale = Vector2.new(1 / math.max(r.X, 1e-3), 1 / math.max(r.Y, 1e-3))
	elseif s.UVScale then
		d.UVScale = vec2(s.UVScale, Vector2.one)
	end
	if s.UVOffset then d.UVOffset = vec2(s.UVOffset) end
	if s.Emissive and s.Emissive > 0 then
		d.EmissiveMaskContent = Content.fromUri(Kit.tex(s.Mask or s.Texture))
		d.EmissiveStrength = s.Emissive
		d.EmissiveTint = toColor(s.EmissiveTint or s.Color or Color3.new(1, 1, 1))
	end
	d:SetAttribute("Alpha", s.Alpha or 0)
	if s.Scroll then
		local sc = vec2(s.Scroll)
		d:SetAttribute("ScrollU", sc.X)
		d:SetAttribute("ScrollV", sc.Y)
	end
	d.Transparency = 1 -- hidden until the mesh element is played
	d.Parent = part
	return d
end

--[[ A texture on a mesh element that FOLLOWS THE MESH UVs (a SurfaceAppearance): a strip around a ring_flat or
	ring_band, along a crescent, up a dome or a tube.  One per mesh element; do not mix it with Kit.decal layers.

		Texture    colour map with alpha (strip textures: U runs along the mesh, V across it; see references/mesh-vfx.md)
		Color      tint (white = the texture's own colours)
		Emissive   glow strength (0 = none);  EmissiveTint;  Mask (default: the same texture)
		           PASS A GREY MASK for a coloured map (white where it glows) and set EmissiveTint to the colour: with the
		           colour map as its own mask a vivid green wave stayed dark (observed 2026-12-05; a grey mask plus a
		           green tint fixed it).
		Alpha      part transparency while shown (default 0)
		Roughness  roughness map (default Kit.WHITE_MAP = fully rough);  false = none.  Without a roughness map the
		           surface mirrors the sky: dark ink reads grey and a pale band appears on the side that faces up.

	Limits to design around:
	  - The maps can only be written in Edit mode.  Build the template in Edit mode (Fx.build) and save the place; clones
	    made at run time keep their maps.  Calling this in a running game raises an error.
	  - It cannot scroll.  Move the pattern by moving the mesh: Spin on a ring = flow around it, Spin on a crescent (its
	    pivot is the centre of its circle) = the cut sweeping along its own arc, Scale0 -> Scale1 = growth.
	  - The surface is lit like a part: in shade it is dark.  Give it Emissive (3 or more) when it stands for light.
	  - It fades through the part's Transparency (FadeIn / FadeOut of Kit.mesh), not per layer.
	  - ContentProvider:PreloadAsync does not fetch the maps of a SurfaceAppearance: use Kit.preload, or the first
	    play shows a flat untextured surface.
	Tested 2026-12-04: UV following on ring_flat / crescent_flat / dome, tint, fade and glow. ]]
Kit.WHITE_MAP = "rbxassetid://139320481213641" -- 16 x 16 opaque white
function Kit.surface(part: BasePart, s): SurfaceAppearance
	local sa = Instance.new("SurfaceAppearance")
	sa.Name = s.Name or "Surface"
	local ok, err = pcall(function()
		sa.ColorMap = Kit.tex(s.Texture)
		sa.AlphaMode = Enum.AlphaMode.Transparency
		if s.Emissive and s.Emissive > 0 then
			sa.EmissiveMaskContent = Content.fromUri(Kit.tex(s.Mask or s.Texture))
			sa.EmissiveStrength = s.Emissive
			sa.EmissiveTint = toColor(s.EmissiveTint or s.Color or Color3.new(1, 1, 1))
		end
		if s.Roughness ~= false then sa.RoughnessMap = Kit.tex(s.Roughness or Kit.WHITE_MAP) end
	end)
	if not ok then
		sa:Destroy()
		error("VFXKit.surface: a SurfaceAppearance can only be authored in Edit mode. Build the template there (Fx.build) and save the place. " .. tostring(err))
	end
	sa.Color = toColor(s.Color or Color3.new(1, 1, 1))
	part.Material = Enum.Material.SmoothPlastic
	part.Color = Color3.new(1, 1, 1)
	part:SetAttribute("Alpha", s.Alpha or 0)
	-- the maps cannot be read back in a running game: keep their ids for Kit.preload
	sa:SetAttribute("Map", Kit.tex(s.Texture))
	if s.Emissive and s.Emissive > 0 then sa:SetAttribute("MaskMap", Kit.tex(s.Mask or s.Texture)) end
	if s.Roughness ~= false then sa:SetAttribute("RoughMap", Kit.tex(s.Roughness or Kit.WHITE_MAP)) end
	sa.Parent = part
	return sa
end

--[[ Load every texture of the given effects before their first play: Kit.preload(template, ...) or Kit.preload({ ... }).
	Particle, beam, trail and decal textures and the maps of Kit.surface layers are loaded through temporary Decals,
	because ContentProvider:PreloadAsync on a part does not fetch its SurfaceAppearance maps (explosion demo, 2026-12-04:
	the dome drew as a flat yellow shell on the first play).  Yields until loaded.  Returns the number of textures. ]]
function Kit.preload(...): number
	local roots = { ... }
	if #roots == 1 and type(roots[1]) == "table" then roots = roots[1] end
	local seen, list = {}, {}
	local function add(id)
		if type(id) == "string" and id ~= "" and not seen[id] then
			seen[id] = true
			local d = Instance.new("Decal")
			d.Texture = id
			table.insert(list, d)
		end
	end
	for _, root in ipairs(roots) do
		local all = root:GetDescendants()
		table.insert(all, root)
		for _, d in ipairs(all) do
			if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Decal") or d:IsA("Texture") then
				add(d.Texture)
			elseif d:IsA("SurfaceAppearance") then
				add(d:GetAttribute("Map"))
				add(d:GetAttribute("MaskMap"))
				add(d:GetAttribute("RoughMap"))
				pcall(function() add(d.ColorMap) end)
			end
		end
	end
	if #list > 0 then pcall(function() game:GetService("ContentProvider"):PreloadAsync(list) end) end
	for _, d in ipairs(list) do d:Destroy() end
	return #list
end

----------------------------------------------------------------------------------------------------
-- variants (the VoidStorm <- Love lesson: scale life, frame rate and rate together)
----------------------------------------------------------------------------------------------------

local function mapSeq(seq: NumberSequence, f): NumberSequence
	local kps = {}
	for i, k in ipairs(seq.Keypoints) do
		kps[i] = NumberSequenceKeypoint.new(k.Time, f(k.Value), f(k.Envelope))
	end
	return NumberSequence.new(kps)
end

-- k > 1 = slower / longer.  Keeps the particle population roughly constant.
function Kit.retime(root: Instance, k: number)
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			d.Lifetime = NumberRange.new(d.Lifetime.Min * k, d.Lifetime.Max * k)
			d.FlipbookFramerate = NumberRange.new(d.FlipbookFramerate.Min / k, d.FlipbookFramerate.Max / k)
			d.Rate = d.Rate / k
			d.RotSpeed = NumberRange.new(d.RotSpeed.Min / k, d.RotSpeed.Max / k)
		elseif d:IsA("Trail") then
			d.Lifetime = d.Lifetime * k
		elseif d:IsA("Beam") then
			d.TextureSpeed = d.TextureSpeed / k
		end
		for _, a in ipairs({ "EmitDelay", "EmitDuration", "In", "Hold", "Out", "WidthIn", "WidthOut", "FadeIn", "FadeOut" }) do
			local v = d:GetAttribute(a)
			if type(v) == "number" then d:SetAttribute(a, v * k) end
		end
		for _, a in ipairs({ "Spin", "Drift", "ScrollU", "ScrollV", "PulseHz" }) do
			local v = d:GetAttribute(a)
			if v ~= nil then d:SetAttribute(a, v / k) end
		end
		local g = d:GetAttribute("Gravity")
		if type(g) == "number" then d:SetAttribute("Gravity", g / (k * k)) end -- same arc, played k times slower
	end
	Kit.invalidate(root)
end

-- uniform size change of the particles, their motion and the beams (carrier parts are moved by the caller / ScaleTo)
-- opts.zoffset = true   also multiplies ZOffset (ParticleEmitter, Beam) by k.  ZOffset is a distance in studs toward
--                       the camera; left alone (the default), a layer that sat just in front of a 4-stud body sits
--                       inside the same body at 12 studs, and the draw order between layers changes with the size.
function Kit.rescale(root: Instance, k: number, opts)
	local zoffset = type(opts) == "table" and opts.zoffset == true
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			d.Size = mapSeq(d.Size, function(v) return v * k end)
			d.Speed = NumberRange.new(d.Speed.Min * k, d.Speed.Max * k)
			d.Acceleration = d.Acceleration * k
			if zoffset then d.ZOffset = d.ZOffset * k end
		elseif d:IsA("Beam") then
			d.Width0, d.Width1 = d.Width0 * k, d.Width1 * k
			d.CurveSize0, d.CurveSize1 = d.CurveSize0 * k, d.CurveSize1 * k
			d.TextureLength = d.TextureLength * k
			if zoffset then d.ZOffset = d.ZOffset * k end
		elseif d:IsA("Trail") then
			d.WidthScale = mapSeq(d.WidthScale, function(v) return v * k end)
		elseif d:IsA("PointLight") then
			d.Range = d.Range * k
		elseif d:IsA("Attachment") then
			d.Position = d.Position * k
		elseif d:IsA("BasePart") and d:GetAttribute("MeshFx") then
			local scale = d:GetAttribute("Scale") * k
			d:SetAttribute("Scale", scale)
			if d:GetAttribute("Drift") then d:SetAttribute("Drift", d:GetAttribute("Drift") * k) end
			if d:GetAttribute("Gravity") then d:SetAttribute("Gravity", d:GetAttribute("Gravity") * k) end
			local pivot = d:GetPivot()
			applyMeshScale(d, d:GetAttribute("UnitSize"), d:GetAttribute("UnitPivot"), scale)
			d:PivotTo(pivot)
		end
	end
	Kit.invalidate(root)
end

-- fn(Color3, instance) -> Color3, applied to every colour keypoint
function Kit.retint(root: Instance, fn)
	local function mapCs(seq: ColorSequence, inst)
		local kps = {}
		for i, k in ipairs(seq.Keypoints) do
			kps[i] = ColorSequenceKeypoint.new(k.Time, fn(k.Value, inst))
		end
		return ColorSequence.new(kps)
	end
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") then
			d.Color = mapCs(d.Color, d)
		elseif d:IsA("Light") then
			d.Color = fn(d.Color, d)
		elseif d:IsA("Decal") then
			d.Color3 = fn(d.Color3, d)
			d.EmissiveTint = fn(d.EmissiveTint, d)
		elseif d:IsA("SurfaceAppearance") then
			d.Color = fn(d.Color, d)
			pcall(function() d.EmissiveTint = fn(d.EmissiveTint, d) end)
		elseif d:IsA("BasePart") and d:GetAttribute("MeshFx") and not d:FindFirstChildWhichIsA("SurfaceAppearance") then
			d.Color = fn(d.Color, d) -- a mesh with a SurfaceAppearance stays white: its tint is SurfaceAppearance.Color
		end
	end
end

-- hue rotation helper for Kit.retint: Kit.retint(root, Kit.hueShift(0.6, 0.9, 0.85))
function Kit.hueShift(targetHue: number, satMul: number?, valMul: number?)
	return function(c: Color3)
		local _, s, v = c:ToHSV()
		return Color3.fromHSV(targetHue, math.clamp(s * (satMul or 1), 0, 1), math.clamp(v * (valMul or 1), 0, 1))
	end
end

----------------------------------------------------------------------------------------------------
-- cue player
----------------------------------------------------------------------------------------------------

local function meshItem(root: Instance, d: BasePart)
	local scale = d:GetAttribute("Scale") or Vector3.one
	local unit = d:GetAttribute("UnitSize") or (d.Size / scale)
	local spin = d:GetAttribute("Spin") or Vector3.zero
	local item = {
		inst = d, kind = "mesh",
		delay = d:GetAttribute("EmitDelay") or 0,
		dur = d:GetAttribute("EmitDuration") or 0.3,
		fin = d:GetAttribute("FadeIn") or 0, fout = d:GetAttribute("FadeOut") or 0,
		s0 = d:GetAttribute("Scale0") or Vector3.one, s1 = d:GetAttribute("Scale1") or Vector3.one,
		ease = Kit.ease[d:GetAttribute("Ease") or "outCubic"] or Kit.ease.outCubic,
		spin = Vector3.new(math.rad(spin.X), math.rad(spin.Y), math.rad(spin.Z)),
		spinEase = Kit.ease[d:GetAttribute("SpinEase") or ""],
		drift = d:GetAttribute("Drift") or Vector3.zero,
		gravity = d:GetAttribute("Gravity") or 0,
		alpha = d:GetAttribute("Alpha") or 1,
		pulseAmp = d:GetAttribute("PulseAmp") or 0, pulseHz = d:GetAttribute("PulseHz") or 1,
		unit = unit, unitPivot = d:GetAttribute("UnitPivot") or d.PivotOffset, scale = scale,
		decals = {},
	}
	for _, c in ipairs(d:GetChildren()) do
		if c:IsA("Decal") then
			local su, sv = c:GetAttribute("ScrollU") or 0, c:GetAttribute("ScrollV") or 0
			table.insert(item.decals, {
				inst = c, alpha = c:GetAttribute("Alpha") or 0, uv0 = c.UVOffset,
				scroll = (su ~= 0 or sv ~= 0) and Vector2.new(su, sv) or nil,
			})
		end
	end
	-- the element follows the effect root: remember where it sits relative to the root's pivot
	if root ~= d and root:IsA("PVInstance") then
		item.root = root
		item.rel = root:GetPivot():ToObjectSpace(d:GetPivot())
	end
	item.ends = item.delay + item.dur
	return item
end

local function buildPlan(root: Instance)
	local plan = { items = {}, loops = {}, outros = {}, duration = 0, tail = 0, span = 0 }
	local list = root:GetDescendants()
	table.insert(list, 1, root)
	-- a Model without a PrimaryPart has a pivot that follows its bounding box: pin it so mesh elements can rely on it
	if root:IsA("Model") and not root.PrimaryPart then root.WorldPivot = root:GetPivot() end
	for _, d in ipairs(list) do
		local item
		if d:IsA("BasePart") and d:GetAttribute("MeshFx") then
			item = meshItem(root, d)
		elseif d:IsA("ParticleEmitter") then
			local life = d.Lifetime.Max / math.max(d.TimeScale, 0.01)
			item = {
				inst = d, kind = "emitter",
				delay = d:GetAttribute("EmitDelay") or 0,
				dur = d:GetAttribute("EmitDuration") or 0,
				count = d:GetAttribute("EmitCount") or 1,
				rate = d.Rate, life = life,
			}
			item.ends = item.delay + item.dur + life
		elseif d:IsA("Beam") or d:IsA("Trail") then
			if d:GetAttribute("Loop") or d:GetAttribute("EmitDuration") ~= nil or d:GetAttribute("EmitDelay") ~= nil then
				item = {
					inst = d, kind = d:IsA("Beam") and "beam" or "trail",
					delay = d:GetAttribute("EmitDelay") or 0,
					dur = d:GetAttribute("EmitDuration") or 0.1,
					win = d:GetAttribute("WidthIn") or 0, wout = d:GetAttribute("WidthOut") or 0,
				}
				if d:IsA("Beam") then
					item.w0, item.w1 = d.Width0, d.Width1
				else
					item.life = d.Lifetime
				end
				item.ends = item.delay + item.dur + (item.life or 0)
			end
		elseif d:IsA("Light") then
			if d:GetAttribute("Peak") ~= nil or d:GetAttribute("Loop") then
				item = {
					inst = d, kind = "light", delay = d:GetAttribute("EmitDelay") or 0,
					peak = d:GetAttribute("Peak") or d.Brightness,
					tin = d:GetAttribute("In") or 0.03, hold = d:GetAttribute("Hold") or 0, tout = d:GetAttribute("Out") or 0.25,
				}
				item.ends = item.delay + item.tin + item.hold + item.tout
			end
		elseif d:IsA("Sound") then
			if d:GetAttribute("EmitDelay") ~= nil then
				item = { inst = d, kind = "sound", delay = d:GetAttribute("EmitDelay") or 0 }
				item.ends = item.delay
			end
		end
		if item then
			item.tier = d:GetAttribute("Tier") or 1
			if d:GetAttribute("Loop") then
				item.loop = true
				table.insert(plan.loops, item)
				plan.tail = math.max(plan.tail, item.life or item.tout or item.fout or item.wout or 0)
			elseif d:GetAttribute("Outro") then
				table.insert(plan.outros, item)
				plan.tail = math.max(plan.tail, item.ends)
			else
				table.insert(plan.items, item)
				plan.duration = math.max(plan.duration, item.ends)
				plan.span = math.max(plan.span, item.ends - item.delay) -- longest single layer, start to last particle
			end
		end
	end
	table.sort(plan.items, function(a, b) return a.delay < b.delay end)
	return plan
end

function Kit.plan(root: Instance)
	local p = Kit._plans[root]
	if not p then
		p = buildPlan(root)
		Kit._plans[root] = p
	end
	return p
end

-- call after editing an effect that has already been played (plans are cached per root)
function Kit.invalidate(root: Instance)
	Kit._plans[root] = nil
end

-- authored length of the one-shot part of an effect (last delay + duration + longest lifetime)
function Kit.duration(root: Instance): number
	return Kit.plan(root).duration
end

-- every active mesh element is stepped by one connection (RenderStepped on a client, so it stays glued to a root
-- that was moved in the previous Heartbeat; Heartbeat on the server)
local meshState = { list = {}, conn = nil }

local function meshRest(m)
	local it = m.it
	local part = it.inst
	part.Transparency = 1
	for _, d in ipairs(it.decals) do
		d.inst.Transparency = 1
		if d.scroll then d.inst.UVOffset = d.uv0 end
	end
	-- back to the authored pose so the next play (or a pooled reuse) starts clean
	applyMeshScale(part, it.unit, it.unitPivot, it.scale)
	local base = m.static or (it.root and it.root:GetPivot() * it.rel)
	if base then part:PivotTo(base) end
end

local function meshStepOne(m, now: number): boolean
	local it = m.it
	local part = it.inst
	if m.dead or not part:IsDescendantOf(game) then
		meshRest(m)
		return false
	end
	if m.holdUntil then -- Kit.hitStop: this element's clock runs at holdSlow until holdUntil
		if now >= m.holdUntil then
			local lost = (m.holdUntil - m.holdFrom) * (1 - m.holdSlow)
			m.t0 += lost
			if m.stopAt then m.stopAt += lost end
			m.holdUntil = nil
		else
			now = m.holdFrom + (now - m.holdFrom) * m.holdSlow
		end
	end
	local t = (now - m.t0) * m.speed
	local dur = it.dur
	local u = dur > 0 and math.clamp(t / dur, 0, 1) or 1
	local k = it.s0:Lerp(it.s1, it.ease(u))
	if it.pulseAmp ~= 0 then k *= 1 + it.pulseAmp * math.sin(t * it.pulseHz * 2 * math.pi) end
	-- A property is written only when its value changed since the last frame (a held scale, a resting pose, a steady
	-- fade): with many elements alive the property writes are the cost, not the arithmetic.
	local resized = k ~= m.k
	if resized then
		m.k = k
		applyMeshScale(part, it.unit, it.unitPivot, it.scale * k)
	end
	local base = m.static or (it.root:GetPivot() * it.rel)
	-- SpinEase: the same total turn (Spin x Duration), eased over the life instead of at a constant rate
	local sp = (it.spinEase and dur > 0 and not it.loop) and it.spin * (dur * it.spinEase(u)) or it.spin * t
	local cf = base * CFrame.new(it.drift * t) * CFrame.Angles(sp.X, sp.Y, sp.Z)
	if it.gravity ~= 0 then cf += Vector3.new(0, -0.5 * it.gravity * t * t, 0) end
	if resized or cf ~= m.cf then -- a new size moves the pivot offset, so the pose is written again
		m.cf = cf
		part:PivotTo(cf)
	end
	local f = 1
	if it.fin > 0 then f = math.min(f, t / it.fin) end
	if m.stopAt then
		f = math.min(f, m.stopF * (1 - (now - m.stopAt) * m.speed / math.max(it.fout, 0.001)))
	elseif not it.loop and it.fout > 0 then
		f = math.min(f, (dur - t) / it.fout)
	end
	f = math.clamp(f, 0, 1)
	m.f = f
	local faded = f ~= m.fw
	if faded then
		m.fw = f
		part.Transparency = 1 - (1 - it.alpha) * f
	end
	for _, d in ipairs(it.decals) do
		if faded then d.inst.Transparency = 1 - (1 - d.alpha) * f end
		if d.scroll then d.inst.UVOffset = d.uv0 + d.scroll * t end
	end
	if (not it.loop and t >= dur) or (m.stopAt and f <= 0) then
		meshRest(m)
		return false
	end
	return true
end

local function meshStep()
	local now = os.clock()
	local list = meshState.list
	for i = #list, 1, -1 do
		if not meshStepOne(list[i], now) then table.remove(list, i) end
	end
	if #list == 0 and meshState.conn then
		meshState.conn:Disconnect()
		meshState.conn = nil
	end
end

local function meshStart(it, speed: number)
	local list = meshState.list
	for i = #list, 1, -1 do -- replayed before it finished: restart it
		if list[i].it == it then
			meshRest(list[i])
			table.remove(list, i)
		end
	end
	local m = { it = it, t0 = os.clock(), speed = speed, f = 0 }
	if not it.root then m.static = it.inst:GetPivot() end
	if meshStepOne(m, m.t0) then
		table.insert(list, m)
		if not meshState.conn then
			local signal = RunService:IsClient() and RunService.RenderStepped or RunService.Heartbeat
			meshState.conn = signal:Connect(meshStep)
		end
	end
end

local function meshStop(it, hard: boolean)
	for _, m in ipairs(meshState.list) do
		if m.it == it then
			if hard or it.fout <= 0 then
				m.dead = true
			elseif not m.stopAt then
				m.stopAt = os.clock()
				m.stopF = m.f
			end
		end
	end
end

-- number of mesh elements being animated right now (for cleanup checks)
function Kit.activeMeshes(): number
	return #meshState.list
end

local function fireItem(h, it, scale: number, speed: number)
	local inst = it.inst
	if it.kind == "mesh" then
		meshStart(it, speed)
	elseif it.kind == "emitter" then
		if it.dur > 0 then
			inst.Rate = it.rate * scale
			inst.Enabled = true
			table.insert(h.threads, task.delay(it.dur / speed, function()
				inst.Enabled = false
				inst.Rate = it.rate
			end))
		else
			inst:Emit(math.max(1, math.floor(it.count * scale + 0.5)))
		end
	elseif it.kind == "beam" then
		if it.win > 0 then
			inst.Width0, inst.Width1 = 0, 0
			TweenService:Create(inst, TweenInfo.new(it.win / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Width0 = it.w0, Width1 = it.w1 }):Play()
		end
		inst.Enabled = true
		table.insert(h.threads, task.delay(math.max(0, it.dur - it.wout) / speed, function()
			if it.wout > 0 then
				local tw = TweenService:Create(inst, TweenInfo.new(it.wout / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Width0 = 0, Width1 = 0 })
				tw:Play()
				tw.Completed:Wait()
			end
			inst.Enabled = false
			inst.Width0, inst.Width1 = it.w0, it.w1
		end))
	elseif it.kind == "trail" then
		inst.Enabled = true
		table.insert(h.threads, task.delay(it.dur / speed, function() inst.Enabled = false end))
	elseif it.kind == "light" then
		inst.Brightness = 0
		local up = TweenService:Create(inst, TweenInfo.new(math.max(it.tin, 0.001) / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = it.peak })
		up:Play()
		table.insert(h.threads, task.delay((it.tin + it.hold) / speed, function()
			TweenService:Create(inst, TweenInfo.new(math.max(it.tout, 0.001) / speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = 0 }):Play()
		end))
	elseif it.kind == "sound" then
		inst:Play()
	end
end

local function stopItem(it, hard: boolean)
	local inst = it.inst
	if it.kind == "mesh" then
		meshStop(it, hard)
	elseif it.kind == "emitter" then
		inst.Enabled = false
		inst.Rate = it.rate
		if hard then inst:Clear() end
	elseif it.kind == "beam" then
		if it.loopTween then it.loopTween:Cancel() it.loopTween = nil end -- a width fade-out of Kit.loop still running
		inst.Enabled = false
		inst.Width0, inst.Width1 = it.w0, it.w1
	elseif it.kind == "trail" then
		inst.Enabled = false
		if hard then inst:Clear() end
	elseif it.kind == "light" then
		inst.Brightness = 0
	elseif it.kind == "sound" then
		if hard then inst:Stop() end
	end
end

--[[ Fire every non-loop cue under root once.
	opts.scale    extra EmitCount / Rate multiplier (default 1)
	opts.quality  1..3 (default Kit.quality)
	opts.speed    time scale of the schedule; values <= 1 also slow the particles (slow-motion review)
	opts.onDone   called once after the authored duration
	returns handle { duration, done, Cancel(self, hard) } ]]
function Kit.play(root: Instance, opts)
	opts = opts or {}
	local speed = opts.speed or 1
	local q = math.clamp(opts.quality or Kit.quality, 1, 3)
	local scale = (opts.scale or 1) * Kit.tierScale[q]
	local plan = Kit.plan(root)
	local h = { threads = {}, cancelled = false, done = false, duration = plan.duration / speed, root = root }
	if speed < 1 then
		for _, it in ipairs(plan.items) do
			if it.kind == "emitter" then
				it.ts = it.ts or it.inst.TimeScale
				it.inst.TimeScale = math.clamp(it.ts * speed, 0, 1)
			elseif it.kind == "beam" then
				it.tsp = it.tsp or it.inst.TextureSpeed
				it.inst.TextureSpeed = it.tsp * speed
			end
		end
		h.duration = plan.duration / speed
	end
	local items = plan.items
	local i = 1
	while i <= #items do
		local d = items[i].delay
		local j = i
		while j < #items and items[j + 1].delay == d do j += 1 end
		local a, b = i, j
		local function fire()
			if h.cancelled then return end
			for k = a, b do
				local it = items[k]
				if it.tier <= q then fireItem(h, it, scale, speed) end
			end
		end
		if d <= 0 then fire() else table.insert(h.threads, task.delay(d / speed, fire)) end
		i = j + 1
	end
	table.insert(h.threads, task.delay(h.duration + 0.05, function()
		h.done = true
		if speed < 1 then
			for _, it in ipairs(plan.items) do
				if it.ts then it.inst.TimeScale = it.ts end
				if it.tsp then it.inst.TextureSpeed = it.tsp end
			end
		end
		if opts.onDone then opts.onDone(h) end
	end))
	function h.Cancel(self, hard: boolean?)
		if self.cancelled or self.done then return end
		self.cancelled = true
		for _, th in ipairs(self.threads) do
			pcall(task.cancel, th)
		end
		for _, it in ipairs(plan.items) do
			stopItem(it, hard == true)
			if it.ts then it.inst.TimeScale = it.ts end
			if it.tsp then it.inst.TextureSpeed = it.tsp end
		end
	end
	return h
end

----------------------------------------------------------------------------------------------------
-- pooled spawning
----------------------------------------------------------------------------------------------------

function Kit.container(): Instance
	local f = workspace:FindFirstChild("VFXKit_Live")
	if not f then
		f = Instance.new("Folder")
		f.Name = "VFXKit_Live"
		f.Parent = workspace
	end
	return f
end

local function take(template: Instance): Instance
	local pool = Kit._pools[template]
	if pool and #pool > 0 then return table.remove(pool) end
	return template:Clone()
end

local function give(template: Instance, inst: Instance)
	inst.Parent = nil
	local pool = Kit._pools[template]
	if not pool then
		pool = {}
		Kit._pools[template] = pool
	end
	if #pool < Kit.poolMax then table.insert(pool, inst) else inst:Destroy() end
end

function Kit.prewarm(template: Instance, n: number)
	local made = {}
	for i = 1, n do made[i] = take(template) end
	for _, inst in ipairs(made) do
		Kit.plan(inst)
		give(template, inst)
	end
end

local function place(inst: Instance, cf: CFrame)
	if inst:IsA("PVInstance") then
		inst:PivotTo(cf)
	elseif inst:IsA("Attachment") then
		inst.WorldCFrame = cf
	end
end

--[[ Make an effect instance follow a part: every carrier part under it is welded to `to` where it stands now (place the
	instance first).  Mesh elements are not welded: they follow the root's pivot on their own every frame.
	Returns a function that removes the welds and anchors the carriers again; it also runs by itself when `to` is
	destroyed, so the carriers never fall out of the world.
	Kit.spawn does this for a one-shot with opts.weldTo; call it yourself for a Kit.loop effect worn by a character:
		inst:PivotTo(hrp.CFrame);  local unweld = Kit.weld(inst, hrp);  local h = Kit.loop(inst)  ...  h:Stop();  unweld() ]]
function Kit.weld(inst: Instance, to: BasePart)
	local welds, parts = {}, {}
	local list = inst:GetDescendants()
	table.insert(list, 1, inst)
	for _, d in ipairs(list) do
		if d:IsA("BasePart") and not d:GetAttribute("MeshFx") then
			local w = Instance.new("WeldConstraint")
			w.Name = "VFXKitWeld"
			w.Part0, w.Part1 = to, d
			w.Parent = d
			d.Anchored = false
			table.insert(welds, w)
			table.insert(parts, d)
		end
	end
	local conn
	local released = false
	local function unweld()
		if released then return end
		released = true
		if conn then conn:Disconnect() end
		for _, p in ipairs(parts) do p.Anchored = true end
		for _, w in ipairs(welds) do w:Destroy() end
	end
	conn = to.Destroying:Connect(unweld)
	return unweld
end

--[[ Clone (or reuse) template, put it at cf, play it, return it to the pool when it has finished.
	opts.parent     where the clone lives (default workspace.VFXKit_Live)
	opts.weldTo     BasePart: the effect follows it (every carrier part is welded, see Kit.weld)
	opts.scale / quality / speed / onDone as in Kit.play
	returns handle { instance, duration, Cancel(self, hard) } ]]
function Kit.spawn(template: Instance, cf: CFrame, opts)
	opts = opts or {}
	local inst = take(template)
	local parent = opts.parent or Kit.container()
	if inst:IsA("Attachment") and not opts.parent then parent = workspace.Terrain end
	inst.Parent = parent
	place(inst, cf)
	local unweld
	if opts.weldTo and not inst:IsA("Attachment") then unweld = Kit.weld(inst, opts.weldTo) end
	local outer = { instance = inst, cancelled = false, duration = Kit.duration(inst) / (opts.speed or 1) }
	local t0 = os.clock()
	local finished = false
	local softWait
	local function finish()
		if finished then return end
		finished = true
		if unweld then unweld() end
		give(template, inst)
		if opts.onDone then opts.onDone(outer) end
	end
	outer.inner = Kit.play(inst, { scale = opts.scale, quality = opts.quality, speed = opts.speed, onDone = finish })
	-- Cancel()      stops the cues; particles that are alive finish, then the clone goes back to the pool (after the
	--               longest single layer or the rest of the effect, whichever is shorter)
	-- Cancel(true)  the clone is back in the pool when the call returns (also after an earlier soft cancel)
	function outer.Cancel(self, hard: boolean?)
		if finished then return end
		if not self.cancelled then
			self.cancelled = true
			if self.inner and not self.inner.done then self.inner:Cancel(hard) end
			if not hard then
				local left = math.max(0, outer.duration - (os.clock() - t0))
				local tail = Kit.plan(inst).span / math.min(opts.speed or 1, 1)
				softWait = task.delay(math.min(left, tail) + 0.05, finish)
			end
		end
		if hard then
			if softWait then pcall(task.cancel, softWait) end
			finish()
		end
	end
	return outer
end

----------------------------------------------------------------------------------------------------
-- persistent effects
----------------------------------------------------------------------------------------------------

--[[ Start the Loop layers of root (and fire its one-shot cues as the intro).
	opts.quality 1..3, opts.scale (rate multiplier), opts.intro = false (skip the one-shot cues)
	opts.speed   below 1 = slow-motion review: intro, loop particles (TimeScale), beam scroll, mesh elements, fades and
	             the outro all run at that speed.  Leave it at 1 in a game.  A loop knows no speed but this one: a
	             stage loop of a slowed sequence that is started without it runs at real speed (see Kit.mesh,
	             "Playback speed").
	             Above 1 (1.1.0 pass 2b) the SCHEDULE runs that much faster, as in Kit.play: the Delay of loop layers,
	             the intro, light and beam fades, the outro cues and the wait before onDone (tail / speed).  Particles,
	             beam scroll and mesh elements stay at real speed (TimeScale cannot exceed 1), so what is still alive
	             when onDone fires is cut: a fast-forward for tests of a long cast, not a look to judge.  Before
	             pass 2b values above 1 were played at 1 and a soft-stopped loop held a fast-forwarded cast for its
	             whole real tail.
	A Loop layer with a Delay starts that long after the call (a staged startup: seal first, body next, crown last).
	handle:Stop() disables the loop layers, fires the Outro layers and calls opts.onDone when the last particle is gone.
	handle:Stop(true) removes everything immediately; called during the outro it ends the outro at once.
	opts.onDone is called exactly once. ]]
function Kit.loop(root: Instance, opts)
	opts = opts or {}
	local q = math.clamp(opts.quality or Kit.quality, 1, 3)
	local scale = (opts.scale or 1) * Kit.tierScale[q]
	local rate = math.max(opts.speed or 1, 0.01)   -- schedule: delays, fades, outro cues, the wait before onDone
	local speed = math.min(rate, 1)                -- particles, beam scroll, mesh elements: never faster than real time
	local plan = Kit.plan(root)
	local h = { stopped = false, root = root, threads = {} }
	local slowed = {} -- items whose TimeScale / TextureSpeed this loop changed
	local function slow(it)
		if speed >= 1 then return end
		if it.kind == "emitter" then
			it.ts = it.ts or it.inst.TimeScale
			it.inst.TimeScale = math.clamp(it.ts * speed, 0, 1)
			table.insert(slowed, it)
		elseif it.kind == "beam" then
			it.tsp = it.tsp or it.inst.TextureSpeed
			it.inst.TextureSpeed = it.tsp * speed
			table.insert(slowed, it)
		end
	end
	local function unslow()
		for _, it in ipairs(slowed) do
			if it.kind == "emitter" and it.ts then it.inst.TimeScale = it.ts end
			if it.kind == "beam" and it.tsp then it.inst.TextureSpeed = it.tsp end
		end
		table.clear(slowed)
	end
	if #plan.items > 0 and opts.intro ~= false then h.intro = Kit.play(root, { scale = opts.scale, quality = q, speed = rate }) end
	local starts = {} -- threads of Loop layers that still wait for their Delay
	local function startItem(it)
		local inst = it.inst
		if it.kind == "mesh" then
			meshStart(it, speed)
		elseif it.kind == "emitter" then
			slow(it)
			inst.Rate = it.rate * scale
			inst.Enabled = true
		elseif it.kind == "light" then
			TweenService:Create(inst, TweenInfo.new(it.tin / rate), { Brightness = it.peak }):Play()
		elseif it.kind == "beam" then
			slow(it)
			it.loopToken = (it.loopToken or 0) + 1 -- cancels a width fade-out left over from the previous Stop
			if it.loopTween then it.loopTween:Cancel() it.loopTween = nil end
			if it.win > 0 then
				inst.Width0, inst.Width1 = 0, 0
				TweenService:Create(inst, TweenInfo.new(it.win / rate, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Width0 = it.w0, Width1 = it.w1 }):Play()
			else
				inst.Width0, inst.Width1 = it.w0, it.w1
			end
			inst.Enabled = true
		else
			inst.Enabled = true
		end
	end
	for _, it in ipairs(plan.loops) do
		if it.tier <= q then
			local wait = (it.delay or 0) / rate
			if wait > 0 then
				table.insert(starts, task.delay(wait, function()
					if not h.stopped then startItem(it) end
				end))
			else
				startItem(it)
			end
		end
	end
	local function finish(self)
		if self.done then return end
		self.done = true
		unslow()
		if opts.onDone then opts.onDone(self) end
	end
	function h.Stop(self, hard: boolean?)
		if self.done then return end
		if self.stopped then
			if not hard then return end
			-- a hard stop while the outro plays: end it now
			for _, th in ipairs(self.threads) do pcall(task.cancel, th) end
			table.clear(self.threads)
			if self.intro then self.intro:Cancel(true) end
			for _, it in ipairs(plan.loops) do
				if it.kind == "beam" then it.loopToken = (it.loopToken or 0) + 1 end
				stopItem(it, true)
			end
			for _, it in ipairs(plan.outros) do stopItem(it, true) end
			finish(self)
			return
		end
		self.stopped = true
		for _, th in ipairs(starts) do pcall(task.cancel, th) end
		table.clear(starts)
		if self.intro then self.intro:Cancel(hard) end
		for _, it in ipairs(plan.loops) do
			if it.kind == "light" then
				TweenService:Create(it.inst, TweenInfo.new(hard and 0 or it.tout / rate), { Brightness = 0 }):Play()
			elseif it.kind == "beam" and not hard and it.wout > 0 and it.inst.Enabled then
				-- a looping beam closes its width over WidthOut instead of popping off
				local inst = it.inst
				it.loopToken = (it.loopToken or 0) + 1
				local token = it.loopToken
				local tw = TweenService:Create(inst, TweenInfo.new(it.wout / rate, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Width0 = 0, Width1 = 0 })
				if it.loopTween then it.loopTween:Cancel() end
				it.loopTween = tw
				tw:Play()
				task.delay(it.wout / rate, function()
					if it.loopToken ~= token then return end -- restarted meanwhile
					-- the tween's last step can land a frame after this callback and leave the width at 0: end it first
					tw:Cancel()
					if it.loopTween == tw then it.loopTween = nil end
					inst.Enabled = false
					inst.Width0, inst.Width1 = it.w0, it.w1
				end)
			else
				if it.kind == "beam" then it.loopToken = (it.loopToken or 0) + 1 end
				stopItem(it, hard == true)
			end
		end
		if hard then
			finish(self)
			return
		end
		for _, it in ipairs(plan.outros) do
			if it.tier <= q then
				slow(it)
				table.insert(self.threads, task.delay(it.delay / rate, function() fireItem(self, it, scale, rate) end))
			end
		end
		table.insert(self.threads, task.delay(plan.tail / rate + 0.05, function() finish(self) end))
	end
	return h
end

----------------------------------------------------------------------------------------------------
-- timelines and animation sync
----------------------------------------------------------------------------------------------------

-- local tl = Kit.timeline():at(0, fnA):at(0.47, fnB);  local h = tl:play();  h:Cancel()
function Kit.timeline()
	local tl = { cues = {} }
	function tl.at(self, t: number, fn)
		table.insert(self.cues, { t = t, fn = fn })
		return self
	end
	function tl.play(self, opts)
		local speed = (opts and opts.speed) or 1
		local h = { threads = {}, cancelled = false }
		table.sort(self.cues, function(a, b) return a.t < b.t end)
		for _, c in ipairs(self.cues) do
			if c.t <= 0 then
				table.insert(h.threads, task.spawn(c.fn))
			else
				table.insert(h.threads, task.delay(c.t / speed, c.fn))
			end
		end
		function h.Cancel(me)
			me.cancelled = true
			for _, th in ipairs(me.threads) do pcall(task.cancel, th) end
		end
		return h
	end
	return tl
end

--[[ Fire cues when track.TimePosition passes their time.  Works for animations without markers, survives
	speed changes, hit-stop and looping.  cues = { { t = 0.467, fn = function(lateBy) end }, ... }
	Returns the Heartbeat connection (it disconnects itself when a non-looping track stops). ]]
function Kit.syncToTrack(track: AnimationTrack, cues, opts)
	local fired = {}
	local last = track.TimePosition
	local started = false
	local conn
	conn = RunService.Heartbeat:Connect(function()
		if not track.IsPlaying then
			if started and not (opts and opts.keep) then conn:Disconnect() end
			return
		end
		started = true
		local now = track.TimePosition
		if now < last - 1e-4 then -- wrapped (loop or restart): flush what was left, then start over
			for i, c in ipairs(cues) do
				if not fired[i] and c.t > last then task.spawn(c.fn, 0) end
			end
			table.clear(fired)
		end
		for i, c in ipairs(cues) do
			if not fired[i] and c.t <= now then
				fired[i] = true
				task.spawn(c.fn, now - c.t)
			end
		end
		last = now
	end)
	return conn
end

-- map = { MarkerName = function(param) end }; returns the connections
function Kit.bindMarkers(track: AnimationTrack, map)
	local conns = {}
	for name, fn in pairs(map) do
		table.insert(conns, track:GetMarkerReachedSignal(name):Connect(fn))
	end
	return conns
end

----------------------------------------------------------------------------------------------------
-- feel (client only)
----------------------------------------------------------------------------------------------------

local shakeState = { list = {}, bound = false, lastBase = nil :: CFrame?, lastOut = nil :: CFrame? }

local function shakeEnd()
	-- a camera nobody moved since our last write (a scripted, fixed camera) goes back to where it was
	local cam = workspace.CurrentCamera
	if cam and shakeState.lastOut and cam.CFrame == shakeState.lastOut then cam.CFrame = shakeState.lastBase end
	shakeState.lastBase, shakeState.lastOut = nil, nil
	if shakeState.bound then
		shakeState.bound = false
		RunService:UnbindFromRenderStep("VFXKit_Shake")
	end
end

--[[ additive, decaying camera shake.  mag in studs, dur seconds, freq Hz, rot = radians of roll per stud (default 0.01)
	Runs after the camera scripts.  A camera that is rewritten every frame (the default camera, VFXPreview's review
	camera) is offset from that frame's pose.  A camera nobody rewrites (Scriptable, set once) is offset from its pose
	before the shake, so the offsets never pile up, and it returns exactly there when the shake ends. ]]
function Kit.shake(mag: number, dur: number, freq: number?, rot: number?)
	if not RunService:IsClient() then return end
	table.insert(shakeState.list, { mag = mag, dur = dur, freq = freq or 22, rot = rot or 0.01, t0 = os.clock(), seed = math.random() * 100 })
	if shakeState.bound then return end
	shakeState.bound = true
	-- after the camera scripts (and after VFXPreview's fixed review camera at Camera + 5)
	RunService:BindToRenderStep("VFXKit_Shake", Enum.RenderPriority.Camera.Value + 10, function()
		local cam = workspace.CurrentCamera
		local now = os.clock()
		local off, roll = Vector3.zero, 0
		for i = #shakeState.list, 1, -1 do
			local s = shakeState.list[i]
			local t = (now - s.t0) / s.dur
			if t >= 1 then
				table.remove(shakeState.list, i)
			else
				local k = s.mag * (1 - t) ^ 2
				local x = (now - s.t0) * s.freq
				off += Vector3.new(math.noise(x, s.seed), math.noise(x, s.seed + 7.3), 0) * 2 * k
				roll += math.noise(x, s.seed + 13.1) * 2 * k * s.rot
			end
		end
		if #shakeState.list == 0 then
			shakeEnd()
			return
		end
		local base = cam.CFrame
		if shakeState.lastOut and base == shakeState.lastOut then base = shakeState.lastBase end
		local out = base * CFrame.new(off) * CFrame.Angles(0, 0, roll)
		shakeState.lastBase, shakeState.lastOut = base, out
		cam.CFrame = out
	end)
end

local fovState = { active = 0, base = nil :: number?, serial = 0 }

--[[ quick field-of-view kick: Kit.fovPunch(-6, 0.04, 0.3)
	The field of view it returns to is read when the first punch of a burst starts and forgotten when the last one has
	returned, so a later change by the game (sprint zoom, aim) is respected.  While a punch is active the camera carries
	the attribute VFXKitBaseFov (the value it will return to). ]]
function Kit.fovPunch(delta: number, tIn: number?, tOut: number?)
	if not RunService:IsClient() then return end
	local cam = workspace.CurrentCamera
	if fovState.active == 0 or fovState.base == nil then fovState.base = cam.FieldOfView end
	local base = fovState.base :: number
	fovState.active += 1
	local serial = fovState.serial
	cam:SetAttribute("VFXKitBaseFov", base)
	local a = TweenService:Create(cam, TweenInfo.new(tIn or 0.04, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = base + delta })
	a:Play()
	task.delay((tIn or 0.04), function()
		if fovState.serial ~= serial then return end -- Kit.resetFeel ran meanwhile
		TweenService:Create(cam, TweenInfo.new(tOut or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = base }):Play()
		task.delay((tOut or 0.3) + 0.02, function()
			if fovState.serial ~= serial then return end
			fovState.active = math.max(0, fovState.active - 1)
			if fovState.active == 0 then
				cam.FieldOfView = base
				fovState.base = nil
				cam:SetAttribute("VFXKitBaseFov", nil)
			end
		end)
	end)
end

--[[ put the camera feel back at once (call it from an effect's reset / cancel): ends every shake, returns the field of
	view of an active punch and clears the screen flash. ]]
function Kit.resetFeel()
	if not RunService:IsClient() then return end
	table.clear(shakeState.list)
	shakeEnd()
	local cam = workspace.CurrentCamera
	fovState.serial += 1
	if cam then
		local base = fovState.base or cam:GetAttribute("VFXKitBaseFov")
		if base then
			TweenService:Create(cam, TweenInfo.new(0), { FieldOfView = base }):Play() -- replaces a running punch tween
			cam.FieldOfView = base
		end
		cam:SetAttribute("VFXKitBaseFov", nil)
	end
	fovState.active, fovState.base = 0, nil
	local cc = Lighting:FindFirstChild("VFXKit_Flash")
	if cc then
		TweenService:Create(cc, TweenInfo.new(0), { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Color3.new(1, 1, 1) }):Play()
		cc.Brightness, cc.Contrast, cc.Saturation, cc.TintColor = 0, 0, 0, Color3.new(1, 1, 1)
	end
end

-- screen-wide colour flash through a ColorCorrectionEffect: Kit.flash({ Brightness = 0.25, Contrast = 0.15, Tint = "#ffe9d0", In = 0.02, Out = 0.3 })
function Kit.flash(s)
	if not RunService:IsClient() then return end
	local cc = Lighting:FindFirstChild("VFXKit_Flash")
	if not cc then
		cc = Instance.new("ColorCorrectionEffect")
		cc.Name = "VFXKit_Flash"
		cc.Parent = Lighting
	end
	local up = TweenService:Create(cc, TweenInfo.new(s.In or 0.02), {
		Brightness = s.Brightness or 0.2, Contrast = s.Contrast or 0, Saturation = s.Saturation or 0,
		TintColor = toColor(s.Tint or Color3.new(1, 1, 1)),
	})
	up:Play()
	up.Completed:Once(function()
		TweenService:Create(cc, TweenInfo.new(s.Out or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Color3.new(1, 1, 1),
		}):Play()
	end)
end

--[[ freeze an animation and the effect layers under roots for dur seconds: sells the moment of contact.
	track   AnimationTrack or nil (a VFXAnim clip is frozen with VFXAnim.hitStop(handle, dur, slow) instead)
	roots   list of effect roots: their particles (TimeScale) and their running mesh elements are slowed
	slow    how fast time runs during the stop (default 0.05; 0 = full freeze of the mesh elements)
	Not frozen: beam / light tweens, and cues that are still waiting in a Kit.play schedule or a Kit.timeline; with the
	usual 0.04 to 0.12 s stop they arrive that much early relative to the frozen layers. ]]
function Kit.hitStop(track: AnimationTrack?, dur: number, roots, slow: number?)
	local k = math.clamp(slow or 0.05, 0, 1)
	local speed = track and track.Speed or 1
	if track then track:AdjustSpeed(math.max(k, 0.02)) end
	local saved = {}
	local now = os.clock()
	for _, root in ipairs(roots or {}) do
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("ParticleEmitter") then
				saved[d] = d.TimeScale
				d.TimeScale = math.clamp(d.TimeScale * math.max(k, 0.01), 0, 1)
			end
		end
		for _, m in ipairs(meshState.list) do
			if not m.holdUntil and (m.it.inst == root or m.it.inst:IsDescendantOf(root)) then
				m.holdFrom, m.holdUntil, m.holdSlow = now, now + dur, k
			end
		end
	end
	task.delay(dur, function()
		if track then track:AdjustSpeed(speed) end
		for e, ts in pairs(saved) do e.TimeScale = ts end
	end)
end

----------------------------------------------------------------------------------------------------
-- carrier motion
----------------------------------------------------------------------------------------------------

--[[ Move a carrier along a straight (or arced) path with swept hit detection.
	s.carrier  BasePart or Model (anchored)      s.from, s.to   Vector3 (or s.direction + s.range)
	s.speed    studs / second                     s.arc          peak height of a parabola (default 0)
	s.accel    studs / s^2 added to the speed     s.params       RaycastParams (optional)
	s.spin     radians / second around the travel axis
	s.onStep(pos, dir, dt)   s.onHit(pos, normal, hitInstance | nil)  (also called at the end of the range)
	returns handle { Cancel } ]]
function Kit.projectile(s)
	local from: Vector3 = s.from
	local to: Vector3 = s.to or (from + s.direction.Unit * (s.range or 100))
	local total = (to - from).Magnitude
	local dir = (to - from).Unit
	local speed = s.speed or 80
	local travelled, roll = 0, 0
	local h = { cancelled = false }
	local prev = from
	local conn
	conn = RunService.Heartbeat:Connect(function(dt)
		if h.cancelled then
			conn:Disconnect()
			return
		end
		speed += (s.accel or 0) * dt
		travelled = math.min(total, travelled + speed * dt)
		local a = travelled / total
		local pos = from + dir * travelled
		if s.arc and s.arc ~= 0 then pos += Vector3.new(0, 4 * s.arc * a * (1 - a), 0) end
		local step = pos - prev
		local hit
		if step.Magnitude > 1e-4 then hit = workspace:Raycast(prev, step, s.params) end
		local final = hit and hit.Position or pos
		local look = step.Magnitude > 1e-4 and step.Unit or dir
		roll += (s.spin or 0) * dt
		s.carrier:PivotTo(CFrame.lookAt(final, final + look) * CFrame.Angles(0, 0, roll))
		if s.onStep then s.onStep(final, look, dt) end
		prev = pos
		if hit or travelled >= total then
			conn:Disconnect()
			h.done = true
			if s.onHit then s.onHit(final, hit and hit.Normal or -look, hit and hit.Instance or nil) end
		end
	end)
	function h.Cancel(self)
		self.cancelled = true
	end
	return h
end

-- circle a part around a centre (Vector3 or function returning one); returns the connection
function Kit.orbit(part: PVInstance, centre, radius: number, radPerSec: number, opts)
	local a = (opts and opts.phase) or 0
	local tilt = (opts and opts.tilt) or CFrame.identity
	local bob = (opts and opts.bob) or 0
	return RunService.Heartbeat:Connect(function(dt)
		a += radPerSec * dt
		local c = type(centre) == "function" and centre() or centre
		local p = tilt * Vector3.new(math.cos(a) * radius, math.sin(a * 2) * bob, math.sin(a) * radius)
		local tangent = tilt * Vector3.new(-math.sin(a), 0, math.cos(a)) * math.sign(radPerSec)
		part:PivotTo(CFrame.lookAt(c + p, c + p + tangent))
	end)
end

--[[ Animate a mesh / part element: size, spin, transparency and colour over its life, then hide it.
	s.Dur, s.Size0, s.Size1 (Vector3), s.SizeEase fn(t), s.Spin (Vector3 radians / s, local axes),
	s.Transparency {{t, v}, ...} or fn(t), s.Color0, s.Color1, s.onDone ]]
function Kit.meshFx(part: BasePart, s)
	local t0 = os.clock()
	local base = part.CFrame
	local seq = type(s.Transparency) == "table" and s.Transparency or nil
	local function transp(t: number): number
		if type(s.Transparency) == "function" then return s.Transparency(t) end
		if not seq then return part.Transparency end
		for i = 1, #seq - 1 do
			local a, b = seq[i], seq[i + 1]
			if t >= a[1] and t <= b[1] then
				return a[2] + (b[2] - a[2]) * ((t - a[1]) / math.max(b[1] - a[1], 1e-6))
			end
		end
		return seq[#seq][2]
	end
	local ease = s.SizeEase or Kit.ease.outCubic
	local spin = CFrame.identity
	local conn
	conn = RunService.Heartbeat:Connect(function(dt)
		local t = math.clamp((os.clock() - t0) / s.Dur, 0, 1)
		if s.Size0 and s.Size1 then part.Size = s.Size0:Lerp(s.Size1, ease(t)) end
		if s.Spin then
			spin *= CFrame.Angles(s.Spin.X * dt, s.Spin.Y * dt, s.Spin.Z * dt)
			part.CFrame = base * spin
		end
		part.Transparency = transp(t)
		if s.Color0 and s.Color1 then part.Color = toColor(s.Color0):Lerp(toColor(s.Color1), t) end
		if t >= 1 then
			conn:Disconnect()
			part.Transparency = 1
			if s.onDone then s.onDone(part) end
		end
	end)
	return conn
end

----------------------------------------------------------------------------------------------------
-- cost estimate
----------------------------------------------------------------------------------------------------

--[[ Static cost of an effect.  peakParticles = bursts + (rate x lifetime) for windows and loops (upper bound: assumes
	every layer is alive at once).  screenArea = sum over layers of particles x peak size^2 (overdraw proxy, studs^2).
	quality (optional, 1..3): the cost at that quality level: layers whose Tier is above it are left out and particle
	counts are multiplied by Kit.tierScale[quality].  Without it: every layer at full count (quality 3).

	Several roots, and clones the template does not hold (kit patch 9): an effect that clones a second template at run
	time (one skin cell per limb, one marker per target) is more than its main template.  Pass a list instead of one
	root; an entry is an Instance or { root, count, scale }:
		Kit.estimate({ main, { limbTemplate, 14 } }, 3)          -- the main template plus 14 clones of the limb template
		Kit.estimate({ main, { limbTemplate, 1, 2.5 }, ... })    -- scale: extra multiplier on that entry's particle
		                                                         -- numbers (a clone whose Rate the code raised)
	count multiplies everything of that entry (instances and particles); textures are counted once over all roots.
	A live instance that already holds its clones needs no list: Kit.estimate(handle.instance) sees them.

	Layers the cue player never fires (1.1.0): `skipped` counts every layer left out at this quality.  Of those,
	`moduleDriven` counts the layers whose Tier is above 3: no quality level fires them through Kit.play / Kit.loop,
	so the module's own code drives them (the orb demo marks all 94 cue layers of its main template `Tier = 9` and
	sets their rates from the charge each frame).  The estimate cannot know what such a driver turns on, so those
	layers are in NO cost field, and `note` says so in words.  A result with moduleDriven > 0 is not the cost of the
	effect: ask the module (give it an `estimate(quality, ...)` of its own that runs the driver on a parked clone and
	counts what is on; pattern in examples/DemoOrb.md, "Budget").  moduleDriven is 0 and note is nil for every
	template whose tiers are 1..3. ]]
function Kit.estimate(root, quality: number?)
	if type(quality) == "table" then quality = (quality :: any).quality end -- Kit.estimate(root, { quality = 2 }) works too
	local r = { emitters = 0, beams = 0, trails = 0, lights = 0, meshes = 0, decals = 0, textures = 0, peakParticles = 0, burstParticles = 0, screenArea = 0, maxLifetime = 0, skipped = 0, moduleDriven = 0 }
	local q = quality and math.clamp(quality, 1, 3) or 3
	local countScale = quality and Kit.tierScale[q] or 1
	r.quality = q
	local tex = {}
	-- one root, counted `count` times; `pscale` multiplies its particle numbers only
	local function add(one: Instance, count: number, pscale: number)
		local list = one:GetDescendants()
		table.insert(list, 1, one)
		local skippedParts = {}
		for _, d in ipairs(list) do
			local tier = d:GetAttribute("Tier")
			local parentSkipped = d:IsA("Decal") and d.Parent and skippedParts[d.Parent]
			if parentSkipped or (type(tier) == "number" and tier > q) then
				-- a layer above this quality level never fires; a mesh element takes its decals with it
				if d:IsA("BasePart") and d:GetAttribute("MeshFx") then skippedParts[d] = true end
				if not parentSkipped then
					r.skipped += count
					if type(tier) == "number" and tier > 3 then r.moduleDriven += count end
				end
			elseif d:IsA("BasePart") and d:GetAttribute("MeshFx") then
				r.meshes += count
			elseif d:IsA("Decal") then
				r.decals += count
				tex[d.Texture] = true
			elseif d:IsA("ParticleEmitter") then
				r.emitters += count
				tex[d.Texture] = true
				local n
				local burst = 0
				local dur = d:GetAttribute("EmitDuration") or 0
				if d:GetAttribute("Loop") or d.Enabled then
					n = d.Rate * d.Lifetime.Max
				elseif dur > 0 then
					n = d.Rate * math.min(dur, d.Lifetime.Max)
				else
					n = d:GetAttribute("EmitCount") or 1
					burst = n
				end
				if countScale ~= 1 then
					local scaled = n * countScale
					if dur <= 0 and not (d:GetAttribute("Loop") or d.Enabled) then
						scaled = math.max(1, math.floor(scaled + 0.5))
						burst = scaled
					end
					n = scaled
				end
				local peak = 0
				for _, k in ipairs(d.Size.Keypoints) do peak = math.max(peak, k.Value + k.Envelope) end
				r.burstParticles += burst * count * pscale
				r.peakParticles += n * count * pscale
				r.screenArea += n * peak * peak * count * pscale
				r.maxLifetime = math.max(r.maxLifetime, d.Lifetime.Max)
			elseif d:IsA("Beam") then
				r.beams += count
				tex[d.Texture] = true
			elseif d:IsA("Trail") then
				r.trails += count
				tex[d.Texture] = true
			elseif d:IsA("Light") then
				r.lights += count
			end
		end
	end
	if typeof(root) == "Instance" then
		add(root, 1, 1)
	elseif type(root) == "table" then
		r.roots = 0
		for _, entry in ipairs(root) do
			if typeof(entry) == "Instance" then
				add(entry, 1, 1)
				r.roots += 1
			elseif type(entry) == "table" then
				local one = entry.root or entry[1]
				local count = entry.count or entry[2] or 1
				local pscale = entry.scale or entry[3] or 1
				if typeof(one) ~= "Instance" or type(count) ~= "number" or type(pscale) ~= "number" then
					error("VFXKit.estimate: a list entry is an Instance or { root, count, scale }", 2)
				end
				add(one, count, pscale)
				r.roots += count
			else
				error("VFXKit.estimate: a list entry is an Instance or { root, count, scale }", 2)
			end
		end
	else
		error("VFXKit.estimate: pass an Instance or a list of roots", 2)
	end
	for _ in pairs(tex) do r.textures += 1 end
	if r.roots then r.burstParticles = math.floor(r.burstParticles + 0.5) end -- a list may carry fractional scales
	r.peakParticles = math.floor(r.peakParticles + 0.5)
	r.screenArea = math.floor(r.screenArea + 0.5)
	if r.moduleDriven > 0 then
		r.note = string.format("%d of the %d skipped layers carry a Tier above 3: no quality level fires them through Kit.play / Kit.loop, so the module drives them itself and they are in no field of this estimate. Ask the module for its cost (an estimate function of its own).", r.moduleDriven, r.skipped)
	end
	return r
end

--[[ Kit.estimate for several stages at every quality level, as one table (1.1.0 pass 2b; the builder of the
	sixth demo flattened this by hand).

	local t = Kit.estimateTable({ { "Gather", gatherTemplate }, { "Finisher", { finisherTemplate, { shard, 12 } } } })
	print(t.text)
	  stages     list of { name, root }: root is whatever Kit.estimate takes (an Instance or a list of roots)
	  qualities  optional list, default { 3, 2, 1 }
	-> { text, rows = { { name = , [3] = estimate, [2] = estimate, [1] = estimate }, ... }, qualities, notes }
	  text   one line per stage: beams / emitters / peak particles per quality (the three numbers a budget names),
	         then the mesh elements, lights and textures at the first quality listed.  A stage with module-driven
	         layers is marked with * and its note is in notes: its numbers are not the cost of that stage.
	Stages are counted one by one, so a texture that two stages share is counted in each. ]]
function Kit.estimateTable(stages, qualities)
	if type(stages) ~= "table" then error("VFXKit.estimateTable: pass a list of { name, root }", 2) end
	local qs = qualities or { 3, 2, 1 }
	local rows, notes = {}, {}
	local width = 5
	for _, st in ipairs(stages) do
		local name, root = st.name or st[1], st.root or st[2]
		if type(name) ~= "string" or root == nil then error("VFXKit.estimateTable: a stage is { name, root }", 2) end
		local row = { name = name }
		for _, q in ipairs(qs) do
			row[q] = Kit.estimate(root, q)
			if row[q].note and not row.note then
				row.note = row[q].note
				table.insert(notes, name .. ": " .. row[q].note)
			end
		end
		width = math.max(width, #name + 1)
		table.insert(rows, row)
	end
	local lines = {}
	local header = string.format("%-" .. width .. "s", "stage")
	for _, q in ipairs(qs) do header ..= string.format(" | %-16s", "Q" .. q .. " bm/em/peak") end
	header ..= string.format(" | mesh light tex (Q%d)", qs[1] or 3)
	table.insert(lines, header)
	for _, row in ipairs(rows) do
		local line = string.format("%-" .. width .. "s", row.name .. (row.note and "*" or ""))
		for _, q in ipairs(qs) do
			local e = row[q]
			line ..= string.format(" | %-16s", string.format("%d / %d / %d", e.beams, e.emitters, e.peakParticles))
		end
		local e = row[qs[1]]
		if e then line ..= string.format(" | %d %d %d", e.meshes, e.lights, e.textures) end
		table.insert(lines, line)
	end
	for _, n in ipairs(notes) do table.insert(lines, "* " .. n) end
	return { text = table.concat(lines, "\n"), rows = rows, qualities = qs, notes = notes }
end

--[[ Expected number of live particles over time for the one-shot cues of an effect, at a quality level.
	Kit.estimate().peakParticles assumes every layer is alive at once (an upper bound); this follows the schedule:
	bursts = round(EmitCount x tierScale) at EmitDelay, windows = Rate x tierScale while enabled, and a particle lives
	a uniform random time in [Lifetime.Min, Lifetime.Max].  It is the expected value from the cue data, not a counter
	read from the engine (Roblox has no particle-count API).  Loop layers are reported apart as their steady state.
	returns { peak, peakTime, curve = { {t, n}, ... }, loopSteady, total }      (first written for the explosion demo)
	  peak, peakTime, curve   the one-shot cues only (the intro of a persistent effect)
	  loopSteady              the Loop layers once they have filled up (what a persistent effect costs while it runs)
	  total                   peak + loopSteady: an upper bound while the intro plays over the loop ]]
function Kit.liveCurve(root: Instance, quality: number?, dt: number?)
	if type(quality) == "table" then quality = (quality :: any).quality end
	local q = math.clamp(quality or 3, 1, 3)
	dt = dt or 0.02
	local scale = Kit.tierScale[q]
	local layers, loopSteady = {}, 0
	for _, e in ipairs(root:GetDescendants()) do
		if e:IsA("ParticleEmitter") and (e:GetAttribute("Tier") or 1) <= q and not e:GetAttribute("Outro") then
			if e:GetAttribute("Loop") then
				loopSteady += e.Rate * scale * (e.Lifetime.Min + e.Lifetime.Max) / 2
			else
				table.insert(layers, {
					d = e:GetAttribute("EmitDelay") or 0, w = e:GetAttribute("EmitDuration") or 0,
					n = math.max(1, math.floor((e:GetAttribute("EmitCount") or 1) * scale + 0.5)),
					r = e.Rate * scale, l0 = e.Lifetime.Min, l1 = e.Lifetime.Max,
				})
			end
		end
	end
	local function alive(age, l0, l1) -- probability that a particle of this age is still alive
		if age < 0 then return 0 end
		if age <= l0 then return 1 end
		if age >= l1 then return 0 end
		return (l1 - age) / (l1 - l0)
	end
	local curve, peak, peakT, tEnd = {}, 0, 0, 0
	for _, L in ipairs(layers) do tEnd = math.max(tEnd, L.d + L.w + L.l1) end
	local t = 0
	while t <= tEnd + dt do
		local n = 0
		for _, L in ipairs(layers) do
			if L.w > 0 then
				local s, s1 = L.d, math.min(t, L.d + L.w)
				while s < s1 do -- particles born in [d, min(t, d + w)], in 0.01 s steps
					n += L.r * 0.01 * alive(t - s, L.l0, L.l1)
					s += 0.01
				end
			else
				n += L.n * alive(t - L.d, L.l0, L.l1)
			end
		end
		table.insert(curve, { t, n })
		if n > peak then peak, peakT = n, t end
		t += dt
	end
	local pk, ls = math.floor(peak + 0.5), math.floor(loopSteady + 0.5)
	return { peak = pk, peakTime = peakT, curve = curve, loopSteady = ls, total = pk + ls, quality = q }
end

return Kit
