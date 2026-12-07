# à la RC(1)
set -a	# autoexport
set +o vi

# Look on my works, ye Mighty, and despair!
OS=`uname -s | tr '[:upper:]' '[:lower:]'`
ARCH=`uname -m | sed 's/x86_64/amd64/'`
PATH=/usr/local/bin:/usr/local/sbin:/bin:/sbin:/usr/bin:/usr/sbin:/usr/X11R7/bin
BIN=$HOME/bin:$HOME/bin/$OS:$HOME/bin/$OS/$ARCH

# Unix 20xx
XDG_CACHE_HOME="$HOME/.cache"
XDG_CONFIG_HOME="$HOME/.config"
XDG_DATA_HOME="$HOME/.local/share"

append=/usr/pkg/bin:/usr/pkg/sbin:/usr/games
prepend=$BIN:$HOME/.local/bin:$HOME/go/bin
PATH=$prepend:$PATH:$append:.

GIT_AUTHOR_NAME="demian garcia"

LESS=FRXi

CVS_RSH=/usr/bin/ssh

# When I was a child, I used to speak like a child, think like a child,
# reason like a child; when I became a man, I did away with childish
# things.
#
# -rob
NO_COLOR=1

TF2="$HOME/.local/share/Steam/steamapps/common/Team Fortress 2/tf/custom"

# Unix means english and 24h clock. but do use UTF-8! and sort like a machine.
LANG=en_US.UTF-8
LC_CTYPE=$LANG
LC_COLLATE=C
LC_TIME=C

# git-worktree(1)
DONOTREADTHIS=$HOME/.config/dotfiles

DO_NOT_TRACK=true
GOTELEMETRY=off
GOTOOLCHAIN=local
PACMAN_AUTH=run0
SHELL_SESSIONS_DISABLE=1
SYSTEMD_RUN_SHELL_PROMPT_PREFIX=": "

# 福山
LESSHISTFILE=/dev/null

# Prompt
H=`uname -n`
sys=$H
H=${H%%.*}
H=${H%%-*}
PS1=$H'=; '

# Equivalent variables for rc.
home=$HOME
prompt="$H=; 	"
user=$LOGNAME

CDPATH=.

case "$OS" in
darwin)
	# /usr/libexec/path_helper is supposed to help but whatever
	MANPATH=/opt/pkg/share/man:$MANPATH
	# pkgin(1)
	PATH=$PATH:/opt/pkg/bin:/opt/pkg/sbin
	;;
linux)
	NPROC=`nproc`
	;;
esac

if [ "$OS" != "linux" ]; then
	NPROC=`sysctl -n hw.ncpu`
	stty status '^T'
fi

MAKEFLAGS=-j$NPROC
SAMUFLAGS=-j$NPROC

ulimit -c 0

[ -e ~/.profile.local ] && . ~/.profile.local || :

ENV="$HOME/.kshrc"
