case ":$PATH:" in
*":${XDG_DATA_HOME:-$HOME/.local}/bin:"*) ;;
*) PATH="${XDG_DATA_HOME:-$HOME/.local}/bin${PATH:+:$PATH}" ;;
esac
export PATH

export MANPAGER="nvim +Man!"
