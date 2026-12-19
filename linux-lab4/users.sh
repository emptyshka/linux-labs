#!/bin/bash
# Только для изолированной учебной ВМ.
set -eu
[[ $# == 2 && $EUID == 0 ]] || exit 1
[[ $1 =~ ^[1-9][0-9]?$ && $2 =~ ^[0-9]{1,4}$ ]] || exit 1
start=$((10#$2))
for ((i=start; i<start+$1; i++)); do
    if id "u$i" >/dev/null 2>&1; then
        echo "u$i уже существует" >&2
        exit 1
    fi
done
for ((i=start; i<start+$1; i++)); do
    useradd -m -s /bin/bash "u$i"
    printf 'u%d:DerParol%d\n' "$i" "$i" | chpasswd
done
