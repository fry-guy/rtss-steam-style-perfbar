# Draws perfbar_atlas_extended.png (section labels, units, arrow, divider) next to this script,
# using the copy of Segoe UI that ships with Windows. No administrator rights needed.
Add-Type -AssemblyName System.Drawing
$dir = $PSScriptRoot
$px  = [Drawing.GraphicsUnit]::Pixel
$fmt = New-Object Drawing.StringFormat([Drawing.StringFormat]::GenericTypographic)
$label = New-Object Drawing.Font('Segoe UI', [single]26, [Drawing.FontStyle]::Bold, $px)
$arrow = New-Object Drawing.Font('Segoe UI', [single]26, [Drawing.FontStyle]::Regular, $px)
$unit  = New-Object Drawing.Font('Segoe UI', [single]14, [Drawing.FontStyle]::Bold, $px)

# text, font, top offset. The order fixes the coordinates used by the <I=...> tags in the layouts.
$items = @()
foreach ($t in 'FPS','DLSS','CPU','GPU','RAM','FAN','LIQ','LAT','FG') { $items += ,@($t, $label, 0) }
$items += ,@([string][char]0x2191, $arrow, 0)
foreach ($t in ([string][char]0xB0 + 'C'),'W','GB','ms','GHz','RPM','%') { $items += ,@($t, $unit, 4) }

$bmp = New-Object Drawing.Bitmap(1024, 35, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [Drawing.Graphics]::FromImage($bmp)
$g.Clear([Drawing.Color]::FromArgb(0, 255, 255, 255))
$g.TextRenderingHint = 'AntiAlias'
$x = 2
foreach ($i in $items) {
    $w = [int][Math]::Ceiling($g.MeasureString($i[0], $i[1], [Drawing.PointF]::Empty, $fmt).Width) + 1
    $g.DrawString($i[0], $i[1], [Drawing.Brushes]::White, [single]$x, [single]$i[2], $fmt)
    $x += $w + 4
}
$g.FillRectangle([Drawing.Brushes]::White, $x, 10, 2, 18)
if ($x -ne 689) { Write-Warning "Divider at x=$x, expected 689. Your Segoe UI measures differently, so labels may look cut off." }

# Keep only the coverage in the alpha channel, so the layouts can tint each label.
for ($b = 0; $b -lt 35; $b++) { for ($a = 0; $a -lt 1024; $a++) {
    $bmp.SetPixel($a, $b, [Drawing.Color]::FromArgb($bmp.GetPixel($a, $b).A, 255, 255, 255)) } }
$bmp.Save((Join-Path $dir 'perfbar_atlas_extended.png'), [Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
'Saved perfbar_atlas_extended.png'
