#!/bin/bash

if [ -f .env ]; then
    export $(cat .env | xargs)
fi

cd ./backend/services/order/cmd/app

go run main.go --base-path / "$@"

cd -
