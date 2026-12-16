# Delivery film from a half-speed take: landscape 1920 x 1080 at 60 fps, SDR and TikTok HDR (HLG). `craft/the-bar.md` section 5.
#
#   powershell -File testing\delivery_film.ps1 -Take <take.mp4> -Start 2.5 -Seconds 10 -Tag StormEye_se5d_orbit
#
# -Take     a recording made at half speed (effect `speed = 0.5`, camera at half its angular rate)
# -Start    seconds into the take where the delivery starts (the first frame of the camera sweep)
# -Seconds  length of the delivered film (the take is read for Seconds / Speed)
# -Routes   sdr (H.264 .mp4), hlg (the HQ master .mov, under 72 MB), hlgsmall (.mov under 30 MiB, the app's phone limit)
# Writes <Tag>_1080p60.mp4, <Tag>_1080p60_HLG_TikTok_HQ.mov, <Tag>_1080p60_HLG_TikTok_small.mov next to the take
# (or in -OutDir), and prints each size. Measure the HLG brightness afterwards with testing\hlg_nits.py.
# Needs ffmpeg with libx264, libx265, zscale and cas; python with numpy (for the LUTs, made once per folder).
param(
    [Parameter(Mandatory = $true)][string]$Take,
    [double]$Start = 0,
    [double]$Seconds = 10,
    [double]$Speed = 0.5,
    [Parameter(Mandatory = $true)][string]$Tag,
    [string]$OutDir = "",
    [string[]]$Routes = @("sdr", "hlg", "hlgsmall"),
    [double]$HqCrf = 14,
    [double]$SmallCrf = 19.5,
    [double]$Sharpen = 0.4
)
$ErrorActionPreference = "Stop"
# `powershell -File` passes "-Routes hlg,hlgsmall" as one string: split it here
$Routes = @($Routes | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$Take = (Resolve-Path $Take).Path
if (-not $OutDir) { $OutDir = Split-Path $Take }
$OutDir = (Resolve-Path $OutDir).Path
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

# 16:9 crop from the take's own size (the recorder gives 2160 x 1104: crop 1962 x 1104 at x 99)
$wh = (ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 $Take).Trim().Split(",")
$w = [int]$wh[0]; $h = [int]$wh[1]
if ($w / $h -gt 16 / 9) { $cw = 2 * [math]::Floor($h * 16 / 9 / 2); $ch = $h } else { $cw = $w; $ch = 2 * [math]::Floor($w * 9 / 16 / 2) }
$cx = [math]::Floor(($w - $cw) / 2); $cy = [math]::Floor(($h - $ch) / 2)

# the LUT is read by a relative name: a "C:" inside an ffmpeg filter argument breaks the filter graph
Push-Location $OutDir
try {
    if (-not (Test-Path "bf_hlg_tiktok.cube") -and ($Routes -contains "hlg" -or $Routes -contains "hlgsmall")) {
        python "$here\delivery_luts.py" $OutDir | Out-Null
    }
    $inv = [string](1 / $Speed)
    $ptsk = [string]$Speed
    $base = "setpts=$ptsk*(PTS-STARTPTS),crop=$($cw):$($ch):$($cx):$($cy)," +
        "scale=1920:1080:flags=lanczos+accurate_rnd+full_chroma_int:in_color_matrix=bt709:in_range=tv:out_range=pc," +
        "format=gbrp16le,cas=strength=$Sharpen"
    $hlgTail = ",lut3d=file=bf_hlg_tiktok.cube:interp=tetrahedral," +
        "zscale=min=gbr:rin=full:pin=2020:tin=arib-std-b67:p=2020:t=arib-std-b67:m=2020_ncl:r=limited,format=yuv420p10le"
    $inArgs = @("-y", "-v", "error", "-ss", "$Start", "-t", "$($Seconds / $Speed)", "-i", $Take)
    $hlgTags = @("-pix_fmt", "yuv420p10le", "-tag:v", "hvc1", "-color_primaries", "bt2020", "-color_trc", "arib-std-b67",
        "-colorspace", "bt2020nc", "-color_range", "tv")
    $x265base = "repeat-headers=1:colorprim=bt2020:transfer=arib-std-b67:colormatrix=bt2020nc:range=limited:keyint=120:min-keyint=1:aq-mode=3:log-level=error"
    $made = @()
    foreach ($r in $Routes) {
        switch ($r) {
            "sdr" {
                $out = "$($Tag)_1080p60.mp4"
                ffmpeg @inArgs -vf "$base,scale=out_color_matrix=bt709:out_range=tv,format=yuv420p,setparams=color_primaries=bt709:color_trc=bt709:colorspace=bt709:range=tv" -fps_mode passthrough `
                    -c:v libx264 -preset slow -crf 14 -profile:v high -pix_fmt yuv420p -color_primaries bt709 -color_trc bt709 `
                    -colorspace bt709 -color_range tv -movflags +faststart -an $out
            }
            "hlg" {
                $out = "$($Tag)_1080p60_HLG_TikTok_HQ.mov"
                ffmpeg @inArgs -vf "$base$hlgTail" -fps_mode passthrough -c:v libx265 -preset slower -crf $HqCrf @hlgTags `
                    -x265-params "$($x265base):no-sao=1:deblock=-1,-1:psy-rd=2.0:psy-rdoq=1.0" -movflags +faststart -an $out
            }
            "hlgsmall" {
                $out = "$($Tag)_1080p60_HLG_TikTok_small.mov"
                ffmpeg @inArgs -vf "$base$hlgTail" -fps_mode passthrough -c:v libx265 -preset slow -crf $SmallCrf @hlgTags `
                    -x265-params $x265base -movflags +faststart -an $out
            }
            default { throw "unknown route $r (sdr, hlg, hlgsmall)" }
        }
        $made += $out
    }
    foreach ($f in $made) {
        $len = (Get-Item $f).Length
        $fr = (ffprobe -v error -select_streams v:0 -count_packets -show_entries stream=nb_read_packets -of csv=p=0 $f).Trim()
        $warn = ""
        if ($f -like "*_HQ.mov" -and $len -gt 72e6) { $warn = "  OVER 72 MB: raise -HqCrf by 0.5" }
        if ($f -like "*_small.mov" -and $len -gt 30MB) { $warn = "  OVER 30 MiB: raise -SmallCrf by 0.5" }
        "{0}: {1:N1} MiB ({2:N1} MB), {3} frames ({4:N1} fps){5}" -f (Join-Path $OutDir $f), ($len / 1MB), ($len / 1e6), $fr, ($fr / $Seconds), $warn
    }
}
finally { Pop-Location }
