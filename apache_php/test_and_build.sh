#!/bin/bash

docker compose stop && docker compose rm -f && docker rmi -f rootless_apache_php:latest && docker compose up --build -d