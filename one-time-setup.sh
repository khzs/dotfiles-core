#
echo "entering ${BASH_SOURCE[0]:-${(%):-%N}}"

#
git config --global core.editor "micro"
git config --global pull.rebase true
git config --global push.autoSetupRemote true
git config --global core.excludesFile ~/.gitignore_global

if [ -z "$(git config --global user.name)" ]; then
  printf 'git - full name: '; IFS= read -r name; git config --global user.name "$name"
fi

# symlink
lndir ~/.config/dotfiles-core/config-overlay ~/.config
[ ! -f ~/.gitignore_global ] && cp ~/.config/dotfiles-core/copy/.gitignore_global.base ~/.gitignore_global
[ ! -f ~/.config/fresh/config.json ] && mkdir -p ~/.config/fresh && cp ~/.config/dotfiles-core/copy/fresh.base ~/.config/fresh/config.json
[ ! -f ~/.config/ghostty/config.ghostty ] && mkdir -p ~/.config/ghostty && cp ~/.config/dotfiles-core/copy/ghostty.base ~/.config/ghostty/config.ghostty
[ ! -f ~/.config/zed/settings.json ] && mkdir -p ~/.config/zed && cp ~/.config/dotfiles-core/copy/zed.base ~/.config/zed/settings.json

#
brew install --cask font-adwaita-mono-nerd-font      # Mono = basic; Mono ... Mono = smaller icons in yazi
brew install bat micro yazi starship midnight-commander lazygit fresh-editor pi-coding-agent -y
pi install npm:pi-web-access
mkdir ~/.pi/agent/extensions/
cp ~/.config/dotfiles-core/copy/exit-alias.ts ~/.pi/agent/extensions/
cp ~/.config/dotfiles-core/copy/auth-with-sudo.ts ~/.pi/agent/extensions/
