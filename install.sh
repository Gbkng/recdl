#!/usr/bin/sh

[ -d "$HOME/.local/bin" ] || { 
  echo "Error: $HOME/.local/bin directory is missing. Cannot create 'recdl' symlink in this directory. Abort." >&2
  exit 1
}

[ -e "$HOME/.local/bin/recdl.sh" ] && { 
  echo "Error: a file named $HOME/.local/bin/recdl.sh already exist. Cannot create symlink at this path. Abort." >&2
  exit 1
}

here="$(dirname "$(readlink -f "$0")")"
ln -s "$(realpath $here/recdl.sh)" "$HOME/.local/bin/recdl.sh"
