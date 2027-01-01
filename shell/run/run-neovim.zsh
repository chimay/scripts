#! /usr/bin/env zsh

export PATH=~/.local/share/mise/installs/neovim/nightly/bin:$PATH

rundir=$XDG_RUNTIME_DIR

if [ -d $rundir ]
then
	socketdir=$rundir
else
	socketdir=~/run/socket
fi

candidates=($(print -l $socketdir/nvim*(=) $socketdir/neovim*(=)))

if (( $#candidates > 0 ))
then
	socket=$(print -l $=candidates | fzf --prompt='neovim socket : ')
	echo "nvim --server $socket --remote-ui $@"
	echo
	exec nvim --server $socket --remote-ui "$@"
else
	echo "nvim $@"
	echo
	exec nvim "$@"
fi
