#!/bin/bash
yn () {
	echo -e "\n\n---------------[ \e[34m$1\e[0m ] ---------------"
	echo -e  "Install \e[33m$1\e[0m?"
	echo -n -e "[\e[32my\e[0m/\e[31mn\e[0m] > "
}

echo "Creating ~/Downloads"
mkdir -p ~/Downloads

echo "Creating ~/Projects"
mkdir -p ~/Projects

#yn "Enable multilib"
#read MULTILIB
#if [ $MULTILIB == "y" ]
#then
#	sudo echo "[multilib]" >> /etc/pacman.conf
#	sudo echo "Include = /etc/pacman.d/mirrorlist" >> /etc/pacman.conf
#fi

yn "general dependencies"
read GENERAL
if [ $GENERAL == "y" ]
then
	sudo pacman -S ntfs-3g ffmpegthumbnailer gst-libav gst-plugins-base gst-plugins-good network-manager-applet dnsutils inetutils nmap pavucontrol core/less arp-scan tumbler ffmpegthumbnailer --noconfirm
fi

yn "replace pulseaudio with pipewire/easyeffects (recommended)?"
read PIPEWIRE
if [ $PIPEWIRE == "y" ]
then
	#sudo pacman -Rdd pulseaudio --noconfirm
	sudo pacman -S pipewire-{jack,alsa,pulse} --noconfirm
	sudo pacman -S easyeffects --noconfirm
	sudo pacman -S pavucontrol --noconfirm
	systemctl --user enable --now pipewire pipewire-pulse wireplumber #pipewire-alsa pipewire-jack
	systemctl --user enable pipewire.socket pipewire-pulse.socket #wireplumber.service
fi

yn "Install Easyeffects?"
read EASYEFFECTS
if [ $EASYEFFECTS == "y" ]
then
	sudo pacman -S easyeffects lsp-plugins --noconfirm
	#yay -S linux-studio-bin --noconfirm
fi


yn "gnome extras"
read GNOMEEXTRAS
if [ $GNOMEEXTRAS == "y" ]
then
	sudo pacman -S gnome-extras --noconfirm
fi


yn "SDDM Login Manager"
read SDDM
if [ $SDDM == "y" ]
then
	sudo pacman -S sddm qt6-declarative qt6-5compat qt6-svg --noconfirm
	sudo pacman -S qt6-multimedia qt6-multimedia-ffmpeg --noconfirm
	sudo pacman -S gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly --noconfirm
	sudo pacman -S sddm --noconfirm
	sudo mkdir -p /usr/share/sddm/themes/
	sudo mkdir -p sudo mkdir /etc/sddm.conf.d/
	sudo tar xvfz resources/sddm/pixel-night-city.tar.gz -C /usr/share/sddm/themes/
	sudo cp resources/sddm/theme.conf /etc/sddm.conf.d/theme.conf
	mkdir -p ~/.local/share/sddm
	ln -s /dev/null /home/matthew/.local/share/sddm/xorg-session.log
	sudo systemctl disable gdm
	sudo systemctl disable lxdm
	sudo systemctl enable sddm
fi


yn "firefox"
read FIREFOX
if [ $FIREFOX == "y" ]
then
	sudo pacman -S firefox --noconfirm
fi

yn "base-devel"
read BASEDEVEL
if [ $BASEDEVEL == "y" ]
then
	sudo pacman -S base-devel go rustup --noconfirm
	rustup default stable
fi

yn "yay"
read YAY
if [ $YAY == "y" ]
then
	cd ~/Downloads
	git clone https://aur.archlinux.org/yay.git
	cd yay
	makepkg -si
fi

yn "media players":
read MEDIAPLAYERS
if [ $MEDIAPLAYERS == "y" ]
then
	sudo pacman -S vlc vlc-plugins-all rhythmbox audacious audacious-plugin --noconfirm
	sudo pacman -S vlc-plugin-ffmpeg vlc-plugin-matroska vlc-plugin-x264 vlc-plugin-x265 vlc-plugin-ass vlc-plugin-dvd vlc-plugin-bluray vlc-plugin-srt libdvdcss libbluray --noconfirm
	sudo pacman -S gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly --noconfirm
	sudo pacman -S ffmpegthumbnailer tumbler --noconfirm
	yay -S tauon-music-box --noconfirm
fi


yn "design tools":
read DESIGNTOOLS
if [ $DESIGNTOOLS == "y" ]
then
	sudo pacman -S gimp blender krita --noconfirm
	yay -S aseprite --noconfirm
fi


yn "keepassxc"
read KEEPASSXC
if [ $KEEPASSXC == "y" ]
then
	sudo pacman -S keepassxc --noconfirm
fi

yn "artcraft suite"
read ARTCRAFT
if [ $ARTCRAFT == "y" ]
then
	yay -S photocraft-bin vectorcraft-bin filmcraft-bin lightcraft-bin pdfcraft-bin effectcraft-bin designcraft-bin wordcraft-bin soundcraft-bin deckcraft-bin cadcraft-bin gridcraft-bin texturecraft-bin anicraft-bin figcraft-bin materialcraft-bin cadcraft-bin stencilcraft-bin gridcraft-bin --noconfirm
fi


#printf "Clone dotfiles [y/n]"
yn "dotfiles"
read DOTFILES
if [ $DOTFILES == y ]
then
	echo "Cloning dotfiles..."
	mkdir ~/Projects/motelnine
	git clone https://github.com/motelnine/dotfiles ~/Projects/motelnine/dotfiles
fi

yn "i3-gaps"
read I3GAPS
if [ $I3GAPS == "y" ]
then
	sudo pacman -S i3 xorg dmenu lxappearance rofi autotiling --noconfirm
	yay -S feh picom i3lock-fancy --noconfirm
	mkdir -p ~/.config/i3
	cp ~/Projects/motelnine/dotfiles/_config/i3/config ~/.config/i3/config
	mkdir -p ~/Pictures
	mkdir -p ~/Pictures/Wallpaper
	cp ~/Projects/motelnine/dotfiles/wallpaper/* ~/Pictures/Wallpaper/
	mkdir -p ~/.config/picom
	cp ~/Projects/motelnine/dotfiles/_config/picom/picom.conf ~/.config/picom/
	mkdir -p ~/.config/rofi
	cp ~/Projects/motelnine/dotfiles/_config/rofi/config.rasi ~/.config/rofi/
fi

yn "sway"
read SWAY
if [ $SWAY == "y" ]
then
	sudo pacman -S sway grim slurp swaylock swaync swaybg swayidle fuzzel nwg-menu nwg-drawer nwg-look nwg-display nwg-look --noconfirm
	yay -S xembedsniproxy swaylock-effects --noconfirm

	mkdir ~/.config/sway
	mkdir ~/.config/waybar
	mkdir ~/.config/fuzzel
	mkdir ~/.config/nwg-drawer
	mkdir ~/.config/nwg-panel

	cp ~/Projects/motelnine/dotfiles/_config/sway/config ~/.config/sway/
	cp ~/Projects/motelnine/dotfiles/_config/waybar/config ~/.config/waybar/
	cp ~/Projects/motelnine/dotfiles/_config/fuzzel/* ~/.config/fuzzel/
	cp ~/Projects/motelnine/dotfiles/_config/nwg-drawer/* ~/.config/nwg-drawer/
	cp ~/Projects/motelnine/dotfiles/_config/nwg-panel/* ~/.config/nwg-panel/

	mkdir -p ~/Pictures
	mkdir -p ~/Pictures/Wallpaper
	cp ~/Projects/motelnine/dotfiles/wallpaper/* ~/Pictures/Wallpaper/
fi


yn "GTK Themes"
read GTKTHEMES
if [ $GTKTHEMES == "y" ]
then
	yay -S arc-gtk-theme material-black-colors-theme graphite-gtk-theme nordic-theme candy-icons yaru-colors-icon-theme yaru-colors-wallpapers yaru-colors-gtk-theme --noconfirm
fi

yn "Stacer"
read STACER
if [ $STACER == "y" ]
then
	yay -S stacer --noconfirm
fi

yn "Virtualbox"
read VIRTUALBOX
if [ $VIRTUALBOX == "y" ]
then
	yay -S virtualbox linux-headers virtualbox-host-modules-arch virtualbox-guest-utils --noconfirm
	sudo pacman -S qemu edk2-ovmf
fi

yn "vim plugins"
read VIM
if [ $VIM == "y" ]
then
	sudo pacman -S wget
	cd ~/Projects/motelnine/dotfiles/vim
	cp vimrc ~/.vimrc
	chmod 755 installplugins.sh
	./installplugins.sh
fi

yn "utilities and fonts"
read UTILS
if [ $UTILS == "y" ]
then
	# 86 cava and agave
	sudo pacman -S htop aspell-en hunspell-en_us fastfetch numlockx nerd-fonts ttf-roboto --noconfirm
	yay -S nerd-fonts-jetbrains-mono ttf-jetbrains-mono-git --noconfirm
	#fastfetch --gen-config
	mkdir -p ~/.config/fastfetch
	cp defaults/config.jsonc ~/.config/fastfetch/config.jsonc
fi	

yn "terminals"
read TERMINALS
if [ $TERMINALS == "y" ]
then
	sudo pacman -S xfce4-terminal --noconfirm
	yay -S kitty --noconfirm
	mkdir -p ~/.config/kitty
	cp ~/Projects/motelnine/dotfiles/kitty/kitty.conf ~/.config/kitty/kitty.conf
fi


yn "xfce4-panel"
read XFCE4PANEL
if [ $XFCE4PANEL == "y" ]
then
	sudo pacman -S xfce4-panel xfce4-goodies xfce4-battery-plugin network-manager-applet --noconfirm
	yay -S network-manager-applet-gtk2 xfce4-i3-workspaces-plugin-git xfce4-pulseaudio-plugin --noconfirm
	sudo cp ~/Projects/motelnine/dotfiles/arch/icons/* /usr/share/pixmaps/
fi

yn "Golang Dev Tools"
read GOLANG
if [ "$GOLANG" == "y" ]
then
	yay -S golangci-lint-bin --noconfirm
fi

yn "Python Dev Tools"
read PYTHON
if [ $PYTHON == "y" ]
then
	sudo pacman -S python --noconfirm
	yay -S python-pylint python-psycopg2 python-pandas python3-numpy --noconfirm
fi

yn "Dbeaver"
read DBEAVER
if [ $DBEAVER == "y" ]
then
	yay -S dbeaver --noconfirm
fi

yn "Javascript Dev Tools"
read "JAVASCRIPT"
if [ "$JAVASCRIPT" == "y" ]
then
	sudo pacman -S nodejs npm npx yarn --noconfirm
	yay -S nodejs-jslinter jslint --noconfirm
fi

yn "Wine"
read "WINE"
if [ "WINE" == "y" ]
then
	sudo pacman -S wine giflib lib32-giflib gnutls lib32-gnutls v4l-utils lib32-v4l-utils libpulse lib32-libpulse alsa-plugins lib32-alsa-plugins alsa-lib lib32-alsa-lib sqlite lib32-sqlite libxcomposite lib32-libxcomposite ocl-icd lib32-ocl-icd libva lib32-libva gtk3 lib32-gtk3 vulkan-icd-loader lib32-vulkan-icd-loader --noconfirm
fi

yn "fish"
read FISH
if [ $FISH == "y" ]
then
	sudo pacman -S fish fisher --noconfirm
	mkdir -p ~/.config/fish
	cp ~/Projects/motelnine/dotfiles/fish/config.fish ~/.config/fish/config.fish
	fisher install edc/bass
fi

yn "lxdm-themes"
read LXDM
if [ $LXDM == "y" ]
then
	yay -S lxdm-themes --noconfirm
fi

yn "xfce4-i3-workspaces-plugin-git"
read SWITCHER
if [ $SWITCHER == "y" ]
then
	yay -S xfce4-i3-workspaces-plugin-git --noconfirm
fi

yn "ckb-next"
read CKBNEXT
if [ $CKBNEXT == "y" ]
then
	yay -S ckb-next --noconfirm
	sudo systemctl enable ckb-next-daemon
	sudo systemctl start ckb-next-daemon
fi

yn "Alfa Network Wifi Driver (yay)"
read ALFAWIFI
if [ $ALFAWIFI == "y" ]
then
	#yay -S rtl8812au-dkms-git --noconfirm
	yay -S rtl8812au-aircrack-dkms --noconfirm
fi


yn "Power Management (tlp)"
read POWMAN
if [ $POWMAN == "y" ]
then
	sudo pacman -S tlp tlp-rdw powertop acpi
	sudo systemctl enable tlp
	sudo systemctl start tlp
fi


yn "Surface addons"
read SURFACE
if [ $SURFACE == "y" ]
then
	sudo pacman -S iw --noconfirm
	sudo pacman -S xf86-input-synaptic --noconfirm
fi

yn "Nvidia"
read NVIDIA 
if [ $NVIDIA == "y" ]
then
	sudo pacman -S nvidia nvidia-utils nvidia-settings lib32-nvidia-utils --noconfirm
fi

yn "Pulse/Alsa 32 Bit"
read PULSE
if [ $PULSE == "y" ]
then
	sudo pacman -S lib32-alsa-plugins lib32-libpulse lib32-openal --noconfirm
fi

yn "Hyprland"
read "HYPR"
if [ $HYPR == "y" ]
then
	sudo pacman -S hyprland hyprlauncher hyprpaper hyprlock hyprshot hyprpicker --noconfirm
	mkdir ~/.config/hypr
	mkdir ~/.config/waybar
	cp ~/Projects/motelnine/dotfiles/hypr/* ~/.config/hypr/
	cp ~/Projects/motelnine/dotfiles/waybar/* ~/.config/waybar/
fi

yn "Sway"
read SWAY
if [ $SWAY == "y" ]
then
	sudo pacman -S sway waybar wofi swaybg
fi

#yn "Browser/Gaming Libraries"
#read LIBVA
#if [ $LIBVA == "y" ]
#then
#	sudo pacman -S libva lib32-libva lib32-gnutls lib32-libldap lib32-libgpg-error lib32-sqlite lib32-libpulse
#fi

yn "NetTools"
read NETTOOLS
if [ $NETTOOLS == "y" ]
then
	sudo pacman -S net-tools whois wireshark-qt inetutils bind-tools --noconfirm
fi

yn "Cherry Tree"
read CHERRYTREE
if [ $CHERRYTREE == "y" ]
then
	sudo pacman -S cherrytree --noconfirm
fi


yn "Desktop Games"
read DGAMES
if [ $DGAMES == "y" ]
then
	sudo pacman -S gnome-mahjongg aisleriot gnome-chess kde-games --noconfirm
	yay -S ltris2 --noconfirm
fi


yn "Remmina"
read REMMINA
if [ $REMMINA == "y" ]
then
	sudo pacman -S remmina parcellite xdotool --noconfirm
fi

#yn "BlackArch"
#read BLACKARCH
#if [ $BLACKARCH == "y" ]
#then
#	curl -O https://blackarch.org/strap.sh
#	chmod 755 strap.sh
#	sudo ./strap.sh
#	rm -i strap.sh
#fi

yn "ASUS Settings"
read ASUS
if [ $ASUS == "y" ]
then
	yay -S asusctl asusctl-gui rog-control-center-x11 --noconfirm
fi

yn "Bluetooth Support"
read BLUETOOTH
if [ $BLUETOOTH == "y" ]
then
	sudo pacman -S bluez bluez-utils blueman --noconfirm
fi

yn "Red Team Tools"
read REDTEAM
if [ $REDTEAM == "y" ]
then
	sudo pacman -S extra/exploitdb npm metasploit nikto extra/exploitdb gnu-netcat hashcat hydra --noconfirm
	yay -S theharvester-git python-playwright burpsuite nessus burpsuite aircrack-ng python-shodan --noconfirm
	# yay -S ghidra-desktop
	echo "\n\nNote: you may need to manually install blackarch/hash-identifier or use blackarch repo\n\n"
	# blackarch/wifiphisher
fi

#yn "LMMS Support"
#read LMMS
#if [ $LMMS == "y" ]
#then
#	sudo pacman -S carla pulseaudio-jack
#fi

yn "Generic Drawing Tablet Support"
read DRAWTAB
if [ $DRAWTAB == "y" ]
then
	yay -S digimend-kernel-drivers-dkms xorg-xinput --noconfirm
	echo "Done.\nSee: util/generic-tablet-setup.sh"
fi


