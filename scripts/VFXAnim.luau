--!nonstrict
--[[
	VFXAnim: a small keyframe player that drives Motor6D.Transform directly.
	Part of the roblox-high-end-vfx-creator skill.

	Why: effect timing has to be tested against the real body motion, and a KeyframeSequence that only lives
	in the place (unpublished, no markers) cannot be loaded as an Animation.  This player
	  - plays clips authored as Lua tables (hand-made keyframes, no publishing step),
	  - converts a saved KeyframeSequence into such a clip (Anim.fromKeyframeSequence),
	  - can pause, seek, scrub and run in slow motion, and fires markers at exact clip times,
	so the same clock drives the body and the effect cues.
	For shipped games with published animations use AnimationTracks plus VFXKit.syncToTrack / bindMarkers.

	clip = {
		length = 1.35, loop = false,
		tracks = { ["Right Arm"] = { { t, CFrame, easingStyleName?, easingDirectionName? }, ... }, ... },  -- keyed by Motor6D.Part1.Name
		markers = { { t = 0.467, name = "Slash1", value = "" }, ... },
	}
]]

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Anim = {}

local STYLE = {
	Linear = Enum.EasingStyle.Linear, Constant = Enum.EasingStyle.Linear, Cubic = Enum.EasingStyle.Cubic,
	CubicV2 = Enum.EasingStyle.Cubic, Elastic = Enum.EasingStyle.Elastic, Bounce = Enum.EasingStyle.Bounce,
	Sine = Enum.EasingStyle.Sine, Quad = Enum.EasingStyle.Quad, Quart = Enum.EasingStyle.Quart,
	Quint = Enum.EasingStyle.Quint, Back = Enum.EasingStyle.Back, Exponential = Enum.EasingStyle.Exponential,
	Circular = Enum.EasingStyle.Circular,
}

--[[ Joints of a rig keyed by the name of the part they move.
	Rigs come in two builds and both are handled: Motor6D joints (Part0 / Part1 / C0 / C1), and the newer avatar joints
	where every limb holds an AnimationConstraint between two attachments (Players:CreateHumanoidModelFromDescription
	made such a rig in Studio on 2026-12-05).  Both have a Transform property with the same meaning:
	child = parent * C0 * Transform * C1:Inverse(), with C0 / C1 the attachment CFrames for an AnimationConstraint. ]]
function Anim.bind(rig: Instance)
	local map = {}
	for _, d in ipairs(rig:GetDescendants()) do
		if d:IsA("Motor6D") then
			if d.Part1 then map[d.Part1.Name] = d end
		elseif d:IsA("AnimationConstraint") then
			local a1 = d.Attachment1
			if a1 and a1.Parent then map[a1.Parent.Name] = d end
		end
	end
	return map
end

-- parent part name, C0, C1 of a bound joint (Motor6D or AnimationConstraint)
function Anim.jointFrame(j: Instance): (string?, CFrame, CFrame)
	if j:IsA("Motor6D") then
		return j.Part0 and j.Part0.Name or nil, j.C0, j.C1
	end
	local a0, a1 = (j :: any).Attachment0, (j :: any).Attachment1
	return a0 and a0.Parent and a0.Parent.Name or nil, a0 and a0.CFrame or CFrame.identity, a1 and a1.CFrame or CFrame.identity
end

function Anim.fromKeyframeSequence(kfs: KeyframeSequence)
	local clip = { length = 0, loop = kfs.Loop, tracks = {}, markers = {} }
	for _, kf in ipairs(kfs:GetKeyframes()) do
		clip.length = math.max(clip.length, kf.Time)
		for _, m in ipairs(kf:GetMarkers()) do
			table.insert(clip.markers, { t = kf.Time, name = m.Name, value = m.Value })
		end
		for _, pose in ipairs(kf:GetDescendants()) do
			if pose:IsA("Pose") and pose.Weight > 0 then
				local tr = clip.tracks[pose.Name]
				if not tr then
					tr = {}
					clip.tracks[pose.Name] = tr
				end
				table.insert(tr, { kf.Time, pose.CFrame, pose.EasingStyle.Name, pose.EasingDirection.Name })
			end
		end
	end
	for _, tr in pairs(clip.tracks) do
		table.sort(tr, function(a, b) return a[1] < b[1] end)
	end
	table.sort(clip.markers, function(a, b) return a.t < b.t end)
	return clip
end

--[[ Hand-keyed clips without typing CFrames.
	spec = {
		length = 1.6, loop = false,
		poses = {
			{ t = 0,    UpperTorso = { 0, 25, 0 }, RightUpperArm = { -70, 10, 35 } },
			{ t = 0.12, ease = "Quint", dir = "Out", UpperTorso = { 0, -40, 0 }, LowerTorso = { 0, 0, 0, 0, -0.25, 0 } },
		},
		markers = { { t = 0.12, name = "Hit1" } },
	}
	Every joint entry is { rx, ry, rz [, px, py, pz] }: degrees applied in Y, X, Z order, then an optional offset in
	studs, as the Motor6D.Transform of the joint that moves that part.  A joint that a pose does not mention is simply
	not keyed at that time (it interpolates between the poses that do mention it).  `ease` / `dir` describe how the
	rig moves OUT of that pose toward the next one (same convention as Roblox keyframes). ]]
function Anim.clipFromPoses(spec)
	local clip = { length = spec.length, loop = spec.loop == true, tracks = {}, markers = spec.markers or {} }
	local poses = table.clone(spec.poses)
	table.sort(poses, function(a, b) return a.t < b.t end)
	for _, pose in ipairs(poses) do
		for name, v in pairs(pose) do
			if name ~= "t" and name ~= "ease" and name ~= "dir" then
				local cf = CFrame.new(v[4] or 0, v[5] or 0, v[6] or 0)
					* CFrame.fromEulerAnglesYXZ(math.rad(v[1] or 0), math.rad(v[2] or 0), math.rad(v[3] or 0))
				local tr = clip.tracks[name]
				if not tr then
					tr = {}
					clip.tracks[name] = tr
				end
				table.insert(tr, { pose.t, cf, pose.ease or "Sine", pose.dir or "InOut" })
			end
		end
		clip.length = math.max(clip.length or 0, pose.t)
	end
	table.sort(clip.markers, function(a, b) return a.t < b.t end)
	return clip
end

-- world CFrame of a part at clip time t without moving the rig (forward kinematics over the bound joints).
-- Use it to find where a weapon tip is at a cue time when you place effect carriers.
function Anim.partCFrameAt(rig: Instance, clip, time: number, partName: string): CFrame?
	local map = Anim.bind(rig)
	local function world(name: string): CFrame?
		local m = map[name]
		if not m then
			local p = rig:FindFirstChild(name, true)
			return p and p:IsA("BasePart") and p.CFrame or nil
		end
		local parentName, c0, c1 = Anim.jointFrame(m)
		local parent = parentName and world(parentName)
		if not parent then return nil end
		local tr = clip.tracks[name]
		return parent * c0 * (tr and Anim._sample(tr, time) or CFrame.identity) * c1:Inverse()
	end
	return world(partName)
end

local function sampleTrack(tr, time: number): CFrame
	local n = #tr
	if time <= tr[1][1] then return tr[1][2] end
	if time >= tr[n][1] then return tr[n][2] end
	-- binary search for the segment
	local lo, hi = 1, n
	while hi - lo > 1 do
		local mid = (lo + hi) // 2
		if tr[mid][1] <= time then lo = mid else hi = mid end
	end
	local a, b = tr[lo], tr[hi]
	local span = b[1] - a[1]
	if span <= 1e-6 then return b[2] end
	local alpha = (time - a[1]) / span
	if a[3] == "Constant" then return a[2] end
	if a[3] and a[3] ~= "Linear" then
		alpha = TweenService:GetValue(alpha, STYLE[a[3]] or Enum.EasingStyle.Linear, Enum.EasingDirection[a[4] or "Out"])
	end
	return a[2]:Lerp(b[2], alpha)
end
Anim._sample = sampleTrack

-- pose the rig at one clip time (scrubbing / frame stepping)
function Anim.pose(map, clip, time: number)
	for name, tr in pairs(clip.tracks) do
		local m = map[name]
		if m then m.Transform = sampleTrack(tr, time) end
	end
end

--[[ Play a clip on a rig.
	opts.speed (default 1), opts.loop (overrides clip.loop), opts.startAt, opts.onMarker(name, value, time), opts.onEnd()
	handle fields: time, speed, playing
	handle methods: Pause(), Resume(), Seek(t), Stop(resetPose) ]]
function Anim.play(rig: Instance, clip, opts)
	opts = opts or {}
	local map = Anim.bind(rig)
	local loop = opts.loop
	if loop == nil then loop = clip.loop end
	local h = { time = opts.startAt or 0, speed = opts.speed or 1, playing = true, clip = clip, map = map }
	local nextMarker = 1
	local markers = clip.markers or {}
	-- startAt: markers that lie before the start are skipped, not fired in a burst on the first frame
	while markers[nextMarker] and markers[nextMarker].t < h.time do nextMarker += 1 end
	local function fireMarkers(upTo: number)
		while markers[nextMarker] and markers[nextMarker].t <= upTo do
			local m = markers[nextMarker]
			nextMarker += 1
			if opts.onMarker then task.spawn(opts.onMarker, m.name, m.value, m.t) end
		end
	end
	local conn
	conn = RunService.PreSimulation:Connect(function(dt)
		if h.playing then
			h.time += dt * h.speed
			fireMarkers(h.time)
			if h.time >= clip.length then
				if loop then
					h.time -= clip.length
					nextMarker = 1
					fireMarkers(h.time)
				else
					h.time = clip.length
					h.playing = false
					Anim.pose(map, clip, h.time)
					if opts.onEnd then task.spawn(opts.onEnd) end
					if not opts.holdLast then
						conn:Disconnect()
						return
					end
				end
			end
		end
		Anim.pose(map, clip, h.time) -- re-applied every step so the pose holds while paused
	end)
	function h.Pause(self) self.playing = false end
	function h.Resume(self) self.playing = true end
	function h.Seek(self, t: number)
		self.time = math.clamp(t, 0, clip.length)
		nextMarker = 1
		while markers[nextMarker] and markers[nextMarker].t < self.time do nextMarker += 1 end
	end
	function h.Stop(self, resetPose: boolean?)
		self.playing = false
		conn:Disconnect()
		if resetPose then
			for _, m in pairs(map) do m.Transform = CFrame.identity end
		end
	end
	return h
end

--[[ Brief freeze of a playing handle (hit-stop).
	dur    seconds at normal speed.  The hold follows the handle's speed: a clip reviewed at 0.25x holds four times as
	       long in real time, so the slow-motion sheet shows the same proportions as the real-time one.
	slow   how fast the body runs during the hold, as a fraction of its speed (default 0.03)
	A second call during a hold restarts the hold; the speed always returns to the speed from before the first call.
	Markers ride the body clock, so every marker after a hold arrives later on screen by about the hold length: time
	effect cues that must stay with the body from onMarker, not from a separate task.delay. ]]
function Anim.hitStop(h, dur: number, slow: number?)
	local base = h._hold and h._hold.base or h.speed
	local token = {}
	h._hold = { base = base, token = token }
	h.speed = base * (slow or 0.03)
	task.delay(dur / math.max(math.abs(base), 0.01), function()
		if h._hold and h._hold.token == token then
			h.speed = base
			h._hold = nil
		end
	end)
end

return Anim
