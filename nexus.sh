#!/bin/bash

# Couleurs
red='\e[1;31m'
green='\e[1;32m'
yellow='\e[1;33m'
blue='\e[1;34m'
cyan='\e[1;36m'
white='\e[1;37m'

# Bannière NexPhisher Style
banner() {
    clear
    echo -e "${green}  _   _             ${cyan}____  _     _     _               "
    echo -e "${green} | \ | | _____  __ ${cyan}|  _ \| |__ (_)___| |__   ___ _ __ "
    echo -e "${green} |  \| |/ _ \ \/ / ${cyan}| |_) | '_ \| / __| '_ \ / _ \ '__|"
    echo -e "${green} | |\  |  __/>  <  ${cyan}|  __/| | | | \__ \ | | |  __/ |   "
    echo -e "${green} |_| \_|\___/_/\_\ ${cyan}|_|   |_| |_|_|___/_| |_|\___|_|   "
    echo -e " ${red}        [ Advanced Phishing Tool by Quantum Nexus ] ${white}V 1.0"
    echo ""
}

menu() {
    echo -e "${cyan} [::] Select Any Attack for Your Victim [::] ${white}"
    echo ""
    echo -e "${red}[01]${white} Facebook      ${red}[11]${white} Twitch        ${red}[21]${white} Badoo"
    echo -e "${red}[02]${white} Instagram     ${red}[12]${white} Pinterest     ${red}[22]${white} CryptoCoin"
    echo -e "${red}[03]${white} Google        ${red}[13]${white} Snapchat      ${red}[23]${white} Yahoo"
    echo ""
    echo -e "${red}[99]${white} About         ${red}[00]${white} Exit"
    echo ""
    read -p $'\e[1;31m [~] Select an option: \e[0m' option
}

# Logique de sélection
banner
menu

case $option in
    1|01)
        echo -e "\n${yellow}[01] Traditional Login Page"
        echo -e "${yellow}[02] Auto Followers Page"
        read -p $'\e[1;31m [~] Select an option: \e[0m' sub_opt
        # Ici tu lances le serveur PHP
        ;;
    00|0)
        exit 1
        ;;
    *)
        echo -e "${red}Invalid Option!${white}"
        sleep 2
        ./nexus.sh
        ;;
esac

