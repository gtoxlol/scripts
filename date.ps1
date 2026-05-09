Write-Host "===== date-changer ====="

$dir = Read-Host "enter path to a folder"

$dir = $dir -replace '"', ''

if (!(Test-Path $dir)) {
    Write-Host "this folder doesnt exist"
    pause
    exit
}

$d = Read-Host "enter date (like 2026-01-01 00:00:00)"

try {
    $newDate = Get-Date $d
}
catch {
    Write-Host "youre dumb af"
    pause
    exit
}

Write-Host "doing some magic"

gci $dir -Recurse -Force | ForEach-Object {
    try {
        $_.CreationTime = $newDate
        $_.LastWriteTime = $newDate
        $_.LastAccessTime = $newDate
    }
    catch {
        Write-Host "not changed: $($_.FullName)"
    }
}

try {
    $root = Get-Item $dir
    $root.CreationTime = $newDate
    $root.LastWriteTime = $newDate
    $root.LastAccessTime = $newDate
}
catch {
}

Write-Host "all done"
pause
