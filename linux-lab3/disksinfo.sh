#!/bin/bash
printf "Disk\tBytes\tSector\tSectors\n"
lsblk -bdn -o NAME,SIZE,LOG-SEC,TYPE |
while read -r name bytes sector kind; do
    [[ $kind == disk ]] || continue
    printf "%s\t%s\t%s\t%s\n" "$name" "$bytes" "$sector" \
        "$((bytes / sector))"
done
