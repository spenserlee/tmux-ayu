#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
THEME_OPTION="@tmux-ayu"
DEFAULT_THEME="dark"

get_theme() {
	local option="$1"
	local default_value="$2"
	local option_value
	option_value=$(tmux show-option -gqv "$option")
	if [ -z "$option_value" ]; then
		echo "$default_value"
	else
		echo "$option_value"
	fi
}

main() {
	local theme
	theme=$(get_theme "$THEME_OPTION" "$DEFAULT_THEME")
	local script="$CURRENT_DIR/tmux-ayu-${theme}.tmux"
	if [[ -f "$script" ]]; then
		bash "$script"
	fi
}

main
