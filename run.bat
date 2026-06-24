@echo off
echo Available commands:
echo.
echo  build       - docker compose build --no-cache
echo  up          - docker compose up -d
echo  down        - docker compose down
echo  start        - docker compose start
echo  stop        - docker compose stop
echo  logs        - docker compose logs -f db
echo  restart     - docker compose restart db
echo  migrate     - docker compose exec db sh -c "psql -U $POSTGRES_USER -d $POSTGRES_DB"
echo  exec        - docker compose exec db sh
echo  uproot      - up root
echo.
echo.

set /p CMD="Enter command: "
if "%CMD%"=="build" docker compose build --no-cache
if "%CMD%"=="up" docker compose up -d
if "%CMD%"=="down" docker compose down
if "%CMD%"=="start" docker compose start
if "%CMD%"=="stop" docker compose stop
if "%CMD%"=="logs" docker compose logs -f db
if "%CMD%"=="restart" docker compose restart db
if "%CMD%"=="migrate" docker compose exec db sh -c "psql -U $POSTGRES_USER -d $POSTGRES_DB"
if "%CMD%"=="exec" docker compose exec db sh
if "%CMD%"=="uproot" docker exec -i postgres_server psql -U postgres < ./init.sql
