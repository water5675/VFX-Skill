-- Run once in Edit mode in a place opened with new_clean_place.ps1 (same folder).
-- Gives the empty place what Studio's Baseplate template has: baseplate, one spawn, sky, atmosphere, bloom, sun rays
-- and the template's lighting numbers (Bloom 1 / 24 / 2: the package's reference lighting).  Every value was read from
-- a place made from that template (late 2026); a later Studio may ship other numbers: compare with a real
-- Baseplate place when in doubt.  Lighting.Technology is not scriptable: it comes from the place file.
local L = game:GetService("Lighting")
L.Ambient = Color3.fromRGB(70, 70, 70)
L.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
L.Brightness = 3
L.GlobalShadows = true
L.EnvironmentDiffuseScale = 1
L.EnvironmentSpecularScale = 1
L.ShadowSoftness = 0.2
L.GeographicLatitude = 0
L.ClockTime = 14.5
for _, c in ipairs(L:GetChildren()) do
	c:Destroy()
end
local sky = Instance.new("Sky")
sky.SkyboxBk = "rbxassetid://6444884337"
sky.SkyboxDn = "rbxassetid://6444884785"
sky.SkyboxFt = "rbxassetid://6444884337"
sky.SkyboxLf = "rbxassetid://6444884337"
sky.SkyboxRt = "rbxassetid://6444884337"
sky.SkyboxUp = "rbxassetid://6412503613"
sky.SunTextureId = "rbxassetid://6196665106"
sky.MoonTextureId = "rbxassetid://6444320592"
sky.SunAngularSize = 11
sky.MoonAngularSize = 11
sky.StarCount = 3000
sky.Parent = L
local at = Instance.new("Atmosphere")
at.Density = 0.3
at.Offset = 0.25
at.Color = Color3.fromRGB(199, 199, 199)
at.Decay = Color3.fromRGB(106, 112, 125)
at.Glare = 0
at.Haze = 0
at.Parent = L
local bl = Instance.new("BloomEffect")
bl.Name = "Bloom"
bl.Intensity = 1
bl.Size = 24
bl.Threshold = 2
bl.Parent = L
local sr = Instance.new("SunRaysEffect")
sr.Name = "SunRays"
sr.Intensity = 0.01
sr.Spread = 0.1
sr.Parent = L

for _, n in ipairs({ "Baseplate", "SpawnLocation" }) do
	local old = workspace:FindFirstChild(n)
	if old then
		old:Destroy()
	end
end
local bp = Instance.new("Part")
bp.Name = "Baseplate"
bp.Size = Vector3.new(2048, 16, 2048)
bp.Position = Vector3.new(0, -8, 0)
bp.Anchored = true
bp.Locked = true
bp.Material = Enum.Material.Plastic
bp.Color = Color3.fromRGB(91, 91, 91)
bp.TopSurface = Enum.SurfaceType.Smooth
bp.BottomSurface = Enum.SurfaceType.Smooth
local tx = Instance.new("Texture")
tx.Texture = "rbxassetid://6372755229"
tx.Face = Enum.NormalId.Top
tx.StudsPerTileU = 8
tx.StudsPerTileV = 8
tx.Color3 = Color3.new(0, 0, 0)
tx.Transparency = 0.8
tx.Parent = bp
bp.Parent = workspace
local sp = Instance.new("SpawnLocation")
sp.Size = Vector3.new(12, 1, 12)
sp.Position = Vector3.new(0, 0.5, 60)
sp.Anchored = true
sp.TopSurface = Enum.SurfaceType.Smooth
sp.Parent = workspace
workspace.FallenPartsDestroyHeight = -500
return "clean place set up: baseplate, spawn, sky, atmosphere, bloom, sun rays"
