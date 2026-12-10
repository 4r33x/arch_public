function fish_greeting
    set -g fish_color_user magenta
    set colors $(set_color -c)
    set fort $(fortune)
    echo (set_color $(random choice $colors))$fort | cowsay -f $(ls /usr/share/cowsay/cows/ | shuf -n 1)
    # set url $(curl -X GET \
    #              'https://api.waifu.im/search?included_tags=maid&height=>=2000' \
    #              -H 'Content-Type: application/json' | jq -r .images.[0].url)

    # curl --silent $url | magick convert - -resize 20% png:- | wezterm imgcat
end
