#
echo "entering ${BASH_SOURCE[0]:-${(%):-%N}}"

#
git config --global user.email "$(defaults read MobileMeAccounts Accounts | awk -F'"' '/AccountID =/ {print $2; exit}')"

#
if ! command -v brew > /dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
brew install zsh-autosuggestions lndir wget ffmpeg yt-dlp fzf zoxide beyond-compare zed -y
ln -s "/Applications/Beyond Compare.app/Contents/MacOS/bcomp" ~/.local/bin/bcompare
ln -s "/Applications/Zed.app/Contents/MacOS/cli" ~/.local/bin/zed

if ! command -v rex > /dev/null; then
  curl -fL# https://blob.superlogical.com/download/rex-app/preview/latest.dmg -o ~/Downloads/rex.dmg
  open ~/Downloads/rex.dmg
fi

if [ ! -f ~/Library/LaunchAgents/com.user.keyswap.plist ]; then
  curl -fsSL https://raw.githubusercontent.com/khzs/keyboard-everything/main/com.user.keyswap.plist -o ~/Library/LaunchAgents/com.user.keyswap.plist
  launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.user.keyswap.plist && echo "keyswap installed" 
fi

#
# echo "entering ${BASH_SOURCE[0]:-${(%):-%N}}" -> .zshrc eleje
echo "\nsource ~/.config/dotfiles-core/.darwinzshrc" >> ~/.zshrc

#
source ~/.config/dotfiles-core/one-time-setup.sh
