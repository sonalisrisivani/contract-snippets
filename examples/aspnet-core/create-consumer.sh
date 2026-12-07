#!/usr/bin/env bash
set -euo pipefail

example=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
consumer=${1:?Usage: bash create-consumer.sh NEW_DIRECTORY}

# Require a new directory so no old build output or checker can affect the test.
mkdir -- "$consumer"
mkdir -- "$consumer/OrdersApi"
cp -- "$example/OrdersApi/"{OrdersApi.csproj,Program.cs,.gitignore} "$consumer/OrdersApi/"
cp -- "$example/orders.md" "$consumer/README.md"
git -C "$consumer" init --quiet
git -C "$consumer" add .
