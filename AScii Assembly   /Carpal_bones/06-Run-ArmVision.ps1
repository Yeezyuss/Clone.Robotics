<#
.SYNOPSIS  Main entry point: the arm "sees" ASCII art, recognises the figure, and acts.
.EXAMPLE   .\06-Run-ArmVision.ps1 -Demo
.EXAMPLE   .\06-Run-ArmVision.ps1 -Path .\my-figure.txt
.EXAMPLE   .\06-Run-ArmVision.ps1 -Path .\my-figure.txt -Live   # sends to the serial port
#>
[CmdletBinding()]
param(
    [string]$Path,
    [switch]$Demo,
    [switch]$Live
)

. (Join-Path $PSScriptRoot '01-ArmConfig.ps1')
. (Join-Path $PSScriptRoot '02-AsciiLibrary.ps1')
. (Join-Path $PSScriptRoot '03-AsciiParser.ps1')
. (Join-Path $PSScriptRoot '04-ShapeRecognizer.ps1')
. (Join-Path $PSScriptRoot '05-ArmController.ps1')

if ($Live) { $Script:ArmConfig.SimulationMode = $false }

function Show-AndAct {
    param([string]$Title, [string[]]$Lines)
    Write-Host "`n=== $Title ===" -ForegroundColor Green
    $Lines | ForEach-Object { Write-Host "  $_" }
    $m = Get-ShapeMatch -Lines $Lines
    Write-Host ("  Seen: {0} (confidence {1:P0})" -f $m.Shape, $m.Confidence) -ForegroundColor Magenta
    Invoke-ArmAction -Shape $m.Shape
}

try {
    if ($Path) {
        if (-not (Test-Path $Path)) { throw "File not found: $Path" }
        Show-AndAct -Title (Split-Path $Path -Leaf) -Lines (Get-Content $Path)
    }
    else {
        foreach ($name in $Script:ShapeLibrary.Keys) {
            Show-AndAct -Title "Library: $name" -Lines $Script:ShapeLibrary[$name]
        }
        # Extra tests: a filled, larger square and a single line
        $filled = 1..6 | ForEach-Object { '############' }
        Show-AndAct -Title 'Filled square (test)' -Lines $filled
        Show-AndAct -Title 'Horizontal line (test)' -Lines @('----------')
    }
}
finally {
    Close-ArmConnection
}
