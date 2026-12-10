set out $(echo "screenshot
screenshot part
screenrec
screenrec part" | tofi --prompt-text "mode:")
switch $out
case "screenshot"
    sleep 0.3
    grim - | swappy -f - -o - | wl-copy
case "screenrec"
    
case "screenshot part"
    sleep 0.3
    slurp | grim -g - - | swappy -f - -o - | wl-copy
case "screenrec part"
    
end