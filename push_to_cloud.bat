@echo off
echo =======================================
echo    Konta Proverbs - Cloud Sync Tool
echo =======================================
echo.
echo Running Fast Import (npx)...
echo.
npx -y -p node-firestore-import-export firestore-import -a assets/data/Proverb-SDK.json -b assets/data/Proverbs.json
echo.
echo =======================================
echo Sync process finished.
echo =======================================
pause
