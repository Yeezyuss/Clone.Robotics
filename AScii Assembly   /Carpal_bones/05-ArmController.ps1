# 05-ArmController.ps1 - Turns a recognised shape into arm motion

$Script:ArmPort = $null

function Get-ShapeWaypoints {
    param([string]$Shape)
    switch ($Shape) {
        'Circle'         { 0..12 | ForEach-Object { $a = 2 * [math]::PI * $_ / 12; ,@((0.5 + 0.5 * [math]::Cos($a)), (0.5 + 0.5 * [math]::Sin($a))) } }
        'Square'         { ,@(0,0), ,@(1,0), ,@(1,1), ,@(0,1), ,@(0,0) }
        'Triangle'       { ,@(0.5,0), ,@(1,1), ,@(0,1), ,@(0.5,0) }
        'Cross'          { ,@(0.5,0), ,@(0.5,1), ,@(0.5,0.5), ,@(0,0.5), ,@(1,0.5) }
        'Diamond'        { ,@(0.5,0), ,@(1,0.5), ,@(0.5,1), ,@(0,0.5), ,@(0.5,0) }
        'ArrowRight'     { ,@(0,0.5), ,@(1,0.5), ,@(0.6,0.1), ,@(1,0.5), ,@(0.6,0.9) }
        'HorizontalLine' { ,@(0,0.5), ,@(1,0.5) }
        'VerticalLine'   { ,@(0.5,0), ,@(0.5,1) }
        'Dot'            { ,@(0.5,0.5) }
        default          { @() }
    }
}

# Simple placeholder mapping (x,y in 0..1 -> servo angles). Replace with real inverse kinematics.
function ConvertTo-ArmPose {
    param([double]$X, [double]$Y)
    $lim = $Script:ArmConfig.JointLimits
    $clamp = { param($v) [int][math]::Min($lim.Max, [math]::Max($lim.Min, $v)) }
    $pose = @{} + $Script:ArmConfig.HomePose
    $pose.Base     = & $clamp (45 + $X * 90)
    $pose.Shoulder = & $clamp (45 + $Y * 90)
    return $pose
}

function Send-ArmPose {
    param([hashtable]$Pose)
    $cmd = 'B{0} S{1} E{2} W{3} G{4}' -f $Pose.Base, $Pose.Shoulder, $Pose.Elbow, $Pose.Wrist, $Pose.Gripper
    if ($Script:ArmConfig.SimulationMode) {
        Write-Host "  [SIM] $cmd" -ForegroundColor DarkGray
        return
    }
    if ($null -eq $Script:ArmPort) {
        $Script:ArmPort = [System.IO.Ports.SerialPort]::new($Script:ArmConfig.SerialPort, $Script:ArmConfig.BaudRate)
        $Script:ArmPort.Open()
    }
    $Script:ArmPort.WriteLine($cmd)
}

function Close-ArmConnection {
    if ($null -ne $Script:ArmPort -and $Script:ArmPort.IsOpen) { $Script:ArmPort.Close() }
    $Script:ArmPort = $null
}

function Invoke-ArmAction {
    param([string]$Shape)
    $points = @(Get-ShapeWaypoints -Shape $Shape)
    if ($points.Count -eq 0) {
        Write-Host "  No action for '$Shape' - arm stays at home." -ForegroundColor Yellow
        return
    }
    Write-Host "  Tracing '$Shape' ($($points.Count) waypoints)" -ForegroundColor Cyan
    foreach ($p in $points) {
        Send-ArmPose -Pose (ConvertTo-ArmPose -X $p[0] -Y $p[1])
        Start-Sleep -Milliseconds $Script:ArmConfig.StepDelayMs
    }
    Send-ArmPose -Pose $Script:ArmConfig.HomePose
}
