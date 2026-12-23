# .files

Config files for various programs.

Mostly for `$HOME`

## Fonts

- Source Code Pro
- Nerd Fonts patched fonts

## Package Requirements

### All distros

- alacritty
- ghostty (alternative terminal)
- asdf-vm
- autojump
- awk
- bat
- fzf
- git
- neovim
- ripgrep
- rsync
- tinty (tinted-theme cli)
- tmux
- worktrunk (git worktree manager)
- zsh

#### WM, UI tools, and launcher

- niri (check [docs/NIRI.md](docs/NIRI.md))
- sway (alternative WM, check [docs/SWAYWM.md](docs/SWAYWM.md))

#### Password Manager

- browserpass
- pass (https://www.passwordstore.org/)
- pinentry-gnome

#### Extra settings

```bash
# configure git
<<EOF > "$HOME/.config/gitconfig.d/index"
[include]
  path = ./user
EOF

git config set --file="$HOME/.config/gitconfig.d/user" user.name "YOUR NAME"
git config set --file="$HOME/.config/gitconfig.d/user" user.email "YOUR EMAIL ADDRESS"

# add more includes to $HOME/.config/gitconfig.d/index if you need
# use [includeIf "gitdir:~/path/to/dir]" for conditional include
#   source: https://git-scm.com/docs/git-config#_includes

# configure tinted-theme
tinty sync
```

### Arch Linux

- base-devel

### macOS

- homebrew (install first)
- pinentry-mac

#### WM, UI tools, and launcher

- omniwm (WM)
- aerospace (alternative WM, keep only one)
- karabiner-elements
- raycast
- scroll-reverser

#### Extra settings

```bash
# alacritty: the homebrew cask is disabled (fails Gatekeeper), install the .dmg from
# https://github.com/alacritty/alacritty/releases
# then remove the quarantine from the unsigned app
xattr -d com.apple.quarantine /Applications/Alacritty.app

# fix font blur in Alacritty
defaults -currentHost write -g AppleFontSmoothing -int 0

# move floating windows with Ctrl+Cmd+click and drag anywhere in the window
defaults write -g NSWindowShouldDragOnGesture -bool true

# fix browserpass use homebrew-installed gpg
# source: https://github.com/browserpass/browserpass-legacy?tab=readme-ov-file#faq-1
sudo ln -s /opt/homebrew/bin/gpg /usr/local/bin/gpg
```

## Usage

```bash
git clone --depth 1 https://github.com/paulodiovani/dotfiles.git
cd dotfiles
make all
```

Run `make help` or read the `Makefile` for more details.

## Supported OS and distros

- Arch Linux
- macOS

May or may not work with other Linux distros.
