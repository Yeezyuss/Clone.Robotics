# 04-ShapeRecognizer.ps1 - Template matching on normalised ASCII grids

$Script:Templates = $null

function Initialize-ShapeTemplates {
    if ($null -ne $Script:Templates) { return }
    $n = $Script:ArmConfig.GridSize
    $Script:Templates = [ordered]@{}
    foreach ($name in $Script:ShapeLibrary.Keys) {
        $Script:Templates[$name] = (Get-NormalizedGrid -Lines $Script:ShapeLibrary[$name] -N $n).Grid
    }
}

function Get-Jaccard {
    param([bool[,]]$A, [bool[,]]$B, [int]$N)
    $inter = 0; $union = 0
    for ($r = 0; $r -lt $N; $r++) {
        for ($c = 0; $c -lt $N; $c++) {
            if ($A[$r, $c] -and $B[$r, $c]) { $inter++ }
            if ($A[$r, $c] -or $B[$r, $c]) { $union++ }
        }
    }
    if ($union -eq 0) { return 0.0 }
    return $inter / $union
}

# Fraction of A's ink that lies within one cell of B's ink
function Get-Coverage {
    param([bool[,]]$A, [bool[,]]$B, [int]$N)
    $total = 0; $hit = 0
    for ($r = 0; $r -lt $N; $r++) {
        for ($c = 0; $c -lt $N; $c++) {
            if (-not $A[$r, $c]) { continue }
            $total++
            $near = $false
            for ($dr = -1; $dr -le 1 -and -not $near; $dr++) {
                for ($dc = -1; $dc -le 1; $dc++) {
                    $rr = $r + $dr; $cc = $c + $dc
                    if ($rr -ge 0 -and $rr -lt $N -and $cc -ge 0 -and $cc -lt $N -and $B[$rr, $cc]) { $near = $true; break }
                }
            }
            if ($near) { $hit++ }
        }
    }
    if ($total -eq 0) { return 0.0 }
    return $hit / $total
}

function Get-ShapeMatch {
    param([string[]]$Lines)
    Initialize-ShapeTemplates
    $n = $Script:ArmConfig.GridSize
    $norm = Get-NormalizedGrid -Lines $Lines -N $n
    if ($null -eq $norm) {
        return [pscustomobject]@{ Shape = 'Nothing'; Confidence = 1.0; Scores = @{} }
    }

    # Degenerate cases that a grid comparison would blur
    if ($norm.Width -eq 1 -and $norm.Height -eq 1) { return [pscustomobject]@{ Shape = 'Dot'; Confidence = 1.0; Scores = @{} } }
    if ($norm.Height -eq 1) { return [pscustomobject]@{ Shape = 'HorizontalLine'; Confidence = 1.0; Scores = @{} } }
    if ($norm.Width -eq 1)  { return [pscustomobject]@{ Shape = 'VerticalLine'; Confidence = 1.0; Scores = @{} } }

    $scores = [ordered]@{}
    foreach ($name in $Script:Templates.Keys) {
        $t = $Script:Templates[$name]
        $jac = Get-Jaccard -A $norm.Grid -B $t -N $n
        $cov = [math]::Min((Get-Coverage -A $norm.Grid -B $t -N $n), (Get-Coverage -A $t -B $norm.Grid -N $n))
        $scores[$name] = [math]::Round(0.6 * $jac + 0.4 * $cov, 3)
    }
    $best = $scores.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 1
    $shape = if ($best.Value -ge $Script:ArmConfig.MinConfidence) { $best.Key } else { 'Unknown' }
    return [pscustomobject]@{ Shape = $shape; Confidence = $best.Value; Scores = $scores }
}
