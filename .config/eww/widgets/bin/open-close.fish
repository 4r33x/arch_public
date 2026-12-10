set change $(eww active-windows | grep $argv | awk '{print $2}') # | sed 's/.$//')
echo $change
if test $change = "$argv"
    sleep 0.1
    eww close $argv
else
    sleep 0.1
    eww open $argv
end
