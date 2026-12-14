#!/bin/bash

if [[ $# < 1 ]]; then
    echo "You need to specify one of these args: [nvim, zsh, tmux, wezterm]"
    exit 0
fi

target=$1
local_config_path=./home/.config
local_home_path=./home

if [[ $target == "nvim" ]]; then
    echo "Removing nvim folder..."
    rm -rf $local_config_path/nvim

    echo "Updating nvim..."
    cp -rf $HOME/.config/nvim $local_config_path

    echo "Done!"
    exit 1
fi

if [[ $target == "zsh" ]]; then
    echo "Removing zsh folder..."
    rm $local_config_path/.zshrc

    echo "Updating zsh..."
    cp $HOME/.zshrc $local_home_path

    echo "Done!"
    exit 1
fi

if [[ $target == "tmux" ]]; then
    echo "Removing tmux folder..."
    rm $local_config_path/.tmux.conf

    echo "Updating tmux..."
    cp $HOME/.tmux.conf $local_config_path

    echo "Done!"
    exit 1
fi

if [[ $target == "wezterm" ]]; then
    echo "Removing wezterm config..."
    rm home/.wezterm.lua

    echo "Updating wezterm..."
    cp $HOME/.wezterm.lua home/

    echo "Done!"
    exit 1
fi
