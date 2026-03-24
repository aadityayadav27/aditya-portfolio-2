Add-Type -AssemblyName System.Drawing
$source = "C:\Users\iadit\Downloads\Portfolio\assets\profile.png"
$dest = "C:\Users\iadit\Downloads\Portfolio\assets\profile_cropped.png"

$img = [System.Drawing.Image]::FromFile($source)
$cropTop = [int]($img.Height * 0.15)
$cropBottom = [int]($img.Height * 0.12)
$newHeight = $img.Height - $cropTop - $cropBottom

$srcRect = New-Object System.Drawing.Rectangle(0, $cropTop, $img.Width, $newHeight)
$bmp = New-Object System.Drawing.Bitmap($srcRect.Width, $srcRect.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)

# Draw the cropped portion
$g.DrawImage($img, 0, 0, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)

$g.Dispose()
$img.Dispose()

$bmp.Save($dest, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()

Write-Host "Image successfully cropped and saved to $dest"
