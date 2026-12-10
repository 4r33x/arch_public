set change $(eww get $argv)
if test $change = "false"
    set change "true"
else
    set change "false"
end
eww update $argv=$change 