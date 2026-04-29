#!/bin/bash 

docker compose down 

docker rm -vf $(docker ps -aq)

# docker system prune -af --volumes # with greate power comes great responsibility
