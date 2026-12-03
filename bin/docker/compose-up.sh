#!/usr/bin/env bash

set -e 

docker-compose up -d url-shortner-postgres

WAIT_FOR_PG_ISREADY="while ! pg_isready --quiet; do sleep 1; done;"
docker-compose exec url-shortner-postgres bash -c "$WAIT_FOR_PG_ISREADY"


NODE_ENV='local'
source .env

# it creates a database if it doesn't exist yet
docker-compose exec url-shortner-postgres \
  su - postgres -c "psql $URL_SHORTNER_DB_NAME -c '' || createdb $URL_SHORTNER_DB_NAME"

# Run migrations in this environment.
docker-compose run --rm -T -e NODE_ENV=$NODE_ENV url-shortner-api npx sequelize-cli db:migrate


# Run seeders in this environment.
docker-compose run --rm -T -e NODE_ENV=$NODE_ENV url-shortner-api npx sequelize-cli db:seed:all

docker-compose up --build -d