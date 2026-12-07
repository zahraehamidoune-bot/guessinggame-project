bash guessinggame.sh#!/usr/bin/env bash

get_file_count() {
    local count
    count=$(ls -1 | wc -l)
    echo "$count"
}

target=$(get_file_count)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$guess" -ne "$target" ]
do
    read -r guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif :"
    elif [ "$guess" -lt "$target" ]
    then
        echo "Trop bas ! Essayez encore :"
    elif [ "$guess" -gt "$target" ]
    then
        echo "Trop haut ! Essayez encore :"
    fi
done

echo "Félicitations ! Il y a bien $target fichier(s) dans ce répertoire."