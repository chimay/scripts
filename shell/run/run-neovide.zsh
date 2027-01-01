#! /usr/bin/env zsh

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
	socket=$(print -l $=candidates | rofi -dmenu -i -p 'neovim socket : ')
	echo socket : $socket
	echo
	exec neovide -- --server $socket --remote-ui "$@"
else
	exec neovide -- "$@"
fi
