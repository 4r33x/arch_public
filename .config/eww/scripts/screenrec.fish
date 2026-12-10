set out $(echo "screenrec
screenrec part" | tofi --prompt-text "mode:")
switch $out
case "screenrec"
    #alacritty -e paru -Syu
case "screenrec part"
    #shutdown now 
end