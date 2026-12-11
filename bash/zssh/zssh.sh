#!/bin/bash
orange=$'\e[38;5;208m'
echo "$orange"
echo "deleting trash or ~/.var"
read -r cache
case $cache in
    Var)
        rm -rf ~/.var/*
        ;;
    Trash)
        rm -rf ~/.local/share/Trash/*
        ;;
esac
history -c
sudo rm -rf /var/cache/pacman/pkg/*
sudo pacman -Scc
clear
trash-empty
sudo journalctl --vacuum-time=10d
sudo journalctl --vacuum-size=500M
sudo journalctl --rotate && sudo journalctl --vacuum-time=1s
trash-empty
rm -rf ~/.local/share/Trash/*
rm -rf ~/.var/*
rm -rf ~/.cache/*
history -c
rm -rf ~/.cache/*
sudo journalctl --vacuum-time=1d
sudo journalctl --vacuum-size=100K
sudo rm -rf /var/log/*
rm -rf /.cache
history -c
chmod +x actions.sh
./actions.sh
chmod +x usr.sh
./usr.sh
exit