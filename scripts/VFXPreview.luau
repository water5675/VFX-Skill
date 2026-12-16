--!nonstrict
--[[
VFXPreview: replay / reset / isolate / slow-motion harness for attribute-driven VFX.

Works in a Play-test client (recommended for captures) and in Edit mode (execute from the
command bar or an MCP execute call).  It never edits authored properties permanently:
TimeScale and Enabled are restored by :reset().

Trigger semantics (confirmed against the VFX Studio plugin's generated trigger code):
  EmitDelay    seconds to wait before this layer fires (default 0)
  EmitDuration if > 0: Enabled = true for that many seconds, then false (uses the authored Rate)
  EmitCount    otherwise: :Emit(EmitCount or 1)
Beams / Trails: enabled for EmitDuration (default 0.1 s) after EmitDelay.
Sounds: :Play() after EmitDelay (or the "Delay" attribute).
opts.semantics = "emitv2" reproduces the plugin's EmitVFXv2 loop instead (window AND burst).

Usage:
  local P = require(path.VFXPreview)
  P.setup()                                   -- HUD + scriptable camera (client only)
  P.camera(Vector3.new(..), Vector3.new(..))  -- hold the camera
  local run = P.play(root, { slow = 0.25, only = {"Slash"}, exclude = {"Smoke"} })
  task.wait(run.duration)
  P.reset(root)
]]
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local P = {}
P.log = {}
P.T0 = os.clock()
P._orig = {} -- [instance] = { TimeScale = n, Enabled = b }
P._session = 0
P._hidden = {}

local function isEffect(inst)
	return inst:IsA("ParticleEmitter") or inst:IsA("Beam") or inst:IsA("Trail")
end

-- path of inst relative to root, for name filters ("Attachment/Slash")
local function relPath(root, inst)
	local parts = {}
	local cur = inst
	while cur and cur ~= root do
		table.insert(parts, 1, cur.Name)
		cur = cur.Parent
	end
	return table.concat(parts, "/")
end

local function matches(list, root, inst)
	if type(list) == "function" then
		return list(inst, relPath(root, inst))
	end
	local rp = relPath(root, inst)
	for _, pat in ipairs(list) do
		if inst.Name == pat or string.find(rp, pat, 1, true) then
			return true
		end
	end
	return false
end

function P.collect(root, opts)
	opts = opts or {}
	local out = {}
	for _, d in ipairs(root:GetDescendants()) do
		if isEffect(d) or d:IsA("Sound") then
			local ok = true
			if opts.only and not matches(opts.only, root, d) then ok = false end
			if ok and opts.exclude and matches(opts.exclude, root, d) then ok = false end
			if ok then table.insert(out, d) end
		end
	end
	return out
end

local function remember(inst)
	if P._orig[inst] then return end
	local o = { Enabled = inst.Enabled }
	if inst:IsA("ParticleEmitter") then o.TimeScale = inst.TimeScale end
	P._orig[inst] = o
end

-- Estimated total duration of one play: max(delay + window + lifetime)
function P.duration(root, opts)
	opts = opts or {}
	local slow = opts.slow or 1
	local longest = 0
	for _, e in ipairs(P.collect(root, opts)) do
		if e:IsA("ParticleEmitter") then
			local delay = e:GetAttribute("EmitDelay") or 0
			local dur = e:GetAttribute("EmitDuration") or 0
			longest = math.max(longest, delay + math.max(dur, 0) + e.Lifetime.Max)
		end
	end
	return longest / slow
end

--[[ play(root, opts) -> run
opts.slow       0<slow<=1 slow-motion factor (sets ParticleEmitter.TimeScale, stretches cue times)
opts.only       list of names / path fragments, or function(inst, relPath) -> bool
opts.exclude    same, removed after `only`
opts.semantics  "codegen" (default) | "emitv2"
opts.countScale multiply EmitCount (quality tiers)
opts.sounds     play Sound instances too (default false)
]]
function P.play(root, opts)
	opts = opts or {}
	local slow = opts.slow or 1
	local sem = opts.semantics or "codegen"
	P._session += 1
	local session = P._session
	local list = P.collect(root, opts)
	local fired = 0
	for _, e in ipairs(list) do
		local delay = (e:GetAttribute("EmitDelay") or 0) / slow
		local dur = e:GetAttribute("EmitDuration")
		if e:IsA("ParticleEmitter") then
			remember(e)
			e.TimeScale = math.clamp((P._orig[e].TimeScale or 1) * slow, 0, 1)
			local count = e:GetAttribute("EmitCount")
			task.delay(delay, function()
				if P._session ~= session or not e.Parent then return end
				if sem == "emitv2" then
					e.Enabled = true
					task.delay((dur or 0) / slow, function()
						if e.Parent then e.Enabled = false end
					end)
					e:Emit(math.max(0, math.floor((count or 0) * (opts.countScale or 1) + 0.5)))
				elseif dur and dur > 0 then
					e.Enabled = true
					task.delay(dur / slow, function()
						if e.Parent and P._session == session then e.Enabled = false end
					end)
				else
					local n = count
					if n == nil or n <= 0 then n = 1 end
					e:Emit(math.max(1, math.floor(n * (opts.countScale or 1) + 0.5)))
				end
			end)
			fired += 1
		elseif e:IsA("Beam") or e:IsA("Trail") then
			if e:GetAttribute("EmitDelay") ~= nil or e:GetAttribute("EmitDuration") ~= nil or not e.Enabled then
				remember(e)
				task.delay(delay, function()
					if P._session ~= session or not e.Parent then return end
					e.Enabled = true
					task.delay(((dur and dur > 0) and dur or 0.1) / slow, function()
						if e.Parent and P._session == session then e.Enabled = P._orig[e].Enabled end
					end)
				end)
			end
		elseif e:IsA("Sound") and opts.sounds then
			task.delay((e:GetAttribute("Delay") or e:GetAttribute("EmitDelay") or 0) / slow, function()
				if P._session == session and e.Parent then e:Play() end
			end)
		end
	end
	local run = { session = session, started = os.clock(), duration = P.duration(root, opts), layers = fired }
	return run
end

-- Stop pending cues, clear live particles, restore authored Enabled / TimeScale.
function P.reset(root)
	P._session += 1
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			local o = P._orig[d]
			if o then
				d.Enabled = o.Enabled
				d.TimeScale = o.TimeScale
				P._orig[d] = nil
			end
			d:Clear()
		elseif d:IsA("Beam") or d:IsA("Trail") then
			local o = P._orig[d]
			if o then d.Enabled = o.Enabled; P._orig[d] = nil end
			if d:IsA("Trail") then d:Clear() end
		end
	end
end

-- Freeze / unfreeze the simulation for frame stepping (TimeScale 0 holds every live particle).
function P.freeze(root, frozen)
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("ParticleEmitter") then
			remember(d)
			d.TimeScale = frozen and 0 or (P._orig[d].TimeScale or 1)
		end
	end
end

-- Advance a frozen effect by dt seconds of simulation, then freeze again.
function P.step(root, dt)
	P.freeze(root, false)
	task.wait(dt)
	P.freeze(root, true)
end

-- Persistent effects: switch the authored-enabled layers on/off to observe startup and shutdown.
function P.setEnabled(root, on, opts)
	for _, e in ipairs(P.collect(root, opts)) do
		if isEffect(e) then
			remember(e)
			if P._orig[e].Enabled then e.Enabled = on end
		end
	end
end

-- Hide every other top-level Workspace child (client-side when called on a client).
function P.isolate(keep)
	P.unisolate()
	local keepSet = {}
	for _, k in ipairs(type(keep) == "table" and keep or { keep }) do keepSet[k] = true end
	local lp = Players.LocalPlayer
	for _, c in ipairs(workspace:GetChildren()) do
		-- VFXKit_Live is where Kit.spawn / Kit.loop put running effects: hiding it makes every effect played during the
		-- isolation invisible (new clones in a hidden folder draw nothing)
		local skip = keepSet[c] or c:IsA("Terrain") or c:IsA("Camera") or c.Name == "Baseplate" or c.Name == "VFXKit_Live"
			or (lp and c == lp.Character) or c:GetAttribute("VFXPreviewKeep")
		if not skip then
			for k in pairs(keepSet) do
				if k:IsDescendantOf(c) then skip = true end
			end
		end
		if not skip and (c:IsA("Model") or c:IsA("BasePart") or c:IsA("Folder")) then
			table.insert(P._hidden, { inst = c, parent = c.Parent })
			c.Parent = nil
		end
	end
end

function P.unisolate()
	for _, h in ipairs(P._hidden) do
		pcall(function() h.inst.Parent = h.parent end)
	end
	P._hidden = {}
end

---------------------------------------------------------------- capture helpers (client)
function P.setup()
	if P._gui then return end
	local lp = Players.LocalPlayer
	if not lp then return end
	local gui = Instance.new("ScreenGui")
	gui.Name = "VFXPreviewHUD"
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000
	gui.ResetOnSpawn = false
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0, 760, 0, 30)
	label.Position = UDim2.new(0, 170, 0, 0)
	label.BackgroundColor3 = Color3.new(0, 0, 0)
	label.BackgroundTransparency = 0.25
	label.TextColor3 = Color3.new(1, 1, 1)
	label.Font = Enum.Font.Code
	label.TextSize = 20
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = ""
	label.Parent = gui
	local slate = Instance.new("Frame")
	slate.Size = UDim2.fromScale(1, 1)
	slate.BackgroundColor3 = Color3.new(1, 1, 1)
	slate.BorderSizePixel = 0
	slate.Visible = false
	slate.ZIndex = 10
	slate.Parent = gui
	-- Real-time clock for the capture tools, bottom-left corner (10 % x 2 % of the screen): the top half is a bar that
	-- fills once per second, the bottom half is ten cells: white, black (signature), then the seconds as 8 bits, low
	-- bit first.  Time counts from the slate (P.T0).  make_sheets.py reads it on every video frame, so sheet
	-- timestamps stay exact even when the recorder's own clock falls behind under heavy particle load.
	local clock = Instance.new("Frame")
	clock.Name = "Clock"
	clock.Size = UDim2.fromScale(0.1, 0.02)
	clock.Position = UDim2.fromScale(0, 0.98)
	clock.BackgroundColor3 = Color3.new(0, 0, 0)
	clock.BorderSizePixel = 0
	clock.ZIndex = 20
	clock.Parent = gui
	local bar = Instance.new("Frame")
	bar.Size = UDim2.fromScale(0, 0.5)
	bar.BackgroundColor3 = Color3.new(1, 1, 1)
	bar.BorderSizePixel = 0
	bar.ZIndex = 21
	bar.Parent = clock
	local cells = {}
	for i = 0, 9 do
		local c = Instance.new("Frame")
		c.Size = UDim2.fromScale(0.1, 0.5)
		c.Position = UDim2.fromScale(i * 0.1, 0.5)
		c.BackgroundColor3 = Color3.new(1, 1, 1)
		c.BorderSizePixel = 0
		c.ZIndex = 21
		c.Visible = (i == 0)
		c.Parent = clock
		cells[i] = c
	end
	gui.Parent = lp:WaitForChild("PlayerGui")
	P._gui, P._label, P._slate = gui, label, slate
	P._hudText, P._hudZero = "", os.clock()
	P._bindCameraHold()
	-- the HUD and the clock run after the camera hold (same priority band, bound later)
	RunService:BindToRenderStep("VFXPreviewCam", Enum.RenderPriority.Camera.Value + 5, function()
		local now = os.clock()
		label.Text = string.format(" %s  t=%+.3fs", P._hudText, now - P._hudZero)
		local t = math.max(0, now - (P.T0 or now))
		local sec = math.floor(t)
		bar.Size = UDim2.fromScale(t - sec, 0.5)
		local s8 = sec % 256
		for i = 0, 7 do
			cells[i + 2].Visible = bit32.band(bit32.rshift(s8, i), 1) == 1
		end
	end)
	-- keep the demo trigger buttons and keys out of the recording (examples/client/DemoRunner reads this)
	workspace:SetAttribute("VFXDemoRunnerOff", true)
	-- park the avatar out of frame
	local char = lp.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		hrp.Anchored = true
		hrp.CFrame = CFrame.new(0, 6, 950)
	end
end

-- Writes the held pose (P._camCF, P._fov) to the camera.  On a running client it is bound to the render step once, after
-- the camera scripts, by P.camera or P.setup, whichever comes first.
local function holdCamera()
	local cam = workspace.CurrentCamera
	if P._camCF and cam then
		cam.CameraType = Enum.CameraType.Scriptable
		cam.CFrame = P._camCF
		if P._fov then cam.FieldOfView = P._fov end
	end
end

function P._bindCameraHold()
	if P._camBound then return end
	P._camBound = true
	RunService:BindToRenderStep("VFXPreviewCamHold", Enum.RenderPriority.Camera.Value + 5, holdCamera)
end

--[[ Hold the camera at pos, looking at look (fov = vertical field of view, optional).
	In a Play session (client) the pose is held from this call on, every frame, until P.releaseCamera(), whether or
	not a film or P.setup() ran before.  (Until kit patch 9 a call before the first film of a session set the camera
	for one frame only: the default camera script took it back, and builders ran a 0.1 s dummy film first.)
	In Edit mode and on the server nothing rewrites the camera: the pose is written once. ]]
function P.camera(pos, look, fov)
	-- the field of view before the harness took the camera, for P.releaseCamera
	if not P._fov0 and workspace.CurrentCamera then P._fov0 = workspace.CurrentCamera.FieldOfView end
	P._camCF = CFrame.lookAt(pos, look)
	P._fov = fov
	if RunService:IsRunning() and RunService:IsClient() and Players.LocalPlayer then
		P._bindCameraHold()
		holdCamera() -- this frame too
	elseif not P._gui then
		local cam = workspace.CurrentCamera
		cam.CFrame = P._camCF
	end
end

-- Give the camera back.  After P.camera (and so after every VFXCapture.film) the harness keeps writing its pose and
-- field of view every frame, so screenshots after a film still show the last pass.  Anything that needs the camera for
-- itself afterwards (the kit self test, a camera-feel check, playing normally) calls this first.
function P.releaseCamera()
	P._camCF = nil
	P._fov = nil
	local cam = workspace.CurrentCamera
	if cam then
		if cam.CameraType == Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Custom end
		if P._fov0 then cam.FieldOfView = P._fov0 end
	end
	P._fov0 = nil
end

-- HUD text; restarts the on-screen timer (t=0 at the cue you are about to fire).
function P.hud(text)
	P._hudText = text
	P._hudZero = os.clock()
end

-- White full-screen flash used to align the capture video with the log clock.
function P.slate()
	if not P._slate then P.T0 = os.clock(); return P.T0 end
	P._slate.Visible = true
	task.wait(0.3)
	P._slate.Visible = false
	RunService.RenderStepped:Wait()
	P.T0 = os.clock()
	P.log = {}
	return P.T0
end

function P.mark(key, label, extra)
	local m = { key = key, label = label, t = os.clock() - P.T0 }
	if extra then for k, v in pairs(extra) do m[k] = v end end
	table.insert(P.log, m)
	return m
end

-- "place" keeps the authored lighting; "dark" = night sky + dark floor; "light" = bright overcast floor.
function P.backdrop(mode)
	P._light = P._light or { ClockTime = Lighting.ClockTime, Brightness = Lighting.Brightness,
		Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient }
	local bp = workspace:FindFirstChild("Baseplate")
	if bp and not P._bpColor then P._bpColor = bp.Color end
	if mode == "dark" then
		Lighting.ClockTime = 0
		Lighting.Brightness = 0.6
		Lighting.Ambient = Color3.fromRGB(38, 38, 46)
		Lighting.OutdoorAmbient = Color3.fromRGB(38, 38, 46)
		if bp then bp.Color = Color3.fromRGB(28, 28, 34) end
	elseif mode == "light" then
		Lighting.ClockTime = 12
		Lighting.Brightness = 3
		Lighting.Ambient = Color3.fromRGB(150, 150, 150)
		Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
		if bp then bp.Color = Color3.fromRGB(215, 215, 220) end
	else
		for k, v in pairs(P._light) do Lighting[k] = v end
		if bp and P._bpColor then bp.Color = P._bpColor end
	end
end

return P
