param([Parameter(Mandatory=$true)][ValidateRange(1,9)][int]$Lab, [ValidateSet('screenshot','video')][string]$Mode='screenshot',[string]$Name='demo',[ValidateRange(1,180)][int]$Seconds=45,[string]$Serial='')
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
$adbArgs=@(); if($Serial){$adbArgs=@('-s',$Serial)}
$dir=Join-Path $PSScriptRoot ('evidence/lab{0:00}' -f $Lab)
New-Item -ItemType Directory -Force -Path $dir | Out-Null
if($Name -notmatch '^[a-zA-Z0-9_-]+$'){throw 'Use letters, numbers, underscores or hyphens for Name.'}
if($Mode -eq 'screenshot'){
    $remote='/sdcard/flutter_lab_capture.png'; $local=Join-Path $dir "$Name.png"
    adb @adbArgs shell screencap -p $remote
}else{
    $remote='/sdcard/flutter_lab_capture.mp4'; $local=Join-Path $dir "$Name.mp4"
    Write-Host "Recording for $Seconds seconds. Interact with the app now. Android screenrecord does not reliably record audio; use OBS for Lab 5."
    adb @adbArgs shell screenrecord --time-limit $Seconds $remote
}
if($LASTEXITCODE -ne 0){throw 'Capture failed.'}
adb @adbArgs pull $remote $local
if($LASTEXITCODE -ne 0){throw 'Pull failed.'}
adb @adbArgs shell rm $remote
Write-Host "Saved $local"
