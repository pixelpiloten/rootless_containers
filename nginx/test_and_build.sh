#!/bin/bash

docker compose stop && docker compose rm -f && docker rmi -f rootless_nginx:latest && docker compose up --build -d