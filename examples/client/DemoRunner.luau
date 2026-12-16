--!nonstrict
--[[
	DemoRunner (LocalScript, StarterPlayerScripts): the trigger for the example effects.
	Part of the roblox-high-end-vfx-creator skill (examples/client).

	It lists every ModuleScript named Demo<Name> in ReplicatedStorage.VFXSkill.Demos (except DemoStage) and gives each
	  - a number key (1, 2, 3, ... in alphabetical order of Demo.ORDER, then name),
	  - an on-screen button (bottom left).
	R = reset the current demo, Q = cycle quality 3 -> 2 -> 1, H = hide / show the buttons.
	From another LocalScript:  _G.VFXDemo.play("DEMO-SLASH")  /  _G.VFXDemo.reset()  /  _G.VFXDemo.list()
	From the command bar or execute_luau (client) call the module itself, because that context has its own _G and its
	own copies of required modules:  require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash).play()
	(for the same reason, state checks such as VFXKit.activeMeshes() must run in the context that played the effect).

	Each demo module exposes: KEY, TITLE?, ORDER?, build(), play(opts) -> handle, reset(), capture.
	The runner calls the module with ONE argument, the options table.  A module written from a runtime template has
	another entry point (play(cf, opts), start(target, opts), fire(from, to, opts)): give it a
		Fx.demo = function(opts) return Fx.play(<a CFrame on the stage>, opts) end
	and the runner calls demo(opts) instead of play(opts).
	Set the attribute VFXDemoRunnerOff = true on Workspace to keep this script quiet (capture sessions do that).
]]
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local root = ReplicatedStorage:WaitForChild("VFXSkill", 30)
if not root then return end
local demosFolder = root:WaitForChild("Demos", 10)
if not demosFolder then return end

local demos = {} -- { key, title, order, module, lib? }
for _, m in ipairs(demosFolder:GetChildren()) do
	if m:IsA("ModuleScript") and m.Name:match("^Demo") and m.Name ~= "DemoStage" then
		table.insert(demos, { name = m.Name, module = m })
	end
end

local function load(d)
	if d.lib == nil then
		local ok, lib = pcall(require, d.module)
		if ok and type(lib) == "table" then
			d.lib = lib
			d.key = lib.KEY or d.name
			d.title = lib.TITLE or d.name:gsub("^Demo", "")
			d.order = lib.ORDER or 99
		else
			d.lib = false
			d.key, d.title, d.order = d.name, d.name .. " (failed to load)", 999
			warn("[DemoRunner] " .. d.name .. ": " .. tostring(lib))
		end
	end
	return d.lib
end
for _, d in ipairs(demos) do load(d) end
table.sort(demos, function(a, b)
	if a.order ~= b.order then return a.order < b.order end
	return a.name < b.name
end)

local state = { quality = 3, current = nil, handle = nil }
local api = {}

function api.list()
	local out = {}
	for i, d in ipairs(demos) do out[i] = d.key end
	return out
end

function api.reset()
	local d = state.current
	if d and d.lib and d.lib.reset then
		local ok, err = pcall(d.lib.reset)
		if not ok then warn("[DemoRunner] reset " .. d.key .. ": " .. tostring(err)) end
	end
	state.handle = nil
end

function api.play(key: string, opts)
	for _, d in ipairs(demos) do
		if d.key == key and d.lib then
			if state.current and state.current ~= d then api.reset() end
			state.current = d
			opts = opts or {}
			if opts.quality == nil then opts.quality = state.quality end
			local fn = d.lib.demo or d.lib.play
			if type(fn) ~= "function" then
				warn("[DemoRunner] " .. key .. " has neither demo(opts) nor play(opts)")
				return nil
			end
			local ok, h = pcall(fn, opts)
			if not ok then warn("[DemoRunner] play " .. key .. ": " .. tostring(h)) return nil end
			state.handle = h
			return h
		end
	end
	warn("[DemoRunner] no demo with key " .. tostring(key))
	return nil
end

_G.VFXDemo = api

-- on-screen buttons
local gui = Instance.new("ScreenGui")
gui.Name = "VFXDemoRunner"
gui.ResetOnSpawn = false
gui.DisplayOrder = 50
local list = Instance.new("Frame")
list.AnchorPoint = Vector2.new(0, 1)
list.Position = UDim2.new(0, 12, 1, -40)
list.Size = UDim2.new(0, 230, 0, 0)
list.AutomaticSize = Enum.AutomaticSize.Y
list.BackgroundTransparency = 1
list.Parent = gui
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local function button(text: string, order: number, fn)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 28)
	b.LayoutOrder = order
	b.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
	b.BackgroundTransparency = 0.2
	b.TextColor3 = Color3.fromRGB(235, 238, 245)
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 14
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.Text = "  " .. text
	b.AutoButtonColor = true
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = b
	b.Parent = list
	b.Activated:Connect(fn)
	return b
end

for i, d in ipairs(demos) do
	button(string.format("%d   %s", i, d.title), i, function() api.play(d.key) end)
end
button("R   reset", 100, api.reset)
local qButton
qButton = button("Q   quality 3", 101, function()
	state.quality = state.quality == 1 and 3 or state.quality - 1
	qButton.Text = "  Q   quality " .. state.quality
end)

local KEYS = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five,
	Enum.KeyCode.Six, Enum.KeyCode.Seven, Enum.KeyCode.Eight, Enum.KeyCode.Nine }
UserInputService.InputBegan:Connect(function(input, processed)
	if processed or workspace:GetAttribute("VFXDemoRunnerOff") then return end
	for i, code in ipairs(KEYS) do
		if input.KeyCode == code and demos[i] then
			api.play(demos[i].key)
			return
		end
	end
	if input.KeyCode == Enum.KeyCode.R then
		api.reset()
	elseif input.KeyCode == Enum.KeyCode.Q then
		state.quality = state.quality == 1 and 3 or state.quality - 1
		qButton.Text = "  Q   quality " .. state.quality
	elseif input.KeyCode == Enum.KeyCode.H then
		gui.Enabled = not gui.Enabled
	end
end)

workspace:GetAttributeChangedSignal("VFXDemoRunnerOff"):Connect(function()
	gui.Enabled = not workspace:GetAttribute("VFXDemoRunnerOff")
end)
gui.Enabled = not workspace:GetAttribute("VFXDemoRunnerOff")
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
