#!/bin/bash

unameOut="$(uname -s)"
dotfiles_dir=$(pwd)
echo "detected system : $unameOut"
echo ""

if [[ "$unameOut" == "Darwin" ]]; then 

  echo "you are on a mac, running installation for mac ... "
  . ./utilites/mac-installation.sh

  stow aliases git nvim tmux vim zsh

elif [[ "$unameOut" == "Linux" ]]; then 

  echo "you are on linux!"
  echo ""
  . ./utilities/linux-installation.sh

  echo "creating symlinks now"
  stow -v aliases git nvim tmux vim zsh \
    cava hyprland mpd waybar \
    kitty ghostty \
    rofi wofi\
    fd ripgrep \
    scripts quickshell gtk newsboat

  # newsboat's config includes this file, so make sure it exists
  newsboat_dir="$HOME/.config/newsboat"
  if [[ ! -f "$newsboat_dir/tmp/current-theme.conf" ]]; then
    mkdir -p "$newsboat_dir/tmp"
    cp "$newsboat_dir/themes/embark.conf" "$newsboat_dir/tmp/current-theme.conf"
  fi

fi
