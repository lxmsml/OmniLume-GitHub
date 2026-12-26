param(
    [string]$SourcePng = (Join-Path $PSScriptRoot 'omnilume-icon.png'),
    [string]$OutputIco = (Join-Path $PSScriptRoot 'omnilume.ico')
)

Add-Type -AssemblyName System.Drawing

$source = [System.Drawing.Bitmap]::FromFile($SourcePng)
try {
    $sizes = @(256, 128, 64, 48, 32, 16)
    $entries = @()

    foreach ($size in $sizes) {
        $bmp = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        try {
            $g.Clear([System.Drawing.Color]::Transparent)
            $g.CompositingMode = [System.Drawing.Drawing2D.CompositingMode]::SourceCopy
            $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $g.DrawImage($source, 0, 0, $size, $size)
        }
        finally {
            $g.Dispose()
        }

        $ms = New-Object System.IO.MemoryStream
        try {
            $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
            $entries += [pscustomobject]@{ Size = $size; Bytes = $ms.ToArray() }
        }
        finally {
            $ms.Dispose()
            $bmp.Dispose()
        }
    }
}
finally {
    $source.Dispose()
}

$fs = [System.IO.File]::Create($OutputIco)
try {
    $bw = New-Object System.IO.BinaryWriter($fs)
    try {
        $bw.Write([uint16]0)
        $bw.Write([uint16]1)
        $bw.Write([uint16]$entries.Count)

        $offset = 6 + (16 * $entries.Count)
        foreach ($entry in $entries) {
            $dim = if ($entry.Size -eq 256) { 0 } else { $entry.Size }
            $bw.Write([byte]$dim)
            $bw.Write([byte]$dim)
            $bw.Write([byte]0)
            $bw.Write([byte]0)
            $bw.Write([uint16]1)
            $bw.Write([uint16]32)
            $bw.Write([uint32]$entry.Bytes.Length)
            $bw.Write([uint32]$offset)
            $offset += $entry.Bytes.Length
        }

        foreach ($entry in $entries) {
            $bw.Write($entry.Bytes)
        }
    }
    finally {
        $bw.Dispose()
    }
}
finally {
    $fs.Dispose()
}

Write-Output "Created $OutputIco with sizes: $($sizes -join ', ')"