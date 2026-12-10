#!/bin/bash


if [[ $# -lt 1 ]]; then
    echo "Для команди $0 треба вказати параметр"
    exit 1
fi

param=$1

value=$(grep -w "^$param" /proc/meminfo)

if [[ -z "value" ]]; then
    echo "Параметр '$param' не знайдено"
    exit 1
fi

echo "$value"

if [[ $# -ge 2 && $2 == "info" ]]; then
    case $param in
        SwapFree)
            echo "🔹 SwapFree – обсяг вільної пам’яті підкачки (swap)."
            ;;
        MemFree)
            echo "🔹 MemFree – кількість вільної оперативної пам’яті (RAM)."
            ;;
        Buffers)
            echo "🔹 Buffers – пам’ять, використана ядром для кешу буферів."
            ;;
        *)
            echo "🔹 Опис для параметра '$param' відсутній."
            ;;
    esac
fi
