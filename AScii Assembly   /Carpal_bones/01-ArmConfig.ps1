# 01-ArmConfig.ps1 - Central settings for the ASCII-vision robotic arm
$Script:ArmConfig = @{
    GridSize       = 8        # Shapes are normalised to an NxN grid before matching
    MinConfidence  = 0.55     # Below this score the shape is reported as 'Unknown'
    SimulationMode = $true    # $true = print commands only, $false = send over serial
    SerialPort     = 'COM3'
    BaudRate       = 115200
    StepDelayMs    = 250      # Pause between waypoints
    JointLimits    = @{ Min = 20; Max = 160 }   # Safe servo range in degrees
    HomePose       = @{ Base = 90; Shoulder = 90; Elbow = 90; Wrist = 90; Gripper = 0 }
}
