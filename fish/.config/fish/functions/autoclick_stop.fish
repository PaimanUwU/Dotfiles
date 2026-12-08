# ~/.config/fish/functions/autoclick_stop.fish
function autoclick_stop --description "Stop the autoclicker"
    if test -f /tmp/autoclick.pid
        set -l pid (cat /tmp/autoclick.pid)
        kill $pid 2>/dev/null
        pkill -f cliclick 2>/dev/null
        rm -f /tmp/autoclick.pid
        echo "Stopped."
    else
        pkill -f cliclick 2>/dev/null
        echo "Nothing was running."
    end
end
