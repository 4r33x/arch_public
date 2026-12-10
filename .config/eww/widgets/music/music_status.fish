set NAME $(dbus-send --session --dest=org.freedesktop.DBus --type=method_call --print-reply /org/freedesktop/DBus org.freedesktop.DBus.ListNames | grep org.mpris.MediaPlayer2. |  awk '{print $2}' | tr --delete \")


dbus-send --print-reply --dest={$NAME} \
                 /org/mpris/MediaPlayer2 org.freedesktop.DBus.Properties.Get \
                 string:'org.mpris.MediaPlayer2.Player' \
                 string:'PlaybackStatus' | grep -o Playing | tr --delete \"





