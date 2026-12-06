# 03-AsciiParser.ps1 - Turns raw ASCII text into a clean NxN ink grid

function ConvertTo-AsciiGrid {
    param([string[]]$Lines)
    $Lines = @($Lines | Where-Object { $null -ne $_ })
    if ($Lines.Count -eq 0) { return $null }
    $h = $Lines.Count
    $w = ($Lines | ForEach-Object { $_.Length } | Measure-Object -Maximum).Maximum
    if ($w -eq 0) { return $null }
    $grid = [bool[,]]::new($h, $w)
    for ($r = 0; $r -lt $h; $r++) {
        for ($c = 0; $c -lt $Lines[$r].Length; $c++) {
            $ch = $Lines[$r][$c]
            $grid[$r, $c] = ($ch -ne ' ' -and $ch -ne "`t")
        }
    }
    return ,$grid
}

function Get-GridCrop {
    param([bool[,]]$Grid)
    $h = $Grid.GetLength(0); $w = $Grid.GetLength(1)
    $r0 = $h; $r1 = -1; $c0 = $w; $c1 = -1
    for ($r = 0; $r -lt $h; $r++) {
        for ($c = 0; $c -lt $w; $c++) {
            if ($Grid[$r, $c]) {
                if ($r -lt $r0) { $r0 = $r }; if ($r -gt $r1) { $r1 = $r }
                if ($c -lt $c0) { $c0 = $c }; if ($c -gt $c1) { $c1 = $c }
            }
        }
    }
    if ($r1 -lt 0) { return $null }
    $out = [bool[,]]::new(($r1 - $r0 + 1), ($c1 - $c0 + 1))
    for ($r = $r0; $r -le $r1; $r++) {
        for ($c = $c0; $c -le $c1; $c++) { $out[($r - $r0), ($c - $c0)] = $Grid[$r, $c] }
    }
    return ,$out
}

# Max-pool resize so thin lines survive shrinking
function Resize-Grid {
    param([bool[,]]$Grid, [int]$N)
    $h = $Grid.GetLength(0); $w = $Grid.GetLength(1)
    $out = [bool[,]]::new($N, $N)
    for ($i = 0; $i -lt $N; $i++) {
        $ra = [int][math]::Floor($i * $h / $N)
        $rb = [int][math]::Max($ra, [math]::Ceiling(($i + 1) * $h / $N) - 1)
        for ($j = 0; $j -lt $N; $j++) {
            $ca = [int][math]::Floor($j * $w / $N)
            $cb = [int][math]::Max($ca, [math]::Ceiling(($j + 1) * $w / $N) - 1)
            $hit = $false
            for ($r = $ra; $r -le $rb -and -not $hit; $r++) {
                for ($c = $ca; $c -le $cb; $c++) {
                    if ($Grid[$r, $c]) { $hit = $true; break }
                }
            }
            $out[$i, $j] = $hit
        }
    }
    return ,$out
}

# Keep only edge cells so filled and hollow versions of a shape match
function Get-GridOutline {
    param([bool[,]]$Grid, [int]$N)
    $out = [bool[,]]::new($N, $N)
    for ($r = 0; $r -lt $N; $r++) {
        for ($c = 0; $c -lt $N; $c++) {
            if (-not $Grid[$r, $c]) { continue }
            $edge = ($r -eq 0 -or $c -eq 0 -or $r -eq $N - 1 -or $c -eq $N - 1 -or
                     -not $Grid[($r - 1), $c] -or -not $Grid[($r + 1), $c] -or
                     -not $Grid[$r, ($c - 1)] -or -not $Grid[$r, ($c + 1)])
            $out[$r, $c] = $edge
        }
    }
    return ,$out
}

function Get-NormalizedGrid {
    param([string[]]$Lines, [int]$N)
    $raw = ConvertTo-AsciiGrid -Lines $Lines
    if ($null -eq $raw) { return $null }
    $crop = Get-GridCrop -Grid $raw
    if ($null -eq $crop) { return $null }
    $res = Resize-Grid -Grid $crop -N $N
    $out = Get-GridOutline -Grid $res -N $N
    return [pscustomobject]@{
        Grid   = $out
        Width  = $crop.GetLength(1)
        Height = $crop.GetLength(0)
    }
}
