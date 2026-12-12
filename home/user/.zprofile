# source default bash profile
source "$HOME/.profile"

# worktrunk shell integration (wt switch changes directory)
command -v wt >/dev/null && eval "$(wt config shell init zsh)"
