#! /usr/bin/env zsh

xdotool search --class nvim-qt windowactivate && exit 0

export PATH=~/.local/share/mise/installs/neovim/nightly/bin:$PATH

rundir=$XDG_RUNTIME_DIR

# ---- log and err files
logfile=~/log/neovim-qt-client.log
errfile=~/log/neovim-qt-client.err
# ---- save old channels
exec 3>&1
exec 4>&2
# ---- ensure log and err files exist
[ -e $logfile ] || touch $logfile
[ -e $errfile ] || touch $errfile
# ---- redirect to log and err files
exec 1>> $logfile
exec 2>> $errfile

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
	exec nvim-qt -- --server $socket --remote-ui "$@"
else
	exec nvim-qt -- "$@"
fi

# ---- restore old channels
exec 1>&3
exec 2>&4

sleep 1

if [ -S $socket ]
then
	nvim --server $socket --remote-expr 'library#equal_windows()'
else
	nvim --remote-expr 'library#equal_windows()'
fi
