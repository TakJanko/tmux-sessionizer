#!/usr/bin/env bash

create_preset() {
	read -p "Enter preset name: " name 
	i=1
	commands=()
	while read -rp "Enter commands for window $i ('blank' for blank zsh and q for end): " input && [[ "$input" != "q" ]]; do
    ((i++))
		commands+=("$input")
	done
	commands=("$name" "${commands[@]}")
	line=$(printf "%s ; " "${commands[@]}")
	line=${line% ; }
	echo "$line" >> tmux-session-presets
}

remove_preset(){	#TODO

}

blank_session(){	#TODO

}

create_session(){	#TODO

}

options=("add preset" "remove preset" "blank session")

while read -r ID _; do
  options+=("$ID")
done < tmux-session-presets

option=$(printf '%s\n' "${options[@]}" | fzf --prompt="Chose one option: ")

# Sprawdzenie czy coś wybrano
if [[ "$option" == "add preset" ]]; then
  create_preset
elif [[ "$option" == "remove preset" ]]; then
	remove_preset
elif [[ "$option" == "blank session" ]]; then
	blank_session
else
	create_session
fi


