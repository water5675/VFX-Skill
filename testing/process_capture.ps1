# Turn one VFXCapture.film recording into contact sheets.
#
# Usage:
#   powershell -NoProfile -File process_capture.ps1 -Batch <id> -Video "<mp4 path>" -Log "<text returned by VFXCapture.film>" -OutDir <folder>
#
# Writes   <OutDir>\logs\<Batch>.txt                       the film log
#          <OutDir>\<KEY>\<Batch>_<label>.jpg              time-sampled sheet (24 cells)
#          <OutDir>\<KEY>\<Batch>_<label>_peak.jpg         four large frames around the busiest moment
#          <OutDir>\_video\<Batch>.mp4                     compact copy of the video (needs ffmpeg on PATH)
#          <OutDir>\index.jsonl                            one row per sheet
# Optional: -DenseAt 1.03   (or -DenseAt "pass label=1.03,other label=0.4")  one more sheet per burst pass,
#          <OutDir>\<KEY>\<Batch>_<label>_dense.jpg, with consecutive frames around that effect time: for a hit
#          that comes late (after a charge). Handed to make_sheets.py as --dense-at; nothing else changes.
# Run it right after video_capture stops: the recorder's temp video gets deleted.
# Needs: Python 3 with opencv-python and numpy (pip install opencv-python numpy), ffmpeg on PATH for the video copy.
# make_sheets.py is looked up next to this script. If no recorder manifest/pts file sits next to the video it falls back to the
# container's frame times (and to the on-screen clock when VFXPreview drew one): fine for a quick look.
param(
    [Parameter(Mandatory = $true)][string]$Batch,
    [Parameter(Mandatory = $true)][string]$Video,
    [Parameter(Mandatory = $true)][string]$Log,
    [Parameter(Mandatory = $true)][string]$OutDir,
    [string]$DenseAt = "",
    # -Cues "1.10,1.80,2.50,4.40" (or "pass label=0.03+0.70"): <Batch>_<label>_cues.jpg, one row of four frames per cue
    # of a burst pass (before, at the cue, busiest of the next 0.3 s, +0.35 s). For effects with several hits.
    [string]$Cues = ""
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $Video)) { throw "video not found: $Video" }
$script = Join-Path $PSScriptRoot 'make_sheets.py'
if (-not (Test-Path -LiteralPath $script)) { throw "make_sheets.py not found next to this script ($PSScriptRoot)" }
New-Item -ItemType Directory -Force $OutDir | Out-Null
$OutDir = (Resolve-Path -LiteralPath $OutDir).Path
$logPath = Join-Path $OutDir "logs\$Batch.txt"
New-Item -ItemType Directory -Force (Split-Path $logPath) | Out-Null
# -Log is the log text; a path to a file holding that text works too (a path used to give no sheets and no error)
if ($Log -notmatch '\|' -and (Test-Path -LiteralPath $Log -PathType Leaf)) { $Log = [System.IO.File]::ReadAllText((Resolve-Path -LiteralPath $Log).Path) }
if ($Log -notmatch '\|') { throw "the log has no 'KEY|label|...' line: pass the text VFXCapture.film returned (or a file that holds it)" }
# the log may arrive with literal "\n" separators or real newlines
$text = ($Log -replace '\\n', "`n").Trim()
[System.IO.File]::WriteAllText($logPath, $text + "`n", (New-Object System.Text.UTF8Encoding($false)))
Write-Output "log saved: $logPath"
$env:PYTHONIOENCODING = 'utf-8'
$dense = @()
if ($DenseAt -ne "") { $dense = @("--dense-at", $DenseAt) }
if ($Cues -ne "") { $dense += @("--cues", $Cues) }
python $script $Video $logPath $OutDir --batch $Batch @dense
if ($LASTEXITCODE -ne 0) { throw "make_sheets.py failed with exit code $LASTEXITCODE" }
