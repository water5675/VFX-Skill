--!nonstrict
--[[
	DemoStage: the small test stage every example effect is shown on.
	Part of the roblox-high-end-vfx-creator skill (examples/).

	Build it once in Edit mode (it creates real instances that are saved with the place):
		require(game.ReplicatedStorage.VFXSkill.Demos.DemoStage).build()
	It creates Workspace.VFXDemoStage:
		Caster      R15 mannequin, anchored at the stage origin, facing -Z, optional katana in the right hand
		Target      R15 mannequin 14 studs in front of the caster, facing the caster
		Marks       invisible parts: Burst (ground point for explosions), Float (orb height), ShotFrom, ShotTo
	Nothing here is an effect; effects live in ReplicatedStorage.VFXSkill.Effects and are played on these marks.
]]
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Stage = {}
Stage.NAME = "VFXDemoStage"
Stage.ORIGIN = CFrame.new(0, 0, 0) -- ground point under the caster; -Z is "forward"

local function mannequin(name: string, colour: Color3): Model
	local desc = Instance.new("HumanoidDescription")
	desc.HeadColor, desc.TorsoColor = colour, colour
	desc.LeftArmColor, desc.RightArmColor, desc.LeftLegColor, desc.RightLegColor = colour, colour, colour, colour
	local rig = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
	rig.Name = name
	local hum = rig:FindFirstChildOfClass("Humanoid")
	hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	hum.EvaluateStateMachine = false
	hum.BreakJointsOnDeath = false
	hum.RequiresNeck = false
	for _, d in ipairs(rig:GetDescendants()) do
		if d:IsA("BasePart") then
			d.CanCollide = false
			d.CanTouch = false
			d.Material = Enum.Material.SmoothPlastic
		elseif d:IsA("Decal") and d.Name == "face" then
			d:Destroy()
		elseif d:IsA("Script") or d:IsA("LocalScript") then
			d:Destroy()
		end
	end
	rig.PrimaryPart.Anchored = true
	return rig
end

local function stand(rig: Model, ground: CFrame)
	local hum = rig:FindFirstChildOfClass("Humanoid")
	local hrp = rig.PrimaryPart
	rig:PivotTo(ground * CFrame.new(0, hum.HipHeight + hrp.Size.Y / 2, 0))
end

local function mark(parent: Instance, name: string, cf: CFrame): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.CanCollide, p.CanQuery, p.CanTouch = false, false, false
	p.Transparency = 1
	p.Size = Vector3.new(1, 1, 1)
	p.CFrame = cf
	p.Parent = parent
	return p
end

-- Clones the katana template into the caster's right hand (joint "Grip" on the RightHand, attachments BladeBase /
-- BladeMid / BladeTip on the blade).  Does nothing when the caster already carries a Katana.
local function giveKatana(caster: Model, opts): boolean
	if caster:FindFirstChild("Katana") then return false end
	local hand = caster:FindFirstChild("RightHand")
	if not hand then return false end
	local k = opts.katana:Clone()
	k.Name = "Katana"
	k.Anchored = false
	k.CanCollide, k.CanQuery, k.CanTouch = false, false, false
	k.Massless = true
	k.Parent = caster
	local grip = Instance.new("Motor6D")
	grip.Name = "Grip"
	grip.Part0, grip.Part1 = hand, k
	-- The katana template's pivot is the grip point (middle of the handle); in the pivot frame the blade runs
	-- along +Y, the spine faces -Z (LookVector) and the cutting edge +Z.  Default hold: blade forward out of the
	-- fist (hand -Z), edge toward the fingers' side (hand -Y), so with the arm hanging the edge faces the ground.
	local gripAtt = hand:FindFirstChild("RightGripAttachment")
	local gripPos = gripAtt and gripAtt:IsA("Attachment") and gripAtt.Position or Vector3.new(0, -0.15, 0)
	grip.C0 = opts.gripC0 or (CFrame.new(gripPos)
		* CFrame.fromMatrix(Vector3.zero, Vector3.new(-1, 0, 0), Vector3.new(0, 0, -1), Vector3.new(0, -1, 0)))
	grip.C1 = k.PivotOffset
	-- where the joint holds it (Part1 = Part0 * C0 * C1^-1), written out so a katana added to a stage that already
	-- stands (or to a posed caster) sits in the hand at once
	k.CFrame = hand.CFrame * grip.C0 * grip.C1:Inverse()
	grip.Parent = hand
	-- attachments the blade trail and tip effects use; positions are in the katana part's own space
	-- (blade along the longest axis; the guard sits about 24 % of the length below the part centre)
	local long = math.max(k.Size.X, k.Size.Y, k.Size.Z)
	local axis = (k.Size.X == long and Vector3.xAxis) or (k.Size.Y == long and Vector3.yAxis) or Vector3.zAxis
	axis = axis * (opts.bladeSign or 1)
	for name, f in pairs({ BladeBase = opts.bladeBase or -0.236, BladeMid = 0.13, BladeTip = 0.5 }) do
		local a = Instance.new("Attachment")
		a.Name = name
		a.Position = axis * (long * f)
		a.Parent = k
	end
	return true
end

--[[ opts.origin   CFrame of the ground point under the caster (default Stage.ORIGIN)
	opts.katana     MeshPart template to clone into the caster's right hand (optional).  Also honoured when the stage
	                already stands: a caster without a katana gets it then (before kit patch 9 a second call with the
	                stage present returned the stage as it was, and the slash demo found no blade)
	opts.gripC0     CFrame of the katana's grip point relative to the RightHand (default: blade forward out of the fist)
	opts.target     false = no Target mannequin (an effect that runs down the lane would pass through it);
	                a number = its distance in front of the caster (default 14)
	opts.rebuild    true = delete an existing stage first
	Safe to call again: without opts.rebuild an existing stage is kept as it is (origin, target and marks are not
	changed); only a missing katana is added. ]]
function Stage.build(opts)
	opts = opts or {}
	local old = workspace:FindFirstChild(Stage.NAME)
	if old then
		if not opts.rebuild then
			local oldCaster = old:FindFirstChild("Caster")
			if opts.katana and oldCaster and oldCaster:IsA("Model") then giveKatana(oldCaster, opts) end
			return old
		end
		old:Destroy()
	end
	local origin: CFrame = opts.origin or Stage.ORIGIN
	local stage = Instance.new("Model")
	stage.Name = Stage.NAME

	local caster = mannequin("Caster", Color3.fromRGB(196, 198, 204))
	caster.Parent = stage
	stand(caster, origin)

	if opts.target ~= false then
		local distance = type(opts.target) == "number" and opts.target or 14
		local target = mannequin("Target", Color3.fromRGB(92, 96, 108))
		target.Parent = stage
		stand(target, origin * CFrame.new(0, 0, -distance) * CFrame.Angles(0, math.pi, 0))
	end

	if opts.katana then giveKatana(caster, opts) end

	local marks = Instance.new("Folder")
	marks.Name = "Marks"
	marks.Parent = stage
	mark(marks, "Burst", origin * CFrame.new(0, 0, -14))
	mark(marks, "Float", origin * CFrame.new(0, 6, -14))
	mark(marks, "ShotFrom", origin * CFrame.new(0, 4.2, -2.5))
	mark(marks, "ShotTo", origin * CFrame.new(0, 3.2, -46))
	stage.PrimaryPart = caster.PrimaryPart
	stage:SetAttribute("Origin", origin)
	-- With StreamingEnabled (the default in new places) the client drops far, small parts: the marks vanished in the
	-- middle of a session and the effect played at the world origin.  A Persistent model is always on every client.
	stage.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	stage.Parent = workspace
	return stage
end

--[[ Review lighting: the values of Studio's standard "Baseplate" template (bright midday sky, grey floor with a grid,
	Bloom 1 / 24 / 2).  The reference library was studied under exactly this lighting, so effects judged here can be
	compared with the reference captures.  Run it once in Edit mode in a new place. ]]
function Stage.lighting()
	local L = game:GetService("Lighting")
	L.ClockTime = 14.5
	L.Brightness = 3
	L.ExposureCompensation = 0
	L.Ambient = Color3.fromRGB(70, 70, 70)
	L.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
	L.EnvironmentDiffuseScale = 1
	L.EnvironmentSpecularScale = 1
	L.GlobalShadows = true
	L.GeographicLatitude = 0
	L.ShadowSoftness = 0.2
	local function one(class: string, props)
		local inst = L:FindFirstChildOfClass(class) or Instance.new(class)
		for k, v in pairs(props) do inst[k] = v end
		inst.Parent = L
		return inst
	end
	one("Sky", {
		SkyboxBk = "rbxassetid://6444884337", SkyboxDn = "rbxassetid://6444884785", SkyboxFt = "rbxassetid://6444884337",
		SkyboxLf = "rbxassetid://6444884337", SkyboxRt = "rbxassetid://6444884337", SkyboxUp = "rbxassetid://6412503613",
		SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592",
		SunAngularSize = 11, MoonAngularSize = 11, StarCount = 3000,
	})
	one("Atmosphere", { Density = 0.3, Offset = 0.25, Color = Color3.fromRGB(199, 199, 199), Decay = Color3.fromRGB(106, 112, 125), Glare = 0, Haze = 0 })
	one("BloomEffect", { Enabled = true, Intensity = 1, Size = 24, Threshold = 2 })
	one("SunRaysEffect", { Enabled = true, Intensity = 0.01, Spread = 0.1 })
	local bp = workspace:FindFirstChild("Baseplate")
	if bp and bp:IsA("BasePart") then
		bp.Color = Color3.fromRGB(91, 91, 91)
		bp.Material = Enum.Material.Plastic
		local tx = bp:FindFirstChildOfClass("Texture") or Instance.new("Texture")
		tx.Texture = "rbxassetid://6372755229"
		tx.Face = Enum.NormalId.Top
		tx.StudsPerTileU, tx.StudsPerTileV = 8, 8
		tx.Transparency = 0.8
		tx.Color3 = Color3.new(0, 0, 0)
		tx.Parent = bp
	end
end

function Stage.get(): Model?
	return workspace:FindFirstChild(Stage.NAME)
end

-- where the examples keep their built effect templates
function Stage.effects(): Folder
	local root = ReplicatedStorage:FindFirstChild("VFXSkill")
	local f = root and root:FindFirstChild("Effects")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Effects"
		f.Parent = root or ReplicatedStorage
	end
	return f
end

return Stage
