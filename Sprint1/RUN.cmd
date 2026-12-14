@echo off
cd /d "%~dp0"
docker info >nul 2>&1 || goto missing
docker compose run --build --rm demo || goto failed
echo Demo finished successfully.
pause
exit /b 0
:missing
echo Start Docker Desktop with Linux containers and retry.
goto end
:failed
echo Check the error above. Stop the previous sprint if port 8080 is busy.
:end
pause
exit /b 1
