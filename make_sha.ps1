$ErrorActionPreference = 'Stop'
$publish = Join-Path $PSScriptRoot '.\FFBackup'

foreach ($name in 'FFBackup.7z', 'Backup.7z') {
    $pkg = Join-Path $publish $name
    $hash = (Get-FileHash $pkg -Algorithm SHA256).Hash.ToLower()
    Set-Content "$pkg.sha256" $hash -NoNewline -Encoding ascii
    Write-Host "$name.sha256 = $hash"
}
