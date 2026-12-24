#!/bin/sh
set -eu
cd "$(dirname "$0")"
docker compose up -d --build --wait
docker compose ps
docker compose exec -T app python - < tests/test_api.py
docker compose exec -T db psql -U campusbook -d campusbook -c "SELECT id,day,hour,state FROM bookings ORDER BY id DESC LIMIT 6"
docker compose exec -T core tail -n 6 /var/log/campusbook/actions.log
docker compose exec -T core campusbook --race unsafe
docker compose exec -T core campusbook --race safe
