#!/bin/bash

title=$(playerctl metadata --format '{{ title }}')
artist=$(playerctl metadata --format '{{ artist }}')
player=$(playerctl metadata --format '{{ playerName }}')

# Обрезаем название, если длиннее 17 символов
if (( ${#title} > 17 )); then
    title="${title:0:17}..."
fi

# Добавляем значок, если Spotify
if [[ "$player" == "spotify" ]]; then
    player=" "
		echo "$player$title - $artist
else
    player=""
fi

