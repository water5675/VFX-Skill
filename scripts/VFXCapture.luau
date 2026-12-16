--!nonstrict
--[[
	VFXCapture: films an effect for review (client side, Play mode), on top of VFXPreview's camera / HUD / slate.
	Part of the roblox-high-end-vfx-creator skill.  See testing/capture-workflow.md.

	The Studio recorder stops at 30 s, so one call films one batch of passes that fits in about 22 s.

	local Capture = require(ReplicatedStorage.VFXSkill.VFXCapture)
	return Capture.film({
		key = "DEMO-SLASH",                 -- label used in file names
		centre = Vector3.new(0, 4, 0),      -- what the camera looks at (or a function returning it)
		radius = 9,                         -- rough size of the effect in studs
		duration = 1.6,                     -- seconds one play needs (or returned by play)
		play = function(o) ... end,         -- triggers the effect once; o.slow is the slow-motion factor (1 = normal)
		reset = function(pass) ... end,     -- optional: put everything back before the next pass (pass = the pass about
		                                    -- to be filmed, nil for the final clean-up call)
		frame = casterCFrame,               -- optional: view names become relative to it (front = facing the caster);
		                                    -- without it "front" and "close" are world directions and may film a back
		preload = templateOrList,           -- optional: instances whose textures load before the slate
		                                    -- (default: every template in VFXSkill.Effects; false = skip)
		hide = { inst, ... },               -- optional: instances taken out of the picture for this capture (client side,
		                                    -- put back at the end), e.g. a stage prop standing in the effect's lane
		hideSpawn = true,                   -- optional: also hide every SpawnLocation directly under Workspace
		limit = 22,                         -- optional: seconds from this call that one recording holds (default C.LIMIT);
		                                    -- passes that would end later are not filmed but returned (see C.film)
		template = effectTemplate,          -- optional: Instance or list; the log then says where a pass was triggered
		                                    -- while the pass before could still be alive
		gap = 0,                            -- optional: seconds waited before every pass (a pass's own gap wins)
	}, {
		{ view = "wide" }, { view = "close" }, { view = "side" },
		{ view = "close", slow = 0.25, span = 0.8 },      -- slow motion of the first 0.8 s
		{ view = "wide", backdrop = "dark" }, { view = "wide", backdrop = "light" },
		{ view = "wide", dist = 60, label = "gameplay 60" },
		{ view = "wide", repeatN = 4, interval = 0.25, label = "overlap x4" },
		-- an exact camera (matching footage, or a pair shot that must not move between passes): world position, then
		-- either a point to look at or a direction; fov is the vertical field of view (default 60)
		{ cam = { pos = Vector3.new(41.7, 11.6, -19.3), dir = Vector3.new(-0.99, -0.13, 0), fov = 62.5 }, label = "ref A" },
	})
	-> text log, one line per pass: KEY|label|kind|t|dur|slow|dist   (feed it to testing/make_sheets.py)
	   After the END line the log may carry plain lines without "|" ("NOT FILMED ...", "NOTE residue ..."): read them,
	   the sheet tools skip them.  Capture.plan(spec, passes) gives the time table before you start the recorder.

	The picture has the viewport's aspect; to compare with footage of another aspect, crop afterwards
	(testing/video_board.py crops our frame to the reference window by default).
]]
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local P = require(script.Parent.VFXPreview)
local Kit = require(script.Parent.VFXKit)

local C = {}

C.VIEW_DIRS = {
	wide = Vector3.new(0.62, 0.34, 0.71), close = Vector3.new(0.55, 0.22, 0.80), side = Vector3.new(1, 0.12, 0.05),
	front = Vector3.new(0.05, 0.15, 1), back = Vector3.new(-0.1, 0.25, -1), top = Vector3.new(0.05, 1, 0.12),
	low = Vector3.new(0.7, 0.04, 0.7), player = Vector3.new(0.25, 0.35, 1),
}
C.VIEW_DIST = { wide = 2.6, close = 1.5, side = 2.2, front = 2.2, back = 2.4, top = 2.4, low = 2.0, player = 2.2 }

local function centreOf(spec): Vector3
	return type(spec.centre) == "function" and spec.centre() or spec.centre
end

-- spec.frame: optional CFrame; view directions are then relative to it (front = in front of the character)
local function aim(spec, pass)
	local c = centreOf(spec) + (pass.offset or Vector3.zero)
	if pass.cam then
		-- exact pose: nothing is derived from the view tables, the frame or the ground clamp
		local pos = pass.cam.pos
		local look = pass.cam.look or (pos + (pass.cam.dir or (c - pos)).Unit * 10)
		P.camera(pos, look, pass.cam.fov or pass.fov or 60)
		return (c - pos).Magnitude
	end
	local dir = (C.VIEW_DIRS[pass.view or "wide"] or C.VIEW_DIRS.wide).Unit
	if spec.frame then
		-- the frame's LookVector is -Z.  front / close / wide / side / low / top stand in front of the caster (they see
		-- its face); back and player stand behind it (over the shoulder: the attacker's own camera)
		local behind = pass.view == "player" or pass.view == "back"
		local z = behind and math.abs(dir.Z) or -math.abs(dir.Z)
		dir = spec.frame:VectorToWorldSpace(Vector3.new(dir.X, dir.Y, z))
	end
	local dist = pass.dist or (spec.radius * (C.VIEW_DIST[pass.view or "wide"] or 2.4) + 5)
	local pos = c + dir * dist
	if pos.Y < 1 and not spec.allowBelowGround then pos = Vector3.new(pos.X, 1, pos.Z) end
	P.camera(pos, c, pass.fov or 60)
	return dist
end

-- Load the textures of the effect before the first pass: in a fresh Play session the first play otherwise shows
-- blurred or missing textures.  spec.preload = Instance | { Instance } (default: VFXSkill.Effects), false = skip.
local function preload(spec)
	if spec.preload == false then return end
	local list = spec.preload
	if typeof(list) == "Instance" then list = { list } end
	if not list then
		local eff = script.Parent:FindFirstChild("Effects")
		list = eff and { eff } or {}
	end
	-- Kit.preload also loads the maps of Kit.surface layers, which PreloadAsync on the instances misses
	if #list > 0 then pcall(Kit.preload, list) end
end

-- Seconds from the film call to the end of the last pass that one recording holds safely.  The Studio recorder stops
-- 30 s after it was started and says nothing; about 8 s of that go to the delay between starting the recorder and the
-- film call.  spec.limit overrides it for one call (false = no limit: film everything, as before kit patch 9).
C.LIMIT = 22
-- What C.plan assumes for setup + slate when it is called before a film (film itself measures it; the first film of
-- a Play session takes longer because the textures are loaded then).
C.SETUP = 1

local function labelOf(pass, bd: string): string
	local slow = pass.slow or 1
	local n = pass.repeatN or 1
	return pass.label or ((pass.view or "wide") .. (slow ~= 1 and string.format(" slow %.2fx", slow) or "") .. (bd ~= "place" and (" bg=" .. bd) or "") .. (n > 1 and string.format(" x%d", n) or ""))
end

local function gapOf(spec, pass): number
	return pass.gap or spec.gap or 0
end

--[[ The time table of a pass list, without filming anything (works in Edit mode too).  Use it before you start the
	recorder; film calls it itself after the slate, with the setup time it measured.
		local plan = Capture.plan(spec, passes)
		plan.total      seconds from the film call to the end of the last pass (setup + every pass)
		plan.seconds    the passes alone;  plan.setup = the setup seconds assumed (C.SETUP) or measured
		plan.limit      spec.limit or C.LIMIT;  plan.fits = everything ends inside it
		plan.rows       per pass { index, label, seconds, start, stop, fits, pass }   (start / stop count from the call)
		plan.overflow   the passes (your own tables, in order) that end after the limit: film them in the next recording
	One pass takes  gap + 0.3 (only when the backdrop changes) + lead + (repeatN - 1) x interval + span / slow + hold. ]]
function C.plan(spec, passes, setup: number?)
	local limit = spec.limit
	if limit == nil then limit = C.LIMIT end
	if limit == false then limit = math.huge end
	local t0 = setup or C.SETUP
	local rows, overflow = {}, {}
	local t, current = t0, "place"
	for i, pass in ipairs(passes) do
		local bd = pass.backdrop or "place"
		local slow = pass.slow or 1
		local span = pass.span or spec.duration or 1
		local n = pass.repeatN or 1
		local s = gapOf(spec, pass) + (bd ~= current and 0.3 or 0) + (pass.lead or 0.25) + (n - 1) * (pass.interval or 0) + span / slow + (pass.hold or 0.35)
		current = bd
		local row = { index = i, label = labelOf(pass, bd), seconds = s, start = t, stop = t + s, fits = t + s <= limit, pass = pass }
		t += s
		rows[i] = row
		if not row.fits then table.insert(overflow, pass) end
	end
	return { setup = t0, seconds = t - t0, total = t, limit = limit, fits = #overflow == 0, rows = rows, overflow = overflow }
end

-- Longest time one play of the effect can still be on screen after its cue: the latest "last particle" over the
-- templates in spec.template (Instance | { Instance }).  nil when no template was named.
local function templateLife(spec, pass): (number?, string?)
	local list = (pass and pass.template) or spec.template -- 1.1.0 pass 2b: a pass that plays one phase names its own template
	if typeof(list) == "Instance" then list = { list } end
	if type(list) ~= "table" or #list == 0 then return nil end
	local longest, name = 0, ""
	for _, t in ipairs(list) do
		local ok, d = pcall(Kit.duration, t)
		if ok and type(d) == "number" and d >= longest then longest, name = d, t.Name end
	end
	return longest, name
end

-- Where a world point and a radius round it sit on the current camera: x, y, half-width, half-height as fractions
-- of the viewport, and whether the point is in front of the camera.
local function screenSpot(cam: Camera, centre: Vector3, radius: number)
	local vs = cam.ViewportSize
	local p = cam:WorldToViewportPoint(centre)
	local px = cam:WorldToViewportPoint(centre + cam.CFrame.RightVector * radius)
	local py = cam:WorldToViewportPoint(centre + cam.CFrame.UpVector * radius)
	return p.X / vs.X, p.Y / vs.Y, math.abs(px.X - p.X) / vs.X, math.abs(py.Y - p.Y) / vs.Y, p.Z > 0
end

-- "NOTE pair" line of one pass: both subjects' screen points and one rectangle each, same size, as the --ours / --ref
-- arguments of testing/pair_metrics.py.  pair = { ours = { centre = Vector3 | function, radius = studs },
-- ref = { centre, radius }, margin = 1.15 }.  A proposal from the centres and radii you gave: check the boxes on the
-- bare frame before you trust a number (testing/visual-review.md section 1b).
local function pairNote(index: number, label: string, pair): string
	local cam = workspace.CurrentCamera
	local function one(s)
		local c = s.centre
		if type(c) == "function" then c = c() end
		return screenSpot(cam, c, s.radius or 4)
	end
	local ox, oy, ow, oh, oFront = one(pair.ours)
	local rx, ry, rw, rh, rFront = one(pair.ref)
	local m = pair.margin or 1.15
	local hx, hy = math.max(ow, rw) * m, math.max(oh, rh) * m
	local function box(x, y)
		return string.format("%.3f,%.3f,%.3f,%.3f", math.clamp(x - hx, 0, 1), math.clamp(y - hy, 0, 1), math.clamp(x + hx, 0, 1), math.clamp(y + hy, 0, 1))
	end
	local warnings = ""
	if not (oFront and rFront) then warnings ..= " (a subject is behind the camera)" end
	if math.abs(ox - rx) < 2 * hx and math.abs(oy - ry) < 2 * hy then warnings ..= " (the boxes overlap: move the camera back or give smaller radii)" end
	if ox - hx < 0 or ox + hx > 1 or rx - hx < 0 or rx + hx > 1 or oy - hy < 0 or oy + hy > 1 or ry - hy < 0 or ry + hy > 1 then
		warnings ..= " (a box is cut by the frame)"
	end
	return string.format("NOTE pair: pass %d (%s) ours at %.3f,%.3f ref at %.3f,%.3f half %.3f,%.3f%s: --ours %s --ref %s",
		index, (string.gsub(label, "|", "/")), ox, oy, rx, ry, hx, hy, warnings, box(ox, oy), box(rx, ry))
end

--[[ Times for a pass that puts our hit and a reference's hit on the same moment (1.1.0 pass 2b).

	C.pairWindow({ ours = 4.40, ref = 1.03, before = 0.3, after = 1.0 })
	  ours    effect time of our hit (seconds after our cue)
	  ref     the reference's own time from its trigger to its hit
	  before  seconds of picture before the reference is triggered (default 0.3)
	  after   seconds of picture after the common hit (default 1)
	-> { from, oursAt, refAt, hit, span }      effect seconds at 1x
	  from    effect time of ours at which the pass starts it (your module's `from` / `startAt`)
	  oursAt  seconds after the pass's trigger at which ours starts (0 unless the reference needs the longer run-up)
	  refAt   seconds after the pass's trigger at which the reference is triggered (= before)
	  hit     seconds after the pass's trigger at which both hit
	  span    the pass's span

	The rule it encodes: the reference must be triggered at (our hit - its own time to its hit), so a pass may start
	ours no later than that: from <= ours - ref.  A reference-only pass uses the same from and refAt; with a later
	`from` its hit falls outside the pass (sixth demo, feedback 7). ]]
function C.pairWindow(o)
	local ours, ref = math.max(0, o.ours or 0), math.max(0, o.ref or 0)
	local before, after = o.before or 0.3, o.after or 1
	local hit = ref + before
	return {
		from = math.max(0, ours - hit),
		oursAt = math.max(0, hit - ours),
		refAt = before,
		hit = hit,
		span = hit + after,
	}
end

--[[ Films the passes.  Returns the log text; when passes did not fit (below) it returns the log AND those passes.

	Recording length: after the slate, film adds up the pass list (C.plan, with the setup time it measured).  Passes
	that would end later than spec.limit seconds after the call (default C.LIMIT = 22) are NOT filmed, because the
	recorder would cut them without a word.  film then warns in the Output, appends "NOT FILMED" lines to the log text
	(they hold no "|", so the sheet tools skip them) and returns those passes as a second value (also in
	C.lastPlan.overflow): film them in a new recording.  spec.limit = false films everything, whatever the length.

	Residue: passes play back to back, so what the pass before left alive (smoke, mist, embers) is in the first cells
	of the next sheet.  pass.gap (seconds, default spec.gap or 0) waits before a pass, on the camera of the pass
	before, and only then resets and moves on.  With spec.template = the effect's template(s) the log gets a
	"NOTE residue" line for every pass that was triggered while the pass before could still be alive, with the gap
	that clears it.  The note counts the longest template named: a pass that plays one phase only says so with
	pass.template (Instance or list; it replaces spec.template for that pass), and spec.resetCancels = true (your
	reset cancels every handle hard, nothing survives it) switches the notes off.  Without either the note can
	overstate (measured in pass 2a: a 0.8 s phase reported with the 2.3 s finish template).

	Pair passes: spec.pair or pass.pair = { ours = { centre = Vector3 | function, radius = studs }, ref = { centre,
	radius }, margin = 1.15 } adds a "NOTE pair" line per pass with both subjects' screen points and one rectangle
	each, written as the --ours / --ref arguments of testing/pair_metrics.py.  C.pairWindow gives the times. ]]
function C.film(spec, passes)
	local tCall = os.clock()
	P.setup()
	P.unisolate()
	if spec.isolate then P.isolate(spec.isolate) end
	-- spec.hide / spec.hideSpawn: out of the picture until the P.unisolate() at the end of this call
	local hide = {}
	for _, inst in ipairs(spec.hide or {}) do table.insert(hide, inst) end
	if spec.hideSpawn then
		for _, c in ipairs(workspace:GetChildren()) do
			if c:IsA("SpawnLocation") then table.insert(hide, c) end
		end
	end
	for _, inst in ipairs(hide) do
		if typeof(inst) == "Instance" and inst.Parent then
			table.insert(P._hidden, { inst = inst, parent = inst.Parent })
			inst.Parent = nil
		end
	end
	P.backdrop("place")
	preload(spec)
	task.wait(0.2)
	P.hud("SLATE")
	P.slate()
	-- the time table, now that the setup time is known: what cannot be on the recording is not filmed, and said so
	local plan = C.plan(spec, passes, os.clock() - tCall)
	C.lastPlan = plan
	local notes = {}
	if not plan.fits then
		local first = plan.rows[#passes - #plan.overflow + 1]
		table.insert(notes, string.format("NOT FILMED: %d of %d passes do not fit in one recording (the list needs %.1f s from the film call, setup %.1f s included; limit %.1f s)",
			#plan.overflow, #passes, plan.total, plan.setup, plan.limit))
		for i = first.index, #passes do
			local row = plan.rows[i]
			table.insert(notes, string.format("NOT FILMED: pass %d (%s) needs %.1f s and would end at %.1f s", row.index, (string.gsub(row.label, "|", "/")), row.seconds, row.stop))
		end
		table.insert(notes, "NOT FILMED: film them in a new recording (film returns them as its second value; VFXCapture.lastPlan.overflow holds them too), or set spec.limit")
		warn("[VFXCapture] " .. table.concat(notes, "\n[VFXCapture] "))
	end
	local life, lifeName -- of the pass before (its own template when it named one)
	local lastTrigger, lastSlow -- real clock of the last trigger of the pass before, and its slow factor
	local current = "place"
	for index, pass in ipairs(passes) do
		if not plan.rows[index].fits then break end
		local gap = gapOf(spec, pass)
		if gap > 0 then task.wait(gap) end -- on the camera of the pass before: its residue dies in view
		local bd = pass.backdrop or "place"
		if bd ~= current then
			P.backdrop(bd)
			current = bd
			task.wait(0.3)
		end
		if spec.reset then spec.reset(pass) end
		local dist = aim(spec, pass)
		task.wait(pass.lead or 0.25)
		local slow = pass.slow or 1
		local span = pass.span or spec.duration or 1
		local n = pass.repeatN or 1
		local interval = pass.interval or 0
		local dur = span / slow + (n - 1) * interval + (pass.hold or 0.35)
		local label = labelOf(pass, bd)
		P.hud(string.format("%s %s d=%.0f", spec.key, label, dist))
		P.mark(spec.key, label, { kind = pass.kind or (spec.loop and "steady" or "burst"), dur = dur, slow = slow, dist = dist })
		local triggers = not spec.loop or pass.trigger
		local pair = pass.pair or spec.pair
		if type(pair) == "table" and pair.ours and pair.ref then
			local okPair, line = pcall(pairNote, index, label, pair)
			table.insert(notes, okPair and line or ("NOTE pair: pass " .. index .. " could not be measured: " .. tostring(line)))
		end
		if life and lastTrigger and not spec.loop and not spec.resetCancels then
			local left = life / lastSlow - (os.clock() - lastTrigger)
			if left > 0.05 then
				table.insert(notes, string.format("NOTE residue: pass %d (%s) was triggered while the pass before could still be alive for %.2f s (the longest layer of %s ends %.2f s after its cue%s): add gap = %.1f to this pass, or do not read its first cells as the start",
					index, (string.gsub(label, "|", "/")), left, (string.gsub(lifeName, "|", "/")), life, lastSlow ~= 1 and string.format(", played at %.2fx", lastSlow) or "", math.ceil(left * 10) / 10))
			end
		end
		if triggers then
			for i = 1, n do
				task.spawn(spec.play, { slow = slow, index = i, pass = pass })
				if i < n then task.wait(interval) end
			end
			lastTrigger, lastSlow = os.clock(), slow
			life, lifeName = templateLife(spec, pass)
		end
		if pass.during then task.spawn(pass.during, dur) end
		task.wait(span / slow + (pass.hold or 0.35))
	end
	P.mark("END", "end", { kind = "end", dur = 0 })
	if spec.reset then spec.reset() end
	P.unisolate()
	P.backdrop("place")
	P.hud("DONE")
	local out = {}
	for _, m in ipairs(P.log) do
		table.insert(out, string.format("%s|%s|%s|%.3f|%.3f|%s|%s", m.key, m.label, m.kind, m.t, m.dur or 0, tostring(m.slow or 1), tostring(m.dist and math.floor(m.dist) or 0)))
	end
	-- notes come after the END line and hold no "|": make_sheets.py and phase_board.py skip such lines
	for _, line in ipairs(notes) do table.insert(out, line) end
	local text = table.concat(out, "\n")
	if #plan.overflow > 0 then return text, plan.overflow end
	return text
end

local function countUnder(root: Instance)
	local r = { instances = 0, emitters = 0, enabledEmitters = 0, beams = 0, trails = 0, lights = 0 }
	for _, d in ipairs(root:GetDescendants()) do
		r.instances += 1
		if d:IsA("ParticleEmitter") then
			r.emitters += 1
			if d.Enabled then r.enabledEmitters += 1 end
		elseif d:IsA("Beam") then
			r.beams += 1
		elseif d:IsA("Trail") then
			r.trails += 1
		elseif d:IsA("Light") then
			r.lights += 1
		end
	end
	return r
end
C.count = countUnder

-- The frame rates Studio and the player cap at.  A median frame time within 4 % of one of them reads as "the cap
-- is on": frame times then show missed frames, not headroom.
C.CAPS = { 30, 60, 120, 144, 165, 240 }

-- frames per second from a median frame time, and the cap it sits on (nil = none of C.CAPS: the machine is the limit)
local function capOf(ms: number): (number, number?)
	if ms <= 0 then return 0, nil end
	local fps = 1000 / ms
	for _, cap in ipairs(C.CAPS) do
		if math.abs(fps - cap) / cap <= 0.04 then return fps, cap end
	end
	return fps, nil
end

local function frameStats(frames)
	table.sort(frames)
	local sum = 0
	for _, f in ipairs(frames) do sum += f end
	local function pct(p) return frames[math.max(1, math.floor(#frames * p))] or 0 end
	local r = { frames = #frames, frameMsAvg = sum / math.max(1, #frames), frameMsP50 = pct(0.5), frameMsP95 = pct(0.95), frameMsMax = frames[#frames] or 0 }
	r.fps, r.cap = capOf(r.frameMsP50)
	return r
end

--[[ Repeat / overlap / cleanup check without video.
	play()           triggers the effect once
	n, interval      how many times and how far apart (interval shorter than the effect = overlapping plays)
	settle           seconds to wait after the last trigger before the "after" count (>= effect duration)
	roots            instances whose descendants are counted before / peak / after (default workspace)
	opts             optional (1.1.0):
	                   sample    seconds between counts while the effect plays and settles (default 0.1; false = count
	                             only at the triggers, as 1.0.0 did)
	                   baseline  seconds of frame times measured BEFORE the first trigger, in this call, so the result
	                             carries the frame rate it must be read against (default 0.5; 0 = none)
	Returns a table: counts before / peak / after, frame time stats while it ran, memory before / after.
	A clean effect ends with after == before and no enabled emitters left behind.

	What changed in 1.1.0, and why:
	  peak            now the highest count seen at a trigger OR at a sample.  1.0.0 counted only at the triggers, so a
	                  single cast reported peak = before (slash: +0 against a real +207; projectile +11 against +290).
	  peakAtTriggers  the 1.0.0 number, kept for comparison with older runs;  peakAt = seconds from the first trigger
	  samples         how many counts were taken;  sampleMs = what one count cost on average.  A count walks every
	                  root, so the frames that held one are longer: with thousands of instances under `roots` pass the
	                  effect's own folders (workspace.VFXKit_Live, the caster) instead of the whole Workspace, or read
	                  frame times from a run with sample = false.
	  baseline        { frames, frameMsP50, frameMsP95, fps, cap } of this session, before the effect
	  fps, cap        frames per second from the median frame time during the run, and the cap it sits on (one of
	                  C.CAPS within 4 %, nil = uncapped: the machine is the limit).  The cap differs between Play
	                  sessions (60 and 240 were both seen on one PC) and can change inside one (two stress cases left
	                  the 60 fps cap by themselves).  Compare a run only with a baseline of the same session and the
	                  same cap; `capChanged` = true when the run's cap is not the baseline's: then the frame times of
	                  this run say nothing, repeat it. ]]
function C.stress(play, n: number, interval: number, settle: number, roots, opts)
	roots = roots or { workspace }
	opts = opts or {}
	local sampleEvery = opts.sample
	if sampleEvery == nil then sampleEvery = 0.1 end
	local baseSeconds = opts.baseline
	if baseSeconds == nil then baseSeconds = 0.5 end
	local function total()
		local t = { instances = 0, emitters = 0, enabledEmitters = 0, beams = 0, trails = 0, lights = 0 }
		for _, r in ipairs(roots) do
			for k, v in pairs(countUnder(r)) do t[k] += v end
		end
		return t
	end
	local base = (type(baseSeconds) == "number" and baseSeconds > 0) and C.baseline(baseSeconds) or nil
	local before = total()
	local memBefore = Stats:GetTotalMemoryUsageMb()
	local frames = {}
	local conn = RunService.RenderStepped:Connect(function(dt) table.insert(frames, dt * 1000) end)
	local peak, peakAt = before, 0
	local peakTrig = before
	local t0 = os.clock()
	local samples, sampleCost = 0, 0
	local sampling = type(sampleEvery) == "number" and sampleEvery > 0
	local sampler
	if sampling then
		sampler = task.spawn(function()
			while true do
				task.wait(sampleEvery)
				local c0 = os.clock()
				local now = total()
				sampleCost += os.clock() - c0
				samples += 1
				if now.instances > peak.instances then peak, peakAt = now, c0 - t0 end
			end
		end)
	end
	for i = 1, n do
		task.spawn(play, { index = i })
		if interval > 0 then task.wait(interval) end
		if i % math.max(1, n // 6) == 0 then
			local now = total()
			if now.instances > peakTrig.instances then peakTrig = now end
			if now.instances > peak.instances then peak, peakAt = now, os.clock() - t0 end
		end
	end
	local now = total()
	if now.instances > peakTrig.instances then peakTrig = now end
	if now.instances > peak.instances then peak, peakAt = now, os.clock() - t0 end
	task.wait(settle)
	if sampler then pcall(task.cancel, sampler) end
	conn:Disconnect()
	local after = total()
	local fs = frameStats(frames)
	return {
		before = before, peak = peak, after = after,
		peakAtTriggers = peakTrig, peakAt = peakAt, samples = samples, sampleMs = samples > 0 and (sampleCost / samples * 1000) or 0,
		frames = fs.frames, frameMsAvg = (fs.frames > 0) and fs.frameMsAvg or 0, frameMsP50 = fs.frameMsP50, frameMsP95 = fs.frameMsP95, frameMsMax = fs.frameMsMax,
		fps = fs.fps, cap = fs.cap, baseline = base, capChanged = base ~= nil and base.cap ~= fs.cap,
		memBeforeMb = memBefore, memAfterMb = Stats:GetTotalMemoryUsageMb(),
		leakedInstances = after.instances - before.instances, leftEnabled = after.enabledEmitters - before.enabledEmitters,
	}
end

-- frame time baseline over `seconds` with nothing playing (compare with C.stress).  fps = frames per second from the
-- median frame time; cap = the frame cap it sits on (one of C.CAPS within 4 %), nil when uncapped.
function C.baseline(seconds: number)
	local frames = {}
	local conn = RunService.RenderStepped:Connect(function(dt) table.insert(frames, dt * 1000) end)
	task.wait(seconds)
	conn:Disconnect()
	return frameStats(frames)
end

return C
