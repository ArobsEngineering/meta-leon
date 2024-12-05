#!/bin/bash

docker run -e HOST_UID=$(id -u) -e HOST_GID=$(id -g) -v "$(pwd):/workspace" -w /workspace -it ubuntu-22.04-yocto
