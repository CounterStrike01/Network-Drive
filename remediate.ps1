# Temporarily bypass script execution policy
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Define variables
$DriveLetter = "Q:"
$RemotePath = "\\qnap1\nsf"

# Remove existing drive mapping if it exists
$null = net use $DriveLetter /delete /y

# Remove any existing session to the server
$null = net use \\qnap1 /delete

# Map the drive using the current domain user's credentials
$null = net use $DriveLetter $RemotePath /persistent:yes
