#!/bin/bash
export LC_ALL=C
{
    date
    echo "User: $(whoami)"
    echo "Host: $(hostname)"
    uname -srm
    echo "Bits: $(getconf LONG_BIT)"
    . /etc/os-release
    echo "$PRETTY_NAME"
    lscpu | grep -E '^CPU\(s\):|Model name:|MHz|^L[123]'
    lscpu | grep -q MHz || echo "CPU MHz: n/a"
    lscpu | grep -q "^L[123]" || echo "L1/L2/L3 cache: n/a"
    echo "Logical CPUs: $(nproc --all)"
    grep MemTotal /proc/meminfo
    for field in board_name bios_version bios_date; do
        value=$(cat "/sys/class/dmi/id/$field" 2>/dev/null)
        echo "$field: ${value:-n/a}"
    done
    echo "PCI:"
    lspci
} > inventory.txt
