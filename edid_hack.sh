sudo find /sys/devices/pci*/*/*/*/*/*HDMI* -name "*edid*"
find /sys/devices/pci*/ -name edid
cp "${EDID_PATH:?Set EDID_PATH to the connected display edid file}" edid.bin || exit 1
paru -S wxedid
wxedid



# Open the edid file with wxEDID.

# (1) Find SPF: Supported features -> vsig_format -> replace 0b01 wih 0b00

# (2) Find CHD: CEA-861 header -> change the value of YCbCr420 and YCbCr444 to 0

# (3) Find VSD: Vendor Specific Data Block -> Change the value of DC_Y444 to 0

# (4) Click "Option" on the panel-> Recalc Checksum

# (5) Save it and exit. 

sudo mkdir /lib/firmware/edid/
#sudo cp edid.bin /lib/firmware/edid/modified_edid.bin

sudo nano /etc/default/grub
sudo nano /etc/mkinitcpio.conf
#FILES=(/lib/firmware/edid/edid.bin)
# GRUB_CMDLINE_LINUX_DEFAULT="quiet amdgpu.dc=1 drm.edid_firmware=HDMI-A-1:edid/modified_edid.bin"
sudo mkinitcpio -P
sudo grub-mkconfig -o /boot/grub/grub.cfg
