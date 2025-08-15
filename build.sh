#!/bin/bash

set -ex

docker buildx build --network host -t planka:base -f Dockerfile.base .
docker buildx build --network host -t planka -f Dockerfile .

docker compose up --detach --no-start
docker start planka-postgres
sleep 5
#docker exec -i planka-postgres psql --username=postgres planka < planka.sql
docker start planka
