setup_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
GREETDCMD="\"tuigreet -t -g 'Access is restricted to authorized personnel.                                   LEVEL 5 SECURITY CLEARANCE REQUIRED'\""
sudo pacman -Syu
sudo pacman -S amd-ucode
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo pacman -S rustup noto-fonts-emoji hyprland ufw qt6-wayland qt5-wayland qt5ct qt6ct greetd greetd-tuigreet nano fish starship
sudo pacman -S grim slurp cliphist mesa pipewire pipewire-alsa pipewire-pulse pipewire-jack pavucontrol wireplumber
sudo pacman -S obs-studio libva-mesa-driver vulkan-radeon libva-utils jq qrencode swappy cpio meson cmake glm ninja
sudo pacman -S fortune-mod cowsay networkmanager-openvpn wezterm ttf-jetbrains-mono-nerd
sudo pacman -S zathura zathura-djvu zathura-pdf-mupdf qbittorrent polkit-kde-agent
systemctl --user enable --now pipewire.service pipewire.socket pipewire-pulse.service wireplumber.service
sudo ufw enable
sudo systemctl enable ufw.service
rustup default stable
sudo pacman -S --needed base-devel xdg-desktop-portal-hyprland libusb fuse2 tar bluez bluez-utils nm-connection-editor
sudo systemctl enable bluetooth.service
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
cd ..
sudo rm -r paru
sudo systemctl enable greetd.service
paru -S catppuccin-cursors-macchiato
sudo sed -i "/command =/s/=.*/= $GREETDCMD/" /etc/greetd/config.toml
paru -S visual-studio-code-bin
paru -S eww-git #-no-default-features --features=wayland
paru -S swww mako
paru -S tofi
paru -S vesktop-bin
paru -S vlc
paru -S maplemono-nf
paru -S zed-preview
#paru -S overskride

paru -S hyprland-workspaces

sudo systemctl enable --now NetworkManager.service
paru -S wl-gammarelay-rs
sudo pacman -S firefox

# paru -S wl-screenrec
sudo cp "$setup_dir"/greetd/config.toml /etc/greetd/config.toml
sudo cp "$setup_dir"/blacklist.conf /etc/modprobe.d/blacklist.conf
sudo ufw default deny
cp -r "$setup_dir"/.config ~/
paru -Scc
sh "$setup_dir"/rm_bad_cows.sh
git config --global core.editor "zed --wait"

reboot




# telegram-desktop
# string match -q "$TERM_PROGRAM" "vscode"
# and . (code --locate-shell-integration-path fish)
# rig  aafiremm
# function code
#   set location "$PWD/$argv"
#   open -n -b "com.microsoft.VSCode" --args $location
# end
# the kernel does not support or we lack privileges for network namespace, proceeding without.

# env = WLR_NO_HARDWARE_CURSORS,1


#  'JetBrains Nerd font'
# wl-gammarelay  https://github.com/MaxVerevkin/wl-gammarelay-rs
# https://github.com/waycrate/swhkd


# Completions
# mkdir -p $fish_complete_path[1]
# cp extra/completions/alacritty.fish $fish_complete_path[1]/alacritty.fish

# [battery]
# full_symbol = '🔋 '
# charging_symbol = '⚡️ '
# discharging_symbol = '💀 '
