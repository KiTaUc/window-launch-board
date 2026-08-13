$root=Split-Path $PSScriptRoot -Parent
$board=Join-Path $env:TEMP 'launch-board.json'
@{name='Preview';apps=@(@{path='C:\missing.exe';arguments=''})}|ConvertTo-Json -Depth 4|Set-Content -Encoding UTF8 $board
& (Join-Path $root 'src/window-launch-board.ps1') -BoardPath $board
Remove-Item $board -Force

