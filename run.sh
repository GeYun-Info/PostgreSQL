#!/bin/bash
echo "Available commands:"
echo ""
echo "  build       - docker compose build --no-cache"
echo "  up          - docker compose up -d"
echo "  down        - docker compose down"
echo "  start       - docker compose start"
echo "  stop        - docker compose stop"
echo "  logs        - docker compose logs -f db"
echo "  restart     - docker compose restart db"
echo "  migrate     - docker compose exec db sh -c 'psql -U \"\$POSTGRES_USER\" -d \"\$POSTGRES_DB\"'"
echo "  exec        - docker compose exec db sh"
echo "  uproot      - docker exec -i postgres_server psql -U postgres < ./init.sql"
echo ""
echo ""

read -p "Enter command: " CMD

case "$CMD" in
  build) docker compose build --no-cache ;;
  up) docker compose up -d ;;
  down) docker compose down ;;
  start) docker compose start ;;
  stop) docker compose stop ;;
  logs) docker compose logs -f db ;;
  restart) docker compose restart db ;;
  migrate) docker compose exec db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"' ;;
  exec) docker compose exec db sh ;;
  uproot) docker exec -i postgres_server psql -U postgres < ./init.sql ;;
  *) echo "Unknown command: $CMD" ;;
esac
