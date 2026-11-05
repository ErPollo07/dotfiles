#!/bin/bash
sudo cp ~/dotfiles/lightdm/lightdm.conf /etc/lightdm/lightdm.conf.d/50-mia-distro.conf

# impostazioni dell'utente: senza sudo
xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>Return" -n -t string -s "xfce4-terminal"
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Super>f" -n -t string -s "fullscreen_key"
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Super>x" -n -t string -s "close_window_key"
xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>c" -n -t string -s "center-window"
xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>v" -n -t string -s "xfce4-popup-clipman"
