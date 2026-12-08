# ~/.config/fish/functions/autoclick_start.fish
function autoclick_start --description "Spam left click + D key (usage: autoclick_start [delay_ms] [start_countdown_s])"
    set -l delay 50
    set -l countdown 3
    test (count $argv) -ge 1; and set delay $argv[1]
    test (count $argv) -ge 2; and set countdown $argv[2]

    if test -f /tmp/autoclick.pid; and kill -0 (cat /tmp/autoclick.pid) 2>/dev/null
        echo "Already running. Use autoclick_stop first."
        return 1
    end

    echo "Starting in $countdown s, switch to Roblox and hover over the click target..."

    fish -c "
        sleep $countdown
        while true
            cliclick c:. w:$delay t:d w:$delay
        end
    " &

    echo $last_pid >/tmp/autoclick.pid
    disown
end
