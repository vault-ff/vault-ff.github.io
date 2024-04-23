@echo off
setlocal
rem Senhas dos pacotes vêm do ambiente (nunca grave senhas neste arquivo):
rem   FFBACKUP_UPDATE_PASSWORD        -> FFBackup.7z
rem   FFBACKUP_BACKUP_UPDATE_PASSWORD -> Backup.7z
if not defined FFBACKUP_UPDATE_PASSWORD (
  echo Defina FFBACKUP_UPDATE_PASSWORD antes do upload.
  exit /b 1
)
if not defined FFBACKUP_BACKUP_UPDATE_PASSWORD (
  echo Defina FFBACKUP_BACKUP_UPDATE_PASSWORD antes do upload.
  exit /b 1
)

"C:\Program Files\7-Zip\7z.exe" a -t7z ".\FFBackup\FFBackup.7z" "..\FF-VaultBackup\dist\FFBackup.exe" "-p%FFBACKUP_UPDATE_PASSWORD%" -mhe=on || exit /b 1
"C:\Program Files\7-Zip\7z.exe" a -t7z ".\FFBackup\Backup.7z" "..\FF-VaultBackup\dist\Backup.exe" "-p%FFBACKUP_BACKUP_UPDATE_PASSWORD%" -mhe=on || exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0make_sha.ps1"
if errorlevel 1 (
  echo Falha ao gerar os .sha256. Upload cancelado.
  exit /b 1
)

git pull
git add .
git commit --amend -m "Update FFBackup.7z"
git push -f
