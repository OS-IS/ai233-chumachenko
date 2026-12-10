#!/bin/bash

read -p "Введіть назву групи: " groupname


if [[ -z "$groupname" || ${#groupname} -gt 18 ]]; then
    echo "Помилка: назва групи порожня або перевищує 18 символів."
    exit 1
fi


if echo "$groupname" | grep -qE '[0-9]{16,}'; then
    echo "Помилка: назва містить більше ніж 15 цифр підряд."
    exit 1
fi

groupinfo=$(getent group "$groupname")
if [ -z "$groupinfo" ]; then
    echo "Помилка: група '$groupname' не існує."
    exit 1
fi

if sudo groupdel "$groupname"; then
    echo "Групу '$groupname' успішно видалено."
else
    echo "Помилка при видаленні групи '$groupname'."
fi
