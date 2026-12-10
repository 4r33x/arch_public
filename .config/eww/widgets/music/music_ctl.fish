set NAME $(dbus-send --session --dest=org.freedesktop.DBus --type=method_call --print-reply /org/freedesktop/DBus org.freedesktop.DBus.ListNames | grep org.mpris.MediaPlayer2. |  awk '{print $2}' | tr --delete \")

switch $argv
case PlayPause 
    set CMD PlayPause
case Next
    set CMD Next
case Previous
    set CMD Previous
end
dbus-send --print-reply --dest={$NAME} /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player.{$CMD}