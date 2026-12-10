sudo nano /etc/modprobe.d/wifi.conf

# options mt7925e disable_aspm=1
# options mt76 disable_aspm=1

sudo nano /etc/default/grub

# GRUB_CMDLINE_LINUX_DEFAULT="quiet mt7925e.disable_aspm=1"

sudo grub-mkconfig -o /boot/grub/grub.cfg
