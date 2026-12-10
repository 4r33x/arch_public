set change $(eww state | grep bt_status | awk '{print $1}' | sed 's/.$//')
echo $change
if test $change = "bt_status"
    sleep 0.1
    eww close btwindow
else
    sleep 0.1
    eww open btwindow
end
