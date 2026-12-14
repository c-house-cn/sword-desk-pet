$ErrorActionPreference = 'SilentlyContinue'
$appDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $appDir 'index.html'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop '百剑归宗工位护法剑阵.lnk'

# Find Edge or Chrome for crisp borderless desktop widget mode
$browser = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe" }
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe" }

$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($lnkPath)
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  $sc.TargetPath = $browser
  $sc.Arguments = "--app=`"$fileUri`" --window-size=1280,820"
} else {
  $sc.TargetPath = $htmlPath
}
$sc.WorkingDirectory = $appDir
$sc.Description = '72柄流光飞剑在桌面结成青竹太极八卦护法阵，随键鼠游龙追击与万剑归宗全屏流星剑雨'
$sc.Save()

Write-Output "✅ 已成功部署【百剑归宗工位护法剑阵】到电脑桌面：$lnkPath"
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  Start-Process -FilePath $browser -ArgumentList "--app=`"$fileUri`" --window-size=1280,820"
} else {
  Start-Process $htmlPath
}
