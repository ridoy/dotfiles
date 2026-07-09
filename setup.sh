#!/bin/bash

# overwrite vimrc whatever
echo -n "copying vimrc to ~/.vimrc... "
cp .vimrc ~/.vimrc
echo "done"

CONFIG_DIR="$HOME/.config"
NVIM_DIR="$HOME/.config/nvim"
if [ ! -d "$NVIM_DIR" ]; then
  if [ ! -d "$CONFIG_DIR" ]; then
    echo "making $CONFIG_DIR dir"
    mkdir $CONFIG_DIR 
  fi
  echo "making $NVIM_DIR dir"
  mkdir $NVIM_DIR 
fi

echo -n "copying nvimrc to ~/.config/nvim... "
cp .vimrc ~/.config/nvim/init.vim
echo "done"

# run the mac setting defaults
echo -n "setting useful mac defaults... "
./set-defaults.sh
echo "done"

# append stuff to zshrc
echo -n "adding settings to ~/.zshrc... "
cat .zshrc >> ~/.zshrc
echo "done"

