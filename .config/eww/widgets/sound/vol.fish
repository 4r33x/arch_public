set a $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}')
math "$a * 100"
