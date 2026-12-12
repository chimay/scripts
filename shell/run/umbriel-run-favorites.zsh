#!/usr/bin/env zsh

#export PATH=$PATH:~/racine/shell/run

um() {
    umbriel msg "$@"
}

# tmux sessions {{{1

tmux_sessions=( $(tmux list-sessions -F "#{session_name}") )

(( $#tmux_sessions == 1 )) && {
	echo Only one tmux session : renaming it to principal
	echo
	tmux rename-session principal

# 	echo Creating tmux session simple
# 	echo
# 	tmux new-session -t simple -d

	echo Creating tmux session ssh
	echo
	tmux new-session -t ssh -d
}

# neovim server {{{1

echo Launching neovim server
echo
run-neovim-server.sh &
#sleep 1

# workspace term {{{1

echo Going to first workspace
echo
um workspace-switch term
sleep 1

echo Launching tuios
echo
kitty --single-instance tuios &
sleep 1

echo Launching tmux
echo
kitty --single-instance tmux attach-session -t principal &
sleep 1

um window-focus-up

# workspace edit {{{1

echo Going to third workspace
echo
um workspace-switch edit
um column-set-display tabbed
sleep 1

echo Launching neovim client
echo
run-neovim-qt-client.sh &
sleep 3

echo Launching zellij
echo
kitty --single-instance zellij attach principal &
sleep 1

echo Launching herdr
echo
kitty --single-instance herdr &
sleep 1

um window-consume-from-left
um column-move-tab-next
um column-move-tab-next
um column-focus-tab-previous
um column-focus-tab-previous
