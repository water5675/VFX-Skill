--!nonstrict
--[[
	KitSelfTest: checks VFXKit's runtime behaviour.  Run it on the client in Play mode:

		return require(game.ReplicatedStorage.VFXSkill.Testing.KitSelfTest).run()

	It returns a text report, one line per check ("ok" / "FAIL").  Particle counts cannot be read from Luau, so the
	checks cover what can be measured (instances, pooling, enabled flags, mesh state, timing, camera state);
	film T.spawnOnce() with VFXCapture to confirm the particles themselves (see testing/capture-workflow.md).
]]
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Kit = require(script.Parent.Parent.VFXKit)
local A = require(script.Parent.Parent.VFXAssets)

local T = {}
T.ORIGIN = CFrame.new(60, 3, -60) -- clear of the demo stage at the origin

-- a small effect that uses every element type the cue player knows
function T.build(): Model
	local root = Kit.root("KitSelfTestFx")
	local c = root.PrimaryPart
	local att = Kit.attachment(c, "A")
	Kit.emitter(att, { Name = "Burst", Texture = A.T.soft_glow, Life = { 0.4, 0.6 }, Size = { { 0, 2 }, { 1, 0 } }, Speed = { 8, 14 }, Spread = 180, Count = 20, Color = "#ffd27a", LE = 1 })
	Kit.emitter(att, { Name = "Late", Texture = A.T.hard_glow, Life = 0.3, Size = 1.5, Count = 6, Delay = 0.25, Speed = 5, Spread = 180, Color = "#ff6ad5" })
	Kit.emitter(att, { Name = "Window", Texture = A.T.ember_dots, Life = 0.5, Size = 0.6, Rate = 40, Delay = 0.1, Duration = 0.3, Speed = 6, Spread = 180 })
	Kit.emitter(att, { Name = "HighOnly", Texture = A.T.soft_glow, Life = 0.3, Size = 1, Count = 10, Tier = 3 })
	local a0 = Kit.attachment(c, "B0", CFrame.new(0, 0, 0))
	local a1 = Kit.attachment(c, "B1", CFrame.new(0, 6, 0))
	Kit.beam(c, a0, a1, { Name = "Pillar", Texture = A.T.energy_strip_v, Width = 1.5, Delay = 0.05, Duration = 0.4, WidthIn = 0.05, WidthOut = 0.15, LE = 1, TextureSpeed = 2, Color = "#9fe0ff" })
	Kit.light(att, { Name = "Pop", Color = "#ffb060", Range = 14, Peak = 4, In = 0.03, Hold = 0.05, Out = 0.3 })
	local ring = Kit.mesh(root, "ring_flat", { Name = "Ring", Scale = 6, CFrame = CFrame.new(0, -2.8, 0), Duration = 0.5, Scale0 = 0.2, Scale1 = 1, FadeOut = 0.25 })
	Kit.decal(ring, { Texture = A.T.energy_strip, Color = "#7fd0ff", Emissive = 12, Scroll = { 1.5, 0 }, UVScale = { 3, 1 } })
	return root
end

-- a persistent effect: loop layers + outro
function T.buildLoop(): Model
	local root = Kit.root("KitSelfTestLoop")
	local att = Kit.attachment(root.PrimaryPart, "A")
	Kit.emitter(att, { Name = "LoopGlow", Texture = A.T.soft_glow, Life = 0.6, Size = 2, Rate = 12, Loop = true, LE = 1, Color = "#7fd0ff" })
	Kit.mesh(root, "sphere", { Name = "LoopOrb", Scale = 1.5, CFrame = CFrame.new(0, 3, 0), Loop = true, FadeIn = 0.3, FadeOut = 0.4, Spin = { 0, 90, 0 }, Alpha = 0.3, Color = "#3aa0ff", Pulse = { 0.08, 1.2 } })
	Kit.emitter(att, { Name = "Outro", Texture = A.T.hard_glow, Life = 0.3, Size = 2, Count = 8, Outro = true, Speed = 10, Spread = 180 })
	local b0 = Kit.attachment(root.PrimaryPart, "B0", CFrame.new(0, 0, 0))
	local b1 = Kit.attachment(root.PrimaryPart, "B1", CFrame.new(0, 5, 0))
	Kit.beam(root.PrimaryPart, b0, b1, { Name = "LoopBeam", Texture = A.T.energy_strip_v, Width = 1, Loop = true, WidthIn = 0.1, WidthOut = 0.2, LE = 1, TextureSpeed = 1, Color = "#7fd0ff" })
	return root
end

local template
function T.template(): Model
	if not template then template = T.build() end
	return template
end

function T.spawnOnce(cf: CFrame?, opts)
	return Kit.spawn(T.template(), cf or T.ORIGIN, opts)
end

function T.run(): string
	local lines = {}
	local fails = 0
	local checks = 0
	local function check(name: string, ok: boolean, detail: string?)
		checks += 1
		if not ok then fails += 1 end
		table.insert(lines, string.format("%s  %s%s", ok and "ok  " or "FAIL", name, detail and ("  [" .. detail .. "]") or ""))
	end
	-- After a VFXCapture.film the capture harness still holds the camera (pose and field of view, every frame); the
	-- camera checks below then fail or are skipped (seen 2026-12-05: 80 checks, 1 failed instead of 83 / 0).
	local okP, Preview = pcall(require, script.Parent.Parent.VFXPreview)
	if okP and type(Preview) == "table" and Preview.releaseCamera then
		Preview.releaseCamera()
		RunService.RenderStepped:Wait()
	end
	local fx = T.template()
	local live = Kit.container()

	-- static data
	local est = Kit.estimate(fx)
	check("estimate counts", est.emitters == 4 and est.beams == 1 and est.lights == 1 and est.meshes == 1 and est.decals == 1, string.format("emitters %d beams %d lights %d meshes %d decals %d burst %d", est.emitters, est.beams, est.lights, est.meshes, est.decals, est.burstParticles))
	local lc = Kit.liveCurve(fx)
	check("liveCurve peak lies between the biggest burst and the estimate bound", lc.peak >= 20 and lc.peak <= est.peakParticles, string.format("peak %d at %.2f s, bound %d", lc.peak, lc.peakTime, est.peakParticles))
	local loaded = Kit.preload(fx)
	check("preload finds every texture of the effect", loaded == est.textures, string.format("%d of %d", loaded, est.textures))
	local dur = Kit.duration(fx)
	check("authored duration", math.abs(dur - 0.9) < 0.02, string.format("%.3f s (Window: 0.1 + 0.3 + 0.5)", dur))

	-- estimate over several roots, with clones counted (kit patch 9: a template cloned per limb at run time)
	local eList = Kit.estimate({ fx })
	local sameAsPlain = true
	for _, k in ipairs({ "emitters", "beams", "trails", "lights", "meshes", "decals", "textures", "peakParticles", "burstParticles", "screenArea", "maxLifetime", "skipped" }) do
		if eList[k] ~= est[k] then sameAsPlain = false end
	end
	check("estimate of a one-entry list equals the plain estimate", sameAsPlain, string.format("peak %d vs %d, area %d vs %d", eList.peakParticles, est.peakParticles, eList.screenArea, est.screenArea))
	local eThree = Kit.estimate({ fx, { fx, 2 } })
	check("a { root, count } entry counts that root count times; textures once", eThree.emitters == 3 * est.emitters and eThree.meshes == 3 and eThree.burstParticles == 3 * est.burstParticles and math.abs(eThree.peakParticles - 3 * est.peakParticles) <= 1 and eThree.textures == est.textures and eThree.roots == 3,
		string.format("emitters %d, meshes %d, burst %d, peak %d, textures %d", eThree.emitters, eThree.meshes, eThree.burstParticles, eThree.peakParticles, eThree.textures))
	local eScaled = Kit.estimate({ { root = fx, count = 1, scale = 2 } })
	check("an entry's scale multiplies its particles, not its instances", eScaled.emitters == est.emitters and eScaled.burstParticles == 2 * est.burstParticles and math.abs(eScaled.peakParticles - 2 * est.peakParticles) <= 1, string.format("emitters %d, burst %d, peak %d", eScaled.emitters, eScaled.burstParticles, eScaled.peakParticles))
	check("estimate refuses a list entry that is no root", not pcall(Kit.estimate, { 5 }) and not pcall(Kit.estimate, 5))

	-- spawn, play, return to the pool
	local t0 = os.clock()
	local doneAt
	local h = T.spawnOnce(T.ORIGIN, { onDone = function() doneAt = os.clock() end })
	local inst = h.instance
	check("spawn parents the clone in the live folder", inst.Parent == live)
	check("spawned clone is placed", (inst:GetPivot().Position - T.ORIGIN.Position).Magnitude < 0.01)
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	local ring = inst:FindFirstChild("Ring")
	local layer = ring:FindFirstChildOfClass("Decal")
	check("mesh element is shown on the cue", layer.Transparency < 0.5 and Kit.activeMeshes() == 1, string.format("decal transparency %.2f, active %d", layer.Transparency, Kit.activeMeshes()))
	local size0 = ring.Size.X
	task.wait(0.2)
	check("mesh element grows", ring.Size.X > size0 * 1.5, string.format("%.2f -> %.2f studs", size0, ring.Size.X))
	check("mesh decal scrolls", layer.UVOffset.X > 0.1, string.format("UVOffset.X %.2f", layer.UVOffset.X))
	check("window emitter is enabled inside its window", inst:FindFirstChild("Window", true).Enabled == true)
	task.wait(dur + 0.25)
	check("onDone fired near the authored duration", doneAt ~= nil and math.abs((doneAt - t0) - dur) < 0.25, doneAt and string.format("%.3f s", doneAt - t0) or "never")
	check("clone went back to the pool", inst.Parent == nil)
	check("window emitter is off after the effect", inst:FindFirstChild("Window", true).Enabled == false)
	check("mesh element is hidden and reset", ring.Transparency == 1 and layer.Transparency == 1 and math.abs(ring.Size.X - 12) < 0.01 and Kit.activeMeshes() == 0, string.format("size %.2f active %d", ring.Size.X, Kit.activeMeshes()))
	check("live folder is empty", #live:GetChildren() == 0, tostring(#live:GetChildren()))

	-- pooled reuse
	local h2 = T.spawnOnce()
	check("second spawn reuses the pooled clone", h2.instance == inst)
	task.wait(dur + 0.3)

	-- a clone with layers destroyed is a template of its own: its plan and its pool come from what is left in it
	-- (kit patch 8 reported such a clone playing "only its delayed layers"; kit patch 9 could not make it fail: the
	-- filmed proof that its 0-delay bursts draw is evidence/tests/KIT9/k9a_*.jpg and k9b_*.jpg)
	local stripped = fx:Clone()
	for _, d in ipairs(stripped:GetDescendants()) do
		if d:IsA("ParticleEmitter") and d.Name ~= "Window" then d:Destroy() end
	end
	local sPlan, fPlan = Kit.plan(stripped), Kit.plan(fx)
	local sEmit = 0
	for _, it in ipairs(sPlan.items) do
		if it.kind == "emitter" then sEmit += 1 end
	end
	check("a clone with emitters destroyed plans exactly the layers left in it", sEmit == 1 and #sPlan.items == #fPlan.items - 3, string.format("%d items (template %d), %d emitter", #sPlan.items, #fPlan.items, sEmit))
	local hsA = Kit.spawn(stripped, T.ORIGIN)
	task.wait(0.2)
	local sWin = hsA.instance:FindFirstChild("Window", true)
	check("a stripped clone plays the layers left in it", hsA.instance ~= inst and sWin ~= nil and sWin.Enabled == true and hsA.instance:FindFirstChild("Burst", true) == nil and Kit.activeMeshes() == 1,
		string.format("window enabled %s, meshes %d", tostring(sWin and sWin.Enabled), Kit.activeMeshes()))
	hsA:Cancel(true)
	local hsB = Kit.spawn(stripped, T.ORIGIN)
	check("a stripped clone has its own pool", hsB.instance == hsA.instance and hsB.instance ~= inst)
	hsB:Cancel(true)
	stripped:Destroy()

	-- overlapping plays
	local seen = {}
	local distinct = 0
	for i = 1, 5 do
		local hh = T.spawnOnce(T.ORIGIN * CFrame.new(i * 3 - 9, 0, 0))
		if not seen[hh.instance] then
			seen[hh.instance] = true
			distinct += 1
		end
		task.wait(0.05)
	end
	check("5 overlapping spawns use 5 instances", distinct == 5, tostring(distinct))
	task.wait(dur + 0.4)
	check("all overlapping spawns returned", #live:GetChildren() == 0 and Kit.activeMeshes() == 0, string.format("%d live, %d meshes", #live:GetChildren(), Kit.activeMeshes()))

	-- hard cancel in the middle
	local h3 = T.spawnOnce()
	task.wait(0.15)
	h3:Cancel(true)
	local sameFrame = h3.instance.Parent == nil
	task.wait(0.1)
	local i3 = h3.instance
	check("hard cancel returns the clone before the call returns", sameFrame)
	check("hard cancel stops the window emitter", i3:FindFirstChild("Window", true).Enabled == false)
	check("hard cancel hides the mesh element", i3:FindFirstChild("Ring").Transparency == 1 and Kit.activeMeshes() == 0)
	check("hard cancel returns the clone", i3.Parent == nil)
	local beam = i3:FindFirstChildWhichIsA("Beam", true)
	check("hard cancel restores the beam", beam.Enabled == false and math.abs(beam.Width0 - 1.5) < 0.01, string.format("enabled %s width %.2f", tostring(beam.Enabled), beam.Width0))

	-- soft cancel lets the living particles finish; a hard cancel after it still returns the clone at once
	local h4 = T.spawnOnce()
	task.wait(0.15)
	h4:Cancel()
	local stillOut = h4.instance.Parent ~= nil
	h4:Cancel(true)
	check("soft cancel keeps the clone while particles finish", stillOut)
	check("hard cancel after a soft cancel returns the clone", h4.instance.Parent == nil)

	-- a soft cancel early in a long effect frees the clone after the longest layer, not after the whole effect
	local long = Kit.root("KitSelfTestLong")
	local la = Kit.attachment(long.PrimaryPart, "A")
	Kit.emitter(la, { Name = "First", Texture = A.T.soft_glow, Life = 0.2, Size = 1, Count = 4 })
	Kit.emitter(la, { Name = "Last", Texture = A.T.soft_glow, Life = 0.2, Size = 1, Count = 4, Delay = 2 })
	local h5 = Kit.spawn(long, T.ORIGIN)
	task.wait(0.1)
	h5:Cancel()
	local heldBriefly = h5.instance.Parent ~= nil
	task.wait(0.45)
	check("soft cancel frees the clone after the longest layer, not the whole effect", heldBriefly and h5.instance.Parent == nil, string.format("effect %.1f s, longest layer %.1f s", Kit.duration(long), Kit.plan(long).span))
	h5:Cancel(true)

	-- slow motion keeps the schedule
	local slowDone
	local t1 = os.clock()
	local hs = T.spawnOnce(T.ORIGIN, { speed = 0.5, onDone = function() slowDone = os.clock() end })
	local e = hs.instance:FindFirstChild("Burst", true)
	check("speed 0.5 slows the particles", math.abs(e.TimeScale - 0.5) < 1e-3, tostring(e.TimeScale))
	local pillar = hs.instance:FindFirstChild("Pillar", true)
	check("speed 0.5 slows the beam texture", math.abs(pillar.TextureSpeed - 1) < 1e-3, tostring(pillar.TextureSpeed))
	task.wait(dur / 0.5 + 0.4)
	check("speed 0.5 doubles the duration", slowDone ~= nil and math.abs((slowDone - t1) - dur / 0.5) < 0.3, slowDone and string.format("%.3f s", slowDone - t1) or "never")
	check("slow motion restores TimeScale", e.TimeScale == 1, tostring(e.TimeScale))
	check("slow motion restores the beam texture speed", pillar.TextureSpeed == 2, tostring(pillar.TextureSpeed))

	-- persistent effect
	local loopFx = T.buildLoop()
	loopFx.Parent = live
	loopFx:PivotTo(T.ORIGIN * CFrame.new(12, 0, 0))
	local loopDone = false
	local lh = Kit.loop(loopFx, { onDone = function() loopDone = true end })
	task.wait(0.6)
	local glow = loopFx:FindFirstChild("LoopGlow", true)
	local orb = loopFx:FindFirstChild("LoopOrb")
	check("loop emitter runs", glow.Enabled == true)
	check("loop mesh is shown", orb.Transparency < 0.5, string.format("%.2f", orb.Transparency))
	local p0 = orb:GetPivot()
	loopFx:PivotTo(T.ORIGIN * CFrame.new(12, 4, 0))
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	check("loop mesh follows the root", math.abs((orb:GetPivot().Position.Y - p0.Position.Y) - 4) < 0.05, string.format("moved %.2f", orb:GetPivot().Position.Y - p0.Position.Y))
	local loopBeam = loopFx:FindFirstChild("LoopBeam", true)
	check("loop beam runs at its authored width", loopBeam.Enabled == true and math.abs(loopBeam.Width0 - 1) < 0.01, string.format("enabled %s width %.2f", tostring(loopBeam.Enabled), loopBeam.Width0))
	lh:Stop()
	check("stop disables the loop emitter at once", glow.Enabled == false)
	task.wait(0.1)
	check("loop beam closes over WidthOut instead of popping", loopBeam.Enabled == true and loopBeam.Width0 < 0.95 and loopBeam.Width0 > 0.02, string.format("enabled %s width %.2f at 0.1 s of 0.2", tostring(loopBeam.Enabled), loopBeam.Width0))
	task.wait(0.7)
	check("loop mesh faded out", orb.Transparency == 1 and Kit.activeMeshes() == 0, string.format("%.2f", orb.Transparency))
	check("loop beam is off with its width restored", loopBeam.Enabled == false and math.abs(loopBeam.Width0 - 1) < 0.01, string.format("enabled %s width %.2f", tostring(loopBeam.Enabled), loopBeam.Width0))
	check("loop onDone fired", loopDone)

	-- restart while the beam is still closing: the new loop owns the width
	local rh0 = Kit.loop(loopFx, {})
	task.wait(0.2)
	rh0:Stop()
	task.wait(0.05)
	local rh = Kit.loop(loopFx, {})
	task.wait(0.45)
	check("a loop restarted during the beam's fade-out runs at its authored width", loopBeam.Enabled == true and math.abs(loopBeam.Width0 - 1) < 0.01, string.format("enabled %s width %.2f", tostring(loopBeam.Enabled), loopBeam.Width0))
	rh:Stop(true)
	task.wait(0.1)

	-- the same loop in slow motion (review only), then a hard stop
	local ts0, tsp0 = glow.TimeScale, loopBeam.TextureSpeed
	local slowLoopDone = false
	local sh = Kit.loop(loopFx, { speed = 0.25, onDone = function() slowLoopDone = true end })
	task.wait(0.2)
	check("loop speed 0.25 slows the loop particles", math.abs(glow.TimeScale - ts0 * 0.25) < 1e-3, tostring(glow.TimeScale))
	check("loop speed 0.25 slows the loop beam texture", math.abs(loopBeam.TextureSpeed - tsp0 * 0.25) < 1e-3, tostring(loopBeam.TextureSpeed))
	sh:Stop(true)
	check("hard stop of a slow loop restores TimeScale and texture speed", glow.TimeScale == ts0 and loopBeam.TextureSpeed == tsp0 and slowLoopDone, string.format("%s %s", tostring(glow.TimeScale), tostring(loopBeam.TextureSpeed)))
	task.wait(0.1)
	check("slow loop leaves no mesh running", Kit.activeMeshes() == 0, tostring(Kit.activeMeshes()))

	-- 1.1.0 pass 2b: above 1 the loop's schedule runs faster, so a soft stop no longer holds a fast-forwarded cast
	-- for the whole real tail; at 1 nothing changed
	local loopTail = Kit.plan(loopFx).tail
	local fastAt, oneAt
	local fh = Kit.loop(loopFx, { speed = 4, intro = false, onDone = function() fastAt = os.clock() end })
	task.wait(0.1)
	check("loop speed 4 leaves the loop particles at real speed", glow.TimeScale == ts0, tostring(glow.TimeScale))
	local fastT0 = os.clock()
	fh:Stop()
	task.wait(loopTail / 4 + 0.17)
	check("a soft stop at speed 4 ends after tail / 4", fastAt ~= nil and math.abs((fastAt - fastT0) - (loopTail / 4 + 0.05)) < 0.1,
		fastAt and string.format("%.3f s, tail %.3f", fastAt - fastT0, loopTail) or string.format("not after %.3f s, tail %.3f", loopTail / 4 + 0.17, loopTail))
	task.wait(0.1)
	local oh = Kit.loop(loopFx, { intro = false, onDone = function() oneAt = os.clock() end })
	task.wait(0.1)
	local oneT0 = os.clock()
	oh:Stop()
	task.wait(loopTail / 4 + 0.17)
	check("a soft stop at speed 1 still waits the whole tail", oneAt == nil and loopTail > 0.4, string.format("tail %.3f, done %s", loopTail, tostring(oneAt ~= nil)))
	task.wait(loopTail * 0.75 + 0.1)
	check("... and ends after it", oneAt ~= nil and math.abs((oneAt - oneT0) - (loopTail + 0.05)) < 0.1, oneAt and string.format("%.3f s", oneAt - oneT0) or "never")
	local et = Kit.estimateTable({ { "loop", loopFx }, { "twice", { { loopFx, 2 } } } })
	check("estimateTable gives one row per stage and one estimate per quality", #et.rows == 2 and et.rows[1][3].emitters == Kit.estimate(loopFx, 3).emitters
		and et.rows[2][1].emitters == 2 * Kit.estimate(loopFx, 1).emitters and select(2, string.gsub(et.text, "\n", "\n")) == 2, et.text)
	local lcLoop = Kit.liveCurve(loopFx, { quality = 3 })
	check("liveCurve total = one-shot peak + loop steady state", lcLoop.total == lcLoop.peak + lcLoop.loopSteady and lcLoop.loopSteady > 0, string.format("peak %d + loop %d = %d", lcLoop.peak, lcLoop.loopSteady, lcLoop.total))
	check("estimate accepts a table for the quality", Kit.estimate(loopFx, { quality = 2 }).quality == 2)
	local outroMesh = Kit.mesh(loopFx, "ring_flat", { Name = "OutroProbe", Scale = 1, Outro = true })
	check("Kit.mesh takes an Outro key", outroMesh:GetAttribute("Outro") == true)
	outroMesh:Destroy()
	loopFx:Destroy()

	-- the X-flowing library strips draw sideways on a Beam or Trail; in Studio the builders say so once
	-- (this check prints one "[VFXKit] Trail ... uses caustic_strip" warning on purpose)
	local axisPart = Instance.new("Part")
	local ax0, ax1 = Instance.new("Attachment"), Instance.new("Attachment")
	ax0.Parent, ax1.Parent = axisPart, axisPart
	Kit.beam(axisPart, ax0, ax1, { Name = "AxisProbe", Texture = A.T.caustic_strip_v })
	check("a _v strip on a Beam gives no axis warning", Kit._axisWarned[A.T.caustic_strip_v] == nil)
	Kit.trail(axisPart, ax0, ax1, { Name = "AxisProbe", Texture = A.T.caustic_strip })
	check("an X-flowing strip on a Trail is reported", Kit._axisWarned[A.T.caustic_strip] == true)
	axisPart:Destroy()

	-- a Loop layer with a Delay starts late; a hard stop during the outro ends the loop at once, onDone once
	local stagedFx = T.buildLoop()
	stagedFx.Parent = live
	stagedFx:PivotTo(T.ORIGIN * CFrame.new(12, 0, 0))
	local lateAtt = Kit.attachment(stagedFx.PrimaryPart, "LateA")
	local late = Kit.emitter(lateAtt, { Name = "LateGlow", Texture = A.T.soft_glow, Life = 0.3, Size = 1, Rate = 10, Loop = true, Delay = 0.35 })
	local slowOut = Kit.emitter(lateAtt, { Name = "SlowOutro", Texture = A.T.soft_glow, Life = 0.2, Size = 1, Count = 4, Outro = true, Delay = 0.5 })
	local stagedDone = 0
	local st = Kit.loop(stagedFx, { onDone = function() stagedDone += 1 end })
	local stagedGlow = stagedFx:FindFirstChild("LoopGlow", true)
	task.wait(0.1)
	check("a delayed Loop layer is still off before its Delay", late.Enabled == false and stagedGlow.Enabled == true)
	task.wait(0.4)
	check("a delayed Loop layer starts after its Delay", late.Enabled == true)
	st:Stop()
	task.wait(0.1)
	check("the outro is running after a soft stop", stagedDone == 0 and late.Enabled == false)
	st:Stop(true)
	check("a hard stop during the outro ends the loop at once", stagedDone == 1, tostring(stagedDone))
	task.wait(1.0)
	check("onDone is called exactly once", stagedDone == 1, tostring(stagedDone))
	check("a hard stop during the outro leaves no mesh running", Kit.activeMeshes() == 0, tostring(Kit.activeMeshes()))
	local st2 = Kit.loop(stagedFx, {})
	st2:Stop()
	task.wait(0.5)
	check("a Loop layer stopped before its Delay never starts", late.Enabled == false)
	task.wait(0.6)
	local _ = slowOut
	stagedFx:Destroy()

	-- hit-stop holds the mesh elements and the particles under a root
	local hh = T.spawnOnce()
	local hRing = hh.instance:FindFirstChild("Ring")
	local hBurst = hh.instance:FindFirstChild("Burst", true)
	task.wait(0.1)
	Kit.hitStop(nil, 0.3, { hh.instance }, 0)
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	local hs1 = hRing.Size.X
	check("hit-stop slows the particles", hBurst.TimeScale < 0.05, tostring(hBurst.TimeScale))
	task.wait(0.15)
	local hs2 = hRing.Size.X
	check("hit-stop holds the mesh element", math.abs(hs2 - hs1) < 0.01, string.format("%.3f -> %.3f studs during the stop", hs1, hs2))
	task.wait(0.25)
	check("mesh element resumes after the hit-stop", hRing.Size.X > hs2 * 1.1, string.format("%.3f -> %.3f studs", hs2, hRing.Size.X))
	check("hit-stop restores TimeScale", hBurst.TimeScale == 1, tostring(hBurst.TimeScale))
	task.wait(dur + 0.3)
	check("effect with a hit-stop still cleans up", hh.instance.Parent == nil and Kit.activeMeshes() == 0, string.format("parent %s, %d meshes", tostring(hh.instance.Parent), Kit.activeMeshes()))

	-- weldTo: every carrier follows the part, and nothing is left welded or unanchored afterwards
	local weldFx = Kit.root("KitSelfTestWeld")
	Kit.emitter(Kit.attachment(weldFx.PrimaryPart, "A"), { Name = "Core", Texture = A.T.soft_glow, Life = 0.3, Size = 1, Count = 4 })
	local extra = Kit.carrier(weldFx, "Extra", CFrame.new(3, 0, 0))
	Kit.emitter(Kit.attachment(extra, "A"), { Name = "Side", Texture = A.T.soft_glow, Life = 0.3, Size = 1, Count = 4 })
	local mover = Kit.carrier(live, "KitSelfTestMover", T.ORIGIN * CFrame.new(0, 0, 14), Vector3.new(1, 1, 1))
	local wh = Kit.spawn(weldFx, mover.CFrame, { weldTo = mover })
	local wExtra = wh.instance:FindFirstChild("Extra")
	local wRoot = wh.instance.PrimaryPart
	local e0, r0 = wExtra.Position, wRoot.Position
	mover.CFrame = mover.CFrame * CFrame.new(0, 5, 0)
	RunService.Heartbeat:Wait()
	RunService.Heartbeat:Wait()
	check("weldTo moves the root carrier with the part", math.abs((wRoot.Position.Y - r0.Y) - 5) < 0.05, string.format("moved %.2f", wRoot.Position.Y - r0.Y))
	check("weldTo moves every other carrier too", math.abs((wExtra.Position.Y - e0.Y) - 5) < 0.05, string.format("moved %.2f", wExtra.Position.Y - e0.Y))
	task.wait(wh.duration + 0.25)
	check("welds are removed and carriers anchored after the effect", wExtra.Anchored and wRoot.Anchored and wh.instance:FindFirstChild("VFXKitWeld", true) == nil and wh.instance.Parent == nil, string.format("anchored %s/%s, parent %s", tostring(wExtra.Anchored), tostring(wRoot.Anchored), tostring(wh.instance.Parent)))
	local wh2 = Kit.spawn(weldFx, mover.CFrame, { weldTo = mover })
	local wExtra2 = wh2.instance:FindFirstChild("Extra")
	local y2 = wExtra2.Position.Y
	mover:Destroy()
	task.wait(0.2)
	check("carriers stay put when the welded part is destroyed mid-effect", wExtra2.Anchored and math.abs(wExtra2.Position.Y - y2) < 0.01, string.format("anchored %s, fell %.2f", tostring(wExtra2.Anchored), y2 - wExtra2.Position.Y))
	task.wait(wh2.duration + 0.2)
	weldFx:Destroy()

	-- mesh debris arc: Drift + Gravity
	local arcRoot = Kit.root("KitSelfTestArc", T.ORIGIN * CFrame.new(-12, 0, 0))
	local rock = Kit.mesh(arcRoot, "rock_a", { Name = "Rock", Scale = 1, CFrame = arcRoot:GetPivot(), Duration = 0.6, Drift = { 6, 12, 0 }, Gravity = 60, Material = "Slate", Alpha = 0, Color = "#3a3a44" })
	arcRoot.Parent = live
	local y0 = rock:GetPivot().Position.Y
	local x0 = rock:GetPivot().Position.X
	Kit.play(arcRoot)
	task.wait(0.2)
	local p1 = rock:GetPivot().Position
	check("mesh debris rises first", p1.Y - y0 > 0.5 and p1.X - x0 > 0.8, string.format("dx %.2f dy %.2f at 0.2 s (expected about 1.2 / 1.2)", p1.X - x0, p1.Y - y0))
	task.wait(0.3)
	local p2 = rock:GetPivot().Position
	check("gravity bends the arc back down", p2.Y - y0 < -0.5, string.format("dy %.2f at 0.5 s (expected about -1.5)", p2.Y - y0))
	task.wait(0.3)
	check("debris element resets after its duration", rock.Transparency == 1 and math.abs(rock:GetPivot().Position.Y - y0) < 0.01)
	arcRoot:Destroy()

	-- playback speed and Gravity (1.1.0).  A mesh element's clock is real time x the speed of the call that showed it,
	-- so a fall of 0.5 x 160 x t^2 has covered 0.8 studs after 0.4 s at speed 0.25 (12.8 studs at real speed).
	local function fallAfter(start, loopLayer: boolean, wait: number): number
		local r = Kit.root("KitSelfTestFall", T.ORIGIN * CFrame.new(-20, 20, 0))
		local m = Kit.mesh(r, "rock_a", { Name = "Rock", Scale = 1, CFrame = r:GetPivot(), Duration = 4, Loop = loopLayer or nil, Gravity = 160, Material = "Slate", Alpha = 0, Color = "#3a3a44" })
		r.Parent = live
		local yStart = m:GetPivot().Position.Y
		local h = start(r)
		task.wait(wait)
		local fell = yStart - m:GetPivot().Position.Y
		if h.Stop then h:Stop(true) else h:Cancel(true) end
		r:Destroy()
		return fell
	end
	local fPlay = fallAfter(function(r) return Kit.play(r, { speed = 0.25 }) end, false, 0.4)
	check("gravity of a mesh element follows Kit.play at speed 0.25", fPlay > 0.6 and fPlay < 1.4, string.format("fell %.2f studs in 0.4 s (0.8 at 0.25x; 12.8 would be real speed)", fPlay))
	local fLoop = fallAfter(function(r) return Kit.loop(r, { speed = 0.25 }) end, true, 0.4)
	check("gravity of a Loop mesh element follows Kit.loop at speed 0.25", fLoop > 0.6 and fLoop < 1.4, string.format("fell %.2f studs in 0.4 s (0.8 at 0.25x)", fLoop))
	local fBare = fallAfter(function(r) return Kit.loop(r) end, true, 0.2)
	check("a loop started without a speed runs at real speed (the caller must pass it)", fBare > 2.6 and fBare < 4.6, string.format("fell %.2f studs in 0.2 s (3.2 at 1x)", fBare))

	-- a key added to Kit.ease is a valid mesh Ease (looked up when the effect is first played)
	Kit.ease.selfTestHold = function() return 1 end
	local easeRoot = Kit.root("KitSelfTestEase", T.ORIGIN * CFrame.new(-28, 0, 0))
	local easeRing = Kit.mesh(easeRoot, "ring_flat", { Name = "Ring", Scale = 2, CFrame = easeRoot:GetPivot(), Duration = 0.5, Scale0 = 0.25, Scale1 = 1, Ease = "selfTestHold", Alpha = 0.5 })
	easeRoot.Parent = live
	local easeH = Kit.play(easeRoot)
	RunService.RenderStepped:Wait()
	check("a key added to Kit.ease is used by a mesh element", math.abs(easeRing.Size.X - 4) < 0.05, string.format("%.2f studs on the first frame (4 = Scale1 at once; outCubic would give about 1)", easeRing.Size.X))
	easeH:Cancel(true)
	easeRoot:Destroy()
	-- ... and a valid SpinEase: with a curve that is 1 from the start, the whole turn (Spin x Duration) is there on the first frame
	local spinRoot = Kit.root("KitSelfTestSpinEase", T.ORIGIN * CFrame.new(-28, 0, 6))
	local spinRing = Kit.mesh(spinRoot, "ring_flat", { Name = "Ring", Scale = 2, CFrame = spinRoot:GetPivot(), Duration = 0.5, Spin = { 0, 180, 0 }, SpinEase = "selfTestHold", Alpha = 0.5 })
	spinRoot.Parent = live
	local spinH = Kit.play(spinRoot)
	RunService.RenderStepped:Wait()
	local _, spinYaw = spinRoot:GetPivot():ToObjectSpace(spinRing:GetPivot()):ToOrientation()
	check("a key added to Kit.ease is used as a SpinEase", math.abs(math.abs(math.deg(spinYaw)) - 90) < 3, string.format("%.1f degrees on the first frame (90 = Spin 180 x Duration 0.5 at once; a constant rate would give about 3)", math.abs(math.deg(spinYaw))))
	spinH:Cancel(true)
	spinRoot:Destroy()
	Kit.ease.selfTestHold = nil

	-- Kit.estimate names the layers no quality level can fire (Tier above 3: driven by the module's own code)
	local drivenFx = fx:Clone()
	drivenFx:FindFirstChild("Burst", true):SetAttribute("Tier", 9)
	drivenFx:FindFirstChild("Late", true):SetAttribute("Tier", 9)
	local eDriven = Kit.estimate(drivenFx, 3)
	check("estimate reports Tier > 3 layers as moduleDriven and says so", eDriven.moduleDriven == 2 and eDriven.skipped == 2 and eDriven.emitters == est.emitters - 2 and type(eDriven.note) == "string",
		string.format("moduleDriven %d, skipped %d, emitters %d of %d", eDriven.moduleDriven, eDriven.skipped, eDriven.emitters, est.emitters))
	local ePlain = Kit.estimate(fx, 1)
	check("a template with tiers 1..3 has moduleDriven 0 and no note", ePlain.moduleDriven == 0 and ePlain.note == nil and ePlain.skipped == 1, string.format("moduleDriven %d, skipped %d at quality 1", ePlain.moduleDriven, ePlain.skipped))
	drivenFx:Destroy()

	-- variants
	local v = fx:Clone()
	Kit.retime(v, 2)
	check("retime scales delays, lifetimes and mesh durations", v:FindFirstChild("Late", true):GetAttribute("EmitDelay") == 0.5 and v.Ring:GetAttribute("EmitDuration") == 1 and math.abs(v:FindFirstChild("Burst", true).Lifetime.Max - 1.2) < 1e-4 and v.Ring:FindFirstChildOfClass("Decal"):GetAttribute("ScrollU") == 0.75)
	Kit.rescale(v, 2)
	check("rescale scales particle and mesh sizes", math.abs(v.Ring.Size.X - 24) < 0.01 and v:FindFirstChild("Burst", true).Size.Keypoints[1].Value == 4)
	Kit.retint(v, Kit.hueShift(0.33))
	local hue = v.Ring:FindFirstChildOfClass("Decal").Color3:ToHSV()
	check("retint recolours decals", math.abs(hue - 0.33) < 0.01, string.format("hue %.2f", hue))
	v:Destroy()

	-- rescale and ZOffset: left alone by default, scaled on request (kit patch 9)
	local zRoot = Kit.root("KitSelfTestZ")
	local zAtt = Kit.attachment(zRoot.PrimaryPart, "A")
	local zEmit = Kit.emitter(zAtt, { Name = "Z", Texture = A.T.soft_glow, Life = 0.3, Size = 1, Count = 1, ZOffset = 1.5 })
	local zB0, zB1 = Kit.attachment(zRoot.PrimaryPart, "B0"), Kit.attachment(zRoot.PrimaryPart, "B1", CFrame.new(0, 4, 0))
	local zBeam = Kit.beam(zRoot.PrimaryPart, zB0, zB1, { Name = "ZB", Texture = A.T.energy_strip_v, Width = 1 })
	zBeam.ZOffset = 0.5
	Kit.rescale(zRoot, 2)
	check("rescale leaves ZOffset alone by default", zEmit.ZOffset == 1.5 and zBeam.ZOffset == 0.5 and zEmit.Size.Keypoints[1].Value == 2, string.format("emitter %.2f beam %.2f size %.1f", zEmit.ZOffset, zBeam.ZOffset, zEmit.Size.Keypoints[1].Value))
	Kit.rescale(zRoot, 2, { zoffset = true })
	check("rescale with zoffset = true scales ZOffset with the size", math.abs(zEmit.ZOffset - 3) < 1e-4 and math.abs(zBeam.ZOffset - 1) < 1e-4 and zEmit.Size.Keypoints[1].Value == 4, string.format("emitter %.2f beam %.2f size %.1f", zEmit.ZOffset, zBeam.ZOffset, zEmit.Size.Keypoints[1].Value))
	zRoot:Destroy()

	-- VFXPreview.camera holds the camera from the first call of a session, with no film or setup before it
	-- (kit patch 9: it used to hold for one frame only, and builders ran a 0.1 s dummy film first)
	if okP and type(Preview) == "table" and Preview.camera then
		local pcam = workspace.CurrentCamera
		local pFov = pcam.FieldOfView
		local want = CFrame.lookAt(T.ORIGIN.Position + Vector3.new(14, 8, 14), T.ORIGIN.Position)
		Preview.camera(want.Position, T.ORIGIN.Position, 55)
		local worst = 0
		for _ = 1, 5 do
			RunService.RenderStepped:Wait()
			worst = math.max(worst, (pcam.CFrame.Position - want.Position).Magnitude)
		end
		check("VFXPreview.camera holds the camera frame after frame", worst < 0.01 and math.abs(pcam.FieldOfView - 55) < 0.01 and pcam.CameraType == Enum.CameraType.Scriptable, string.format("worst offset %.2f studs over 5 frames, fov %.1f", worst, pcam.FieldOfView))
		Preview.releaseCamera()
		RunService.RenderStepped:Wait()
		RunService.RenderStepped:Wait()
		check("releaseCamera gives the camera and the field of view back", pcam.CameraType ~= Enum.CameraType.Scriptable and math.abs(pcam.FieldOfView - pFov) < 0.01, string.format("%s, fov %.1f (was %.1f)", pcam.CameraType.Name, pcam.FieldOfView, pFov))
	end

	-- feel: everything returns to rest
	local cam = workspace.CurrentCamera
	local fov0 = cam.FieldOfView
	Kit.shake(0.6, 0.25)
	Kit.fovPunch(-8, 0.04, 0.2)
	Kit.flash({ Brightness = 0.3, In = 0.02, Out = 0.2 })
	task.wait(0.6)
	local cc = Lighting:FindFirstChild("VFXKit_Flash")
	check("field of view returns after fovPunch", math.abs(cam.FieldOfView - fov0) < 0.05, string.format("%.2f vs %.2f", cam.FieldOfView, fov0))
	check("flash returns to neutral", cc ~= nil and math.abs(cc.Brightness) < 0.005, cc and string.format("%.3f", cc.Brightness) or "no effect")
	check("fovPunch forgets its base when done", cam:GetAttribute("VFXKitBaseFov") == nil, tostring(cam:GetAttribute("VFXKitBaseFov")))

	-- a later field-of-view change by the game is respected (the old base is not reused)
	cam.FieldOfView = fov0 - 10
	Kit.fovPunch(6, 0.03, 0.1)
	task.wait(0.35)
	check("fovPunch returns to the current field of view, not a stale one", math.abs(cam.FieldOfView - (fov0 - 10)) < 0.05, string.format("%.2f vs %.2f", cam.FieldOfView, fov0 - 10))
	cam.FieldOfView = fov0

	-- resetFeel puts everything back at once
	Kit.shake(0.6, 1)
	Kit.fovPunch(-8, 0.04, 1)
	Kit.flash({ Brightness = 0.3, In = 0.02, Out = 1 })
	task.wait(0.08)
	Kit.resetFeel()
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	check("resetFeel restores field of view and flash at once", math.abs(cam.FieldOfView - fov0) < 0.05 and math.abs(cc.Brightness) < 0.005 and cam:GetAttribute("VFXKitBaseFov") == nil, string.format("fov %.2f flash %.3f", cam.FieldOfView, cc.Brightness))
	task.wait(0.3)
	check("no punch or flash tween comes back after resetFeel", math.abs(cam.FieldOfView - fov0) < 0.05 and math.abs(cc.Brightness) < 0.005, string.format("fov %.2f flash %.3f", cam.FieldOfView, cc.Brightness))

	-- shake on a camera nobody rewrites must not pile up and must end exactly where it started
	local camType = cam.CameraType
	local camCf = cam.CFrame
	cam.CameraType = Enum.CameraType.Scriptable
	local fixed = CFrame.lookAt(T.ORIGIN.Position + Vector3.new(0, 6, 24), T.ORIGIN.Position)
	cam.CFrame = fixed
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	if cam.CFrame == fixed then
		Kit.shake(0.8, 0.3)
		local maxOff = 0
		for _ = 1, 12 do
			RunService.RenderStepped:Wait()
			maxOff = math.max(maxOff, (cam.CFrame.Position - fixed.Position).Magnitude)
		end
		task.wait(0.35)
		check("shake moves a fixed camera", maxOff > 0.01, string.format("max offset %.2f studs", maxOff))
		check("shake stays bounded on a fixed camera", maxOff < 0.8 * 2 * 1.5, string.format("max offset %.2f studs for mag 0.8", maxOff))
		check("fixed camera returns exactly after the shake", cam.CFrame == fixed, string.format("off by %.4f studs", (cam.CFrame.Position - fixed.Position).Magnitude))
	else
		table.insert(lines, "skip  fixed-camera shake checks (another script rewrites the camera every frame)")
	end
	cam.CameraType = camType
	cam.CFrame = camCf

	-- projectile
	local carrier = Kit.carrier(live, "TestShot", T.ORIGIN, Vector3.new(1, 1, 1))
	local hitAt, hitPos
	local t2 = os.clock()
	Kit.projectile({ carrier = carrier, from = T.ORIGIN.Position, to = T.ORIGIN.Position + Vector3.new(40, 0, 0), speed = 80, onHit = function(pos) hitAt, hitPos = os.clock(), pos end })
	task.wait(0.8)
	check("projectile arrives on time", hitAt ~= nil and math.abs((hitAt - t2) - 0.5) < 0.08, hitAt and string.format("%.3f s for 40 studs at 80", hitAt - t2) or "no hit")
	check("projectile ends at the target", hitPos ~= nil and (hitPos - (T.ORIGIN.Position + Vector3.new(40, 0, 0))).Magnitude < 0.5)
	carrier:Destroy()

	-- VFXCapture: the time table of a pass list (nothing is filmed here; T.runCapture() films)
	local okC, Capture = pcall(require, script.Parent.Parent.VFXCapture)
	if okC and type(Capture) == "table" and Capture.plan then
		local passes = {
			{ view = "wide" },                                                           -- 0.25 + 2 + 0.35 = 2.6
			{ view = "close", slow = 0.25, span = 0.5 },                                 -- 0.25 + 0.5 / 0.25 + 0.35 = 2.6
			{ view = "wide", backdrop = "dark", repeatN = 3, interval = 0.5, gap = 1.5 }, -- 1.5 + 0.3 + 0.25 + 1 + 2 + 0.35 = 5.4
			{ view = "low", backdrop = "dark", span = 12 },                              -- 0.25 + 12 + 0.35 = 12.6
		}
		local plan = Capture.plan({ duration = 2 }, passes, 1)
		check("capture plan adds up setup and every pass", math.abs(plan.seconds - 23.2) < 1e-6 and math.abs(plan.total - 24.2) < 1e-6 and math.abs(plan.rows[3].seconds - 5.4) < 1e-6 and math.abs(plan.rows[4].start - 11.6) < 1e-6,
			string.format("passes %.1f s, total %.1f s, limit %.0f s", plan.seconds, plan.total, plan.limit))
		check("capture plan hands back the passes that end after the limit", plan.fits == false and #plan.overflow == 1 and plan.overflow[1] == passes[4] and plan.rows[3].fits == true and plan.rows[4].fits == false,
			string.format("%d of %d do not fit", #plan.overflow, #passes))
		check("spec.limit = false plans every pass", Capture.plan({ duration = 2, limit = false }, passes, 1).fits == true and Capture.plan({ duration = 2, limit = 6 }, passes, 1).overflow[1] == passes[2])
		check("spec.gap is the default gap of every pass", math.abs(Capture.plan({ duration = 2, gap = 1 }, { {}, { gap = 0 } }, 0).seconds - 6.2) < 1e-6)
		-- VFXCapture.stress (1.1.0): the peak is sampled while the effect plays, and the result names its frame rate.
		-- The play below shows its instances 0.15 s after the trigger, as a staged effect does.
		local function latePlay() task.delay(0.15, function() T.spawnOnce(T.ORIGIN * CFrame.new(0, 0, -20)) end) end
		local st = Capture.stress(latePlay, 1, 0, dur + 0.45, { live })
		check("stress samples the peak after the trigger", st.peak.instances > st.before.instances and st.peakAtTriggers.instances == st.before.instances and st.samples >= 5 and st.leakedInstances == 0,
			string.format("before %d, at the trigger %d, sampled peak %d at %.2f s, %d samples of %.3f ms", st.before.instances, st.peakAtTriggers.instances, st.peak.instances, st.peakAt, st.samples, st.sampleMs))
		check("stress carries the baseline and the frame rate of its own session", type(st.baseline) == "table" and st.baseline.frames > 5 and st.baseline.fps > 1 and st.fps > 1 and type(st.capChanged) == "boolean",
			string.format("baseline %.0f fps (cap %s), run %.0f fps (cap %s)", st.baseline and st.baseline.fps or 0, tostring(st.baseline and st.baseline.cap), st.fps, tostring(st.cap)))
		local st0 = Capture.stress(latePlay, 1, 0, dur + 0.45, { live }, { sample = false, baseline = 0 })
		check("stress with sample = false counts at the triggers only, as 1.0.0 did", st0.samples == 0 and st0.peak.instances == st0.peakAtTriggers.instances and st0.baseline == nil and st0.leakedInstances == 0,
			string.format("peak %d, before %d", st0.peak.instances, st0.before.instances))
	else
		table.insert(lines, "skip  capture plan checks (VFXCapture did not load)")
	end

	-- runtime templates (present when the runtime model was installed whole)
	local templates = script.Parent.Parent:FindFirstChild("Templates")
	local projModule = templates and templates:FindFirstChild("ProjectileEffect")
	local okProj, Proj = pcall(function() return require(projModule) end)
	if projModule and okProj and type(Proj) == "table" then
		-- ProjectileEffect.reset clears what a shot leaves behind (kit patch 9: the launch and impact bursts and the
		-- fading body used to finish on their own)
		Proj.build()
		local base = #live:GetChildren()
		local from = T.ORIGIN.Position + Vector3.new(0, 2, 30)
		Proj.fire(from, from + Vector3.new(0, 0, 100), { feel = false })
		task.wait(0.1)
		local flying = #live:GetChildren()
		Proj.reset()
		check("ProjectileEffect.reset with a shot in flight leaves nothing behind", flying >= base + 2 and #live:GetChildren() == base, string.format("%d roots in flight, %d after reset (start %d)", flying, #live:GetChildren(), base))
		local wall = Instance.new("Part")
		wall.Name = "KitSelfTestWall"
		wall.Anchored = true
		wall.Size = Vector3.new(16, 16, 1)
		wall.CFrame = CFrame.new(from + Vector3.new(0, 0, 22))
		wall.Parent = workspace
		local hitDone, hitInst = false, nil
		Proj.fire(from, from + Vector3.new(0, 0, 100), { feel = false, onHit = function(_, _, hitPart) hitDone, hitInst = true, hitPart end })
		local tw = os.clock()
		while not hitDone and os.clock() - tw < 1.5 do task.wait() end
		task.wait(0.05)
		local afterHit = #live:GetChildren()
		Proj.reset()
		check("ProjectileEffect.reset after a hit clears the impact, the launch and the fading body", hitInst == wall and afterHit >= base + 2 and #live:GetChildren() == base, string.format("hit %s, %d roots after the hit, %d after reset (start %d)", tostring(hitInst), afterHit, #live:GetChildren(), base))
		wall:Destroy()
		-- 1.1.0: the body loop of a slowed shot is slowed too (1.0.0 started it without a speed)
		local function emitterNamed(root: Instance?, name: string): ParticleEmitter?
			for _, d in ipairs(root and root:GetDescendants() or {}) do
				if d:IsA("ParticleEmitter") and d.Name == name then return d end
			end
			return nil
		end
		local tplCore = emitterNamed(Proj.build(), "Core")
		local slowShot = Proj.fire(from, from + Vector3.new(0, 0, 100), { feel = false, timeScale = 0.25 })
		task.wait(0.05)
		local liveCore = emitterNamed(type(slowShot) == "table" and slowShot.body or nil, "Core")
		check("ProjectileEffect slows the body loop of a slowed shot", tplCore ~= nil and liveCore ~= nil and math.abs(liveCore.TimeScale - tplCore.TimeScale * 0.25) < 1e-3,
			(tplCore and liveCore) and string.format("TimeScale %.3f (template %.3f)", liveCore.TimeScale, tplCore.TimeScale) or "no body")
		Proj.reset()
	else
		table.insert(lines, "skip  ProjectileEffect.reset checks (VFXSkill.Templates.ProjectileEffect is not installed)")
	end
	local seqModule = templates and templates:FindFirstChild("SequenceEffect")
	local okSeq, Seq = pcall(function() return require(seqModule) end)
	if seqModule and okSeq and type(Seq) == "table" then
		-- 1.1.0: a stage loop of a slowed sequence runs at the cast's speed (1.0.0 started it without a speed, so the
		-- loop stages of a 0.25x review pass ran at real speed)
		local function puffsOf(root: Instance): ParticleEmitter?
			for _, d in ipairs(root:GetDescendants()) do
				if d:IsA("ParticleEmitter") and d.Name == "InPuffs" then return d end
			end
			return nil
		end
		local tplPuffs = puffsOf(Seq.build())
		local base = #live:GetChildren()
		local sh = Seq.play(T.ORIGIN * CFrame.new(0, 0, 40), { speed = 0.25, feel = false })
		task.wait(0.15)
		local livePuffs = puffsOf(live)
		check("SequenceEffect runs its stage loops at the cast's speed", tplPuffs ~= nil and livePuffs ~= nil and math.abs(livePuffs.TimeScale - tplPuffs.TimeScale * 0.25) < 1e-3,
			(tplPuffs and livePuffs) and string.format("TimeScale %.3f (template %.3f)", livePuffs.TimeScale, tplPuffs.TimeScale) or "no gather stage in the live folder")
		sh:Cancel()
		check("a cancelled slow sequence leaves nothing behind", #live:GetChildren() == base, string.format("%d roots (start %d)", #live:GetChildren(), base))
	else
		table.insert(lines, "skip  SequenceEffect speed checks (VFXSkill.Templates.SequenceEffect is not installed)")
	end
	local persModule = templates and templates:FindFirstChild("PersistentEffect")
	local okPers, Pers = pcall(function() return require(persModule) end)
	local stage = workspace:FindFirstChild("VFXDemoStage")
	local caster = stage and stage:FindFirstChild("Caster")
	if persModule and okPers and type(Pers) == "table" and caster and caster:FindFirstChildOfClass("Humanoid") then
		-- PersistentEffect dresses the character's own limbs; a held weapon gets a cell only when the caller names it
		Pers.build()
		local limbs, props = 0, {}
		local hum = caster:FindFirstChildOfClass("Humanoid")
		for _, c in ipairs(caster:GetChildren()) do
			if c:IsA("BasePart") and c.Name ~= "HumanoidRootPart" and c.Name ~= "Head" and c.Transparency < 1 then
				if hum:GetLimb(c) ~= Enum.Limb.Unknown then limbs += 1 else table.insert(props, c) end
			end
		end
		local function cellsOf(handle)
			local n, onProp = 0, false
			for _, c in ipairs(handle.instance:GetChildren()) do
				if string.sub(c.Name, 1, 5) == "Cell_" then
					n += 1
					for _, p in ipairs(props) do
						if c.Name == "Cell_" .. p.Name then onProp = true end
					end
				end
			end
			return n, onProp
		end
		local ph = Pers.start(caster, { quality = 3 })
		local nCells, onProp = cellsOf(ph)
		check("PersistentEffect dresses the character's own limbs only", limbs > 0 and nCells == limbs and not onProp, string.format("%d cells for %d limbs, %d held part(s) on the rig", nCells, limbs, #props))
		local eLive, eFx = Kit.estimate(ph.instance, 3), Pers.estimate(caster, 3)
		local eMain = Kit.estimate(Pers.build(), 3)
		check("PersistentEffect.estimate counts the skin cells like the live instance", eFx.emitters == eLive.emitters and eFx.emitters > eMain.emitters and math.abs(eFx.peakParticles - eLive.peakParticles) <= 1,
			string.format("emitters %d (live %d, main template alone %d), peak particles %d (live %d, main alone %d)", eFx.emitters, eLive.emitters, eMain.emitters, eFx.peakParticles, eLive.peakParticles, eMain.peakParticles))
		ph:Stop(true)
		if #props > 0 then
			local ph2 = Pers.start(caster, { quality = 3, skinExtra = props })
			local n2, onProp2 = cellsOf(ph2)
			check("opts.skinExtra dresses the named parts too", n2 == limbs + #props and onProp2, string.format("%d cells", n2))
			ph2:Stop(true)
		end
		check("PersistentEffect leaves nothing behind after a hard stop", #live:GetChildren() == 0, tostring(#live:GetChildren()))
	else
		table.insert(lines, "skip  PersistentEffect skin checks (needs VFXSkill.Templates.PersistentEffect and Workspace.VFXDemoStage.Caster)")
	end

	-- what this run leaves behind and prints on purpose, said in the report so nobody reads it as a defect
	local effects = script.Parent.Parent:FindFirstChild("Effects")
	local left = {}
	for _, c in ipairs(effects and effects:GetChildren() or {}) do
		if string.sub(c.Name, 1, 9) == "TEMPLATE-" then table.insert(left, c.Name) end
	end
	if #left > 0 then
		table.sort(left)
		table.insert(lines, string.format("note  the starter templates built their effect templates in VFXSkill.Effects for this session: %s (in a Play session they are gone at Stop)", table.concat(left, ", ")))
	end
	table.insert(lines, "note  one warning in the Output belongs to this test (the axis check): [VFXKit] Trail \"AxisProbe\" uses caustic_strip ...")
	table.insert(lines, 1, string.format("VFXKit %s self test: %d checks, %d failed", Kit.VERSION, checks, fails))
	return table.concat(lines, "\n")
end

--[[ The capture harness itself, on the client in Play mode (about 8 s; it shows the HUD and the slate, parks the avatar
	like any film, and gives the camera back at the end):

		return require(game.ReplicatedStorage.VFXSkill.Testing.KitSelfTest).runCapture()

	Checks that film leaves out and returns the passes that do not fit its limit, that a gap is waited, that the
	residue note is written when the template is known, and that the camera is held during the first pass. ]]
function T.runCapture(): string
	local Capture = require(script.Parent.Parent.VFXCapture)
	local Preview = require(script.Parent.Parent.VFXPreview)
	local lines, checks, fails = {}, 0, 0
	local function check(name: string, ok: boolean, detail: string?)
		checks += 1
		if not ok then fails += 1 end
		table.insert(lines, string.format("%s  %s%s", ok and "ok  " or "FAIL", name, detail and ("  [" .. detail .. "]") or ""))
	end
	local fx = T.template()
	local dur = Kit.duration(fx)
	local played, camOff = {}, {}
	local cam = workspace.CurrentCamera
	local spec = {
		key = "KIT-SELFTEST", centre = T.ORIGIN.Position, radius = 6, duration = 0.3, template = fx, preload = { fx },
		limit = 6.5, -- room for the first three passes of the list below, not for the fourth
		play = function(o)
			table.insert(played, { label = o.pass.label, at = os.clock() })
			-- the harness aimed before the trigger: the camera must sit on its pose now and one frame later
			local wantCf = Preview._camCF
			RunService.RenderStepped:Wait()
			table.insert(camOff, wantCf and (cam.CFrame.Position - wantCf.Position).Magnitude or math.huge)
			Kit.spawn(fx, T.ORIGIN)
		end,
	}
	local passes = {
		{ view = "wide", label = "a", hold = 0.1 },    -- 0.25 + 0.3 + 0.1 = 0.65 s
		{ view = "close", label = "b", hold = 0.1 },   -- triggered 0.65 s after a: a's layers (0.9 s) are still alive
		{ view = "close", label = "c", gap = 1.0 },    -- 1.0 + 0.25 + 0.3 + 0.35: triggered 1.65 s after b, b is gone
		{ view = "wide", label = "d", span = 8 },      -- 8.6 s: cannot end inside the limit
	}
	local t0 = os.clock()
	local log, rest = Capture.film(spec, passes)
	local took = os.clock() - t0
	Preview.releaseCamera()
	local plan = Capture.lastPlan
	check("film leaves out the pass that would end after the limit", #played == 3 and played[3].label == "c", string.format("%d of %d played, film took %.1f s (setup %.1f s, limit %.1f s)", #played, #passes, took, plan and plan.setup or -1, spec.limit))
	check("film returns the passes it did not film", type(rest) == "table" and #rest == 1 and rest[1] == passes[4] and plan ~= nil and plan.overflow[1] == passes[4])
	check("the log says so in lines the sheet tools skip", string.find(log, "NOT FILMED: 1 of 4 passes", 1, true) ~= nil and string.find(log, "NOT FILMED: pass 4 (d)", 1, true) ~= nil)
	local segs, bare, endSeen, bad = 0, 0, false, false
	for line in string.gmatch(log, "[^\n]+") do
		local pipes = select(2, string.gsub(line, "|", ""))
		if pipes >= 6 then
			if endSeen then bad = true end -- a segment line after END would confuse the processor
			if string.sub(line, 1, 4) == "END|" then endSeen = true else segs += 1 end
		elseif pipes == 0 then
			bare += 1
		else
			bad = true
		end
	end
	check("log = one line per filmed pass, END, then notes without a pipe", segs == 3 and endSeen and not bad and bare >= 4, string.format("%d pass lines, %d notes", segs, bare))
	check("a pass with gap = 1 starts a second later", #played == 3 and (played[3].at - played[2].at) - (played[2].at - played[1].at) > 0.9, #played == 3 and string.format("a to b %.2f s, b to c %.2f s", played[2].at - played[1].at, played[3].at - played[2].at) or "")
	local noteB = string.find(log, "NOTE residue: pass 2 (b)", 1, true) ~= nil
	local noteC = string.find(log, "NOTE residue: pass 3 (c)", 1, true) ~= nil
	check("residue note for the pass that follows back to back, none after the gap", noteB and not noteC, string.format("effect %.2f s; note on b %s, on c %s", dur, tostring(noteB), tostring(noteC)))
	local worst = 0
	for _, d in ipairs(camOff) do worst = math.max(worst, d) end
	check("the camera is held from the first pass of the first film on", #camOff == 3 and worst < 0.01, string.format("worst offset %.3f studs", worst))
	local fits = Capture.plan({ duration = 0.3, limit = 22 }, passes, plan and plan.setup or 1)
	check("the same list fits the default limit", fits.fits == true and #fits.overflow == 0, string.format("%.1f s", fits.total))
	task.wait(dur + 0.3)
	table.insert(lines, 1, string.format("VFXCapture self test: %d checks, %d failed", checks, fails))
	table.insert(lines, "--- the log film returned ---")
	table.insert(lines, log)
	return table.concat(lines, "\n")
end

--[[ Edit-mode checks (command bar or execute_luau in Edit; DemoStage builds real mannequins, which a Play client
	cannot).  Builds a scratch stage under another name 300 studs away and deletes it again; the real stage is not
	touched.  katana = the katana template (default ReplicatedStorage.VFXSkill.Props.Katana).

		return require(game.ReplicatedStorage.VFXSkill.Testing.KitSelfTest).runEdit()

	It requires a fresh clone of DemoStage, so it tests the DemoStage that is installed now even though Edit mode
	keeps required modules cached. ]]
function T.runEdit(katana: Instance?): string
	local VFXSkill = script.Parent.Parent
	local lines, checks, fails = {}, 0, 0
	local function check(name: string, ok: boolean, detail: string?)
		checks += 1
		if not ok then fails += 1 end
		table.insert(lines, string.format("%s  %s%s", ok and "ok  " or "FAIL", name, detail and ("  [" .. detail .. "]") or ""))
	end
	local props = VFXSkill:FindFirstChild("Props")
	katana = katana or (props and props:FindFirstChild("Katana"))
	local Stage = require(VFXSkill.Demos.DemoStage:Clone())
	Stage.NAME = "KitSelfTestStage"
	local old = workspace:FindFirstChild(Stage.NAME)
	if old then old:Destroy() end
	local origin = CFrame.new(300, 0, 300)
	local s1 = Stage.build({ origin = origin })
	local n1 = #s1:GetDescendants()
	check("stage built without a katana has none", s1.Caster:FindFirstChild("Katana") == nil)
	local s2 = Stage.build({ origin = origin })
	check("a second build keeps the stage as it is", s2 == s1 and #s1:GetDescendants() == n1, string.format("%d instances", #s1:GetDescendants()))
	if katana then
		local s3 = Stage.build({ origin = origin, katana = katana })
		local k = s1.Caster:FindFirstChild("Katana")
		local hand = s1.Caster:FindFirstChild("RightHand")
		local grip = hand and hand:FindFirstChild("Grip")
		check("a build with a katana on a standing stage gives the caster the katana", s3 == s1 and k ~= nil and grip ~= nil and grip:IsA("Motor6D") and grip.Part1 == k
			and k:FindFirstChild("BladeBase") ~= nil and k:FindFirstChild("BladeMid") ~= nil and k:FindFirstChild("BladeTip") ~= nil)
		-- the same pose as a stage built with the katana from the start
		Stage.NAME = "KitSelfTestStageB"
		local fresh = Stage.build({ origin = origin * CFrame.new(20, 0, 0), katana = katana })
		local kf = fresh.Caster:FindFirstChild("Katana")
		local relLate = k and hand.CFrame:ToObjectSpace(k.CFrame)
		local relFresh = kf and fresh.Caster.RightHand.CFrame:ToObjectSpace(kf.CFrame)
		local same = relLate ~= nil and relFresh ~= nil and (relLate.Position - relFresh.Position).Magnitude < 1e-3 and relLate.LookVector:Dot(relFresh.LookVector) > 0.99999 and relLate.UpVector:Dot(relFresh.UpVector) > 0.99999
		check("the katana added later sits in the hand like one built with the stage", same, relLate and relFresh and string.format("offset %.4f studs", (relLate.Position - relFresh.Position).Magnitude) or "missing")
		fresh:Destroy()
		Stage.NAME = "KitSelfTestStage"
		local n3 = #s1:GetDescendants()
		Stage.build({ origin = origin, katana = katana })
		local count = 0
		for _, c in ipairs(s1.Caster:GetChildren()) do
			if c.Name == "Katana" then count += 1 end
		end
		check("a third build adds no second katana", count == 1 and #s1:GetDescendants() == n3, string.format("%d katana, %d instances", count, #s1:GetDescendants()))
	else
		table.insert(lines, "skip  katana checks (no VFXSkill.Props.Katana: run VFXInstall.content())")
	end
	s1:Destroy()
	table.insert(lines, 1, string.format("VFXKit Edit-mode self test: %d checks, %d failed", checks, fails))
	return table.concat(lines, "\n")
end

return T
