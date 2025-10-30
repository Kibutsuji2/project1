#!/bin/bash


set -e

echo "1- Build des images Docker en cours ..."
docker-compose build

echo "2- Lancement des conteneurs en cours ..."
docker-compose up --abort-on-container-exit

echo "3- Nettoyage en cours ..."
docker-compose down


