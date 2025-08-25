#!/bin/bash

for i in {1..10}; do
    # Дата в формате HH:MM:SS
    TIME=$(date +"%H:%M:%S")

    PROC_COUNT=$(ps -ef | wc -l)

    echo "$TIME - $PROC_COUNT"

    sleep 5   
done

cat /proc/cpuinfo > cpuinfo.txt

grep '^NAME=' /etc/os-release > osinfo.txt

grep '^NAME=' /etc/os-release | awk -F '=' '{print $2}' | tr -d '"' > osname.txt

for i in {50..100}; do
    touch "${i}.txt"
done
