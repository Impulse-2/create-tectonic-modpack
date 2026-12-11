param([string]$McDir = "$env:APPDATA\.minecraft")
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$mods = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot "mods.json") | ConvertFrom-Json
$modsDir = Join-Path $McDir "mods"
New-Item -ItemType Directory -Force $modsDir | Out-Null
Write-Host "Папка модов: $modsDir"

# Посторонние .jar не удаляем, а переносим в резервную папку
$wanted = $mods | Where-Object { -not $_.dir -or $_.dir -eq "mods" } | ForEach-Object { $_.name }
$extra = Get-ChildItem $modsDir -Filter *.jar | Where-Object { $wanted -notcontains $_.Name }
if ($extra) {
    $backup = Join-Path $McDir ("mods_backup_" + (Get-Date -Format "yyyyMMdd_HHmmss"))
    New-Item -ItemType Directory -Force $backup | Out-Null
    $extra | Move-Item -Destination $backup
    Write-Host "Старые моды ($($extra.Count)) перенесены в $backup" -ForegroundColor Yellow
}

$i = 0; $failed = 0
foreach ($m in $mods) {
    $i++
    $dir = if ($m.dir) { Join-Path $McDir $m.dir } else { $modsDir }
    New-Item -ItemType Directory -Force $dir | Out-Null
    $dest = Join-Path $dir $m.name
    if ((Test-Path $dest) -and ((Get-FileHash $dest -Algorithm SHA512).Hash -eq $m.sha512.ToUpper())) {
        Write-Host "[$i/$($mods.Count)] уже есть: $($m.name)"; continue
    }
    Write-Host "[$i/$($mods.Count)] скачиваю: $($m.name)"
    try {
        Invoke-WebRequest -Uri $m.url -OutFile $dest -UseBasicParsing
        if ((Get-FileHash $dest -Algorithm SHA512).Hash -ne $m.sha512.ToUpper()) { throw "контрольная сумма не совпала" }
    } catch {
        Write-Host "  ОШИБКА: $($_.Exception.Message)" -ForegroundColor Red
        Remove-Item $dest -ErrorAction SilentlyContinue; $failed++
    }
}
if ($failed) { Write-Host "Не скачалось файлов: $failed. Запустите скрипт ещё раз." -ForegroundColor Red }
else { Write-Host "Готово! Все $($mods.Count) файлов (моды и шейдеры) установлены." -ForegroundColor Green }
