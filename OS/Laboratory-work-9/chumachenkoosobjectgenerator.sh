#!/bin/bash

n=29
count=$((30 + n))

mkdir -p source_dir
touch source_dir/example.txt

echo "Створюю $count символічних зв'язків..."

for ((i=1; i<=count; i++)); do

    rand=$RANDOM

    linkname="slink${rand}"

    ln -s source_dir/example.txt "$linkname"
done

echo "Готово! Список символічних зв'язків:"
ls -l slink*


