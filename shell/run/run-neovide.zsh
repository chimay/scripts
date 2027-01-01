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
	socket=$(print -l $=candidates | rofi -dmenu -i -p 'neovim socket : ')
	#exec neovide -- --server $socket --remote-ui "$@"
	#exec neovide --server $socket -- --remote-ui "$@"
	echo "neovide --server $socket $@"
	echo
	exec neovide --server $socket "$@"
else
	echo "neovide -- $@"
	echo
	exec neovide -- "$@"
fi
