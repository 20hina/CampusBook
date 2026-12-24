@echo off
cd /d "%~dp0"
docker info >nul 2>&1 || goto missing
docker compose up -d --build --wait || goto failed
docker compose ps || goto failed
docker compose exec -T app python - < tests/test_api.py || goto failed
docker compose exec -T db psql -U campusbook -d campusbook -c "SELECT id,day,hour,state FROM bookings ORDER BY id DESC LIMIT 6" || goto failed
docker compose exec -T core tail -n 6 /var/log/campusbook/actions.log || goto failed
docker compose exec -T core campusbook --race unsafe || goto failed
docker compose exec -T core campusbook --race safe || goto failed
start "" http://localhost:8080/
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
