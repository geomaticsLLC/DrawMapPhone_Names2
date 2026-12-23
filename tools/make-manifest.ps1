# Writes files.json in each folder under data\ (the list of files the page may read there).
# GitHub Pages cannot list a folder, so the page reads this list instead.
# The map data itself is not copied here: every file of the same folder in the DrawMapWeb_Names2 site
# (DrawMapWeb_Names2\data\<name>, published at /DrawMapWeb_Names2/data/<name>/) is listed with its url there.
# Files kept here (such as a DrawMap_Names2.txt of this site's own) are listed as they are
# and win over a DrawMapWeb_Names2 file of the same name.
# Each file read from there also has its hash (the first 16 characters of its SHA-256), by which js\keep.js knows whether the copy it
# keeps on the phone is current, and Shape and .DBF files their head (the header, base64; a file up to 600 bytes: all of it), so the
# page need not ask for those few bytes.
# Run it after adding, removing or replacing files here or in DrawMapWeb_Names2\data.
param(
    [string]$Root = (Join-Path $PSScriptRoot '..\data'),
    [string]$Shared = (Join-Path $PSScriptRoot '..\..\DrawMapWeb_Names2\data')
)

function Get-Head([IO.FileInfo]$f) {
    $n = if ($f.Length -le 600) { [int]$f.Length } elseif ($f.Extension -eq '.shp') { 100 } elseif ($f.Extension -eq '.dbf') { -1 } else { 0 }
    if ($n -eq 0) { return '' }
    $s = [IO.File]::OpenRead($f.FullName)
    try {
        if ($n -lt 0) { $b = New-Object byte[] 32; [void]$s.Read($b, 0, 32); $n = [BitConverter]::ToUInt16($b, 8); $s.Position = 0 }     # A .DBF gives its header's length.
        $b = New-Object byte[] $n
        [void]$s.Read($b, 0, $n)
        return [Convert]::ToBase64String($b)
    } finally { $s.Dispose() }
}

Get-ChildItem -LiteralPath $Root -Directory | ForEach-Object {
    $dir = $_
    $seen = @{}
    $items = New-Object System.Collections.ArrayList
    foreach ($f in Get-ChildItem -LiteralPath $dir.FullName -File | Where-Object { $_.Name -ne 'files.json' } | Sort-Object Name) {
        $seen[$f.Name.ToLowerInvariant()] = $true
        [void]$items.Add([ordered]@{ name = $f.Name; kind = 'file'; size = $f.Length })
    }
    $shared = Join-Path $Shared $dir.Name
    $linked = 0
    if (Test-Path -LiteralPath $shared -PathType Container) {
        foreach ($f in Get-ChildItem -LiteralPath $shared -File | Where-Object { $_.Name -ne 'files.json' } | Sort-Object Name) {
            if ($seen.ContainsKey($f.Name.ToLowerInvariant())) { continue }
            $url = '/DrawMapWeb_Names2/data/' + [Uri]::EscapeDataString($dir.Name) + '/' + [Uri]::EscapeDataString($f.Name)
            $item = [ordered]@{ name = $f.Name; kind = 'file'; size = $f.Length; url = $url; hash = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.Substring(0, 16).ToLowerInvariant() }
            $head = Get-Head $f
            if ($head) { $item.head = $head }
            [void]$items.Add($item)
            $linked++
        }
    }
    $json = if ($items.Count -eq 0) { '[]' } else { ConvertTo-Json -InputObject @($items) -Depth 3 }
    [IO.File]::WriteAllText((Join-Path $dir.FullName 'files.json'), $json, (New-Object Text.UTF8Encoding $false))
    "{0}: {1} files here, {2} read from the DrawMapWeb_Names2 site" -f $dir.Name, ($items.Count - $linked), $linked
}
