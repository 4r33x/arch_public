set out $(echo "run
cb
clear-notifications
suspend
update
shutdown
reboot" | tofi --prompt-text "mode:")
switch $out
case run 
    tofi-drun --drun-launch=true
case cb
    cliphist list | tofi | cliphist decode | wl-copy
case clear-notifications
    makoctl dismiss -a
case suspend
    echo "suspending"
    systemctl suspend
case update
    wezterm -e fish ~/.config/hypr/update.fish
case shutdown
    shutdown now 
case reboot
    reboot
end