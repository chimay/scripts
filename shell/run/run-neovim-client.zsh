#! /usr/bin/env zsh

rundir=$XDG_RUNTIME_DIR

if [ -d $rundir ]
then
	socketdir=$rundir
else
	socketdir=~/run/socket
fi

socket=$(print -l $socketdir/nvim*(=) $socketdir/neovim*(=) | fzf --prompt='neovim socket : ')

[ -z $socket ] && exit 0

exec nvim --server $socket --remote-ui "$@"
