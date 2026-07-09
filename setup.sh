#!/bin/bash

# overwrite vimrc whatever
cp .vimrc ~/.vimrc

if [ ! -d "~/.nvim" ]; then
  mkdir ~/.nvim
fi

cp .vimrc ~/.config/nvim/init.vim

# run the mac setting defaults
./set-defaults.sh

# append stuff to zshrc
cat .zshrc >> ~/.zshrc

