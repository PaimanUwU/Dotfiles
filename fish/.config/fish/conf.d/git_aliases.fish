if status is-interactive
    abbr -a gs 'git status'
    abbr -a ga 'git add'
    abbr -a gp 'git push -u'
    abbr -a gl "git log --graph --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all"

    function gc --description 'Interactive git commit with conventional commits style'
        set -l types feat fix chore docs style refactor test
        set -l type (string join \n $types | fzf --height 15 --layout=reverse --preview-window=hidden --prompt="Select commit type: ")

        if test -z "$type"
            echo (set_color red)"Aborted: No type selected."(set_color normal)
            return 1
        end

        echo (set_color magenta)"Enter scope (optional, press Enter to skip):"(set_color normal)
        read -l scope

        echo (set_color green)"Enter commit message:"(set_color normal)
        read -l message
        if test -z "$message"
            echo (set_color red)"Aborted: Message is required."(set_color normal)
            return 1
        end

        if test -n "$scope"
            set commit_msg "$type($scope): $message"
        else
            set commit_msg "$type: $message"
        end

        commandline -r "git commit -m \"$commit_msg\""
        commandline -f repaint
    end

    function gsb --description 'Sync main, recreate branch, and push safely'
        set -l branch_name devs
        if test (count $argv) -gt 0
            set branch_name $argv[1]
        end

        echo (set_color cyan)"==> Switching to main and pulling latest..."(set_color normal)
        git checkout main; or return 1
        git pull; or return 1

        echo (set_color cyan)"==> Recreating branch '$branch_name'..."(set_color normal)
        git branch -D $branch_name 2>/dev/null
        git checkout -b $branch_name; or return 1

        echo (set_color cyan)"==> Checking remote origin..."(set_color normal)
        if git ls-remote --exit-code --heads origin $branch_name >/dev/null 2>&1
            echo (set_color yellow)"==> Remote branch exists. Force pushing with lease..."(set_color normal)
            git push origin $branch_name --force-with-lease
        else
            echo (set_color green)"==> Remote branch does not exist. Setting upstream and pushing..."(set_color normal)
            git push -u origin $branch_name
        end
    end
end
