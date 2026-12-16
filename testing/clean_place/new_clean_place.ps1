# Open a new, empty local place in its own Roblox Studio window (Windows).
#   powershell -NoProfile -File testing\clean_place\new_clean_place.ps1 -Name my_clean_place -Dir <folder for place files>
# Writes <Dir>\<Name>.rbxlx (never overwrites an existing file) and starts Studio with it.  About 25 s later the
# window shows up in the Studio MCP's list_roblox_studios under the file name.  Then run clean_place_setup.luau in it
# (Edit mode, command bar or execute_luau) for the baseplate, spawn and template lighting, and save the place.
# Lighting.Technology cannot be set by a script, so it is written into the file: 4 = Future.
# A local place has no owner (game.CreatorId = 0) and no Open Cloud scopes.
# -NoLaunch writes the file only.
param(
    [Parameter(Mandatory = $true)][string]$Name,
    [string]$Dir = (Join-Path (Get-Location) "places"),
    [switch]$NoLaunch
)
$ErrorActionPreference = "Stop"
if ($Name -notmatch '^[A-Za-z0-9_\-]+$') { throw "Name may hold letters, digits, _ and - only" }
New-Item -ItemType Directory -Force $Dir | Out-Null
$file = Join-Path $Dir ($Name + ".rbxlx")
if (Test-Path $file) {
    "place file exists, kept as it is: $file"
} else {
    $xml = @'
<roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4">
	<Item class="Workspace" referent="RBX0">
		<Properties>
			<string name="Name">Workspace</string>
		</Properties>
	</Item>
	<Item class="Lighting" referent="RBX1">
		<Properties>
			<string name="Name">Lighting</string>
			<token name="Technology">4</token>
		</Properties>
	</Item>
</roblox>
'@
    [System.IO.File]::WriteAllText($file, $xml, (New-Object System.Text.UTF8Encoding($false)))
    "wrote $file"
}
if ($NoLaunch) { return }
$open = Get-Process RobloxStudioBeta -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like "*$Name.rbxlx*" }
if ($open) { "already open in Studio (pid $($open.Id -join ', ')); not started again"; return }
# The Studio exe of the newest installed version (the same one the running windows use, when any are open).
$exe = (Get-Process RobloxStudioBeta -ErrorAction SilentlyContinue | Select-Object -First 1).Path
if (-not $exe) {
    $exe = Get-ChildItem "$env:LOCALAPPDATA\Roblox\Versions" -Filter RobloxStudioBeta.exe -Recurse -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName
}
if (-not $exe) { throw "RobloxStudioBeta.exe not found" }
$p = Start-Process -FilePath $exe -ArgumentList ('"' + $file + '"') -PassThru
"started Studio pid $($p.Id) with $file"
