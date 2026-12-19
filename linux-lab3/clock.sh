#!/bin/bash
[[ $# == 1 ]] || exit 1
while true; do
    date '+%F %T' >> "$1" || exit 1
    sleep 3
done
