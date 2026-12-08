if status is-interactive

    function fish_greeting
        # echo "~ Hi Pia ~"
        # echo
        if command -v lune > /dev/null
            lune
        end
    end

    # ---------------------------------------------------
    # PATH STUFF
    # ---------------------------------------------------

    fish_add_path $HOME/bin
    # Rust apps installed with cargo
    fish_add_path $HOME/.cargo/bin
    # Go apps installed with go (having a GOPATH is not mandatory anymore)
    fish_add_path $HOME/go/bin
    # Used for Ghidra
    fish_add_path $HOME/jdk-21.0.5+11
    # Used for Unity (might delete at some point)
    fish_add_path /usr/local/share/dotnet
    # uv
    fish_add_path "/home/elco/.local/bin"
    # haskell
    fish_add_path -g $HOME/.cabal/bin $HOME/.ghcup/bin

    fish_add_path $HOME/Dev/dotfiles/scripts

    # No idea what it does (prob. doing a setup with fish compatibility)
    zoxide init fish | source

    if not set -q BOBAPATH
        set -gx BOBAPATH $HOME/Dev/boba
    end

    set -gx EDITOR helix
    set -gx EDITOR hx

    # set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin /home/elco/.ghcup/bin $PATH # ghcup-env

    # ---------------------------------------------------
    # ALIAS STUFF
    # ---------------------------------------------------

    abbr j "just"
    abbr ll "eza -la"
    abbr lg "lazygit"

    abbr br "git switch (branch)"
    abbr drop "dropdb -h localhost -U odoo (dbs)"
    abbr ff "fg %(jobs | fgf)"
    abbr opendiff "hx (git diff --name-only HEAD~)"
    # X^!  = le commit seul X~1..X
    # @{u} = upstream de la branche
    abbr cooldiff "git range-diff HEAD^! @{u}^!"

    # used to sudo last command
    abbr !! --position anywhere --function last_history_item
    abbr --add --position anywhere -- !! 'history --max 1 | string match -r " (.*)" | string trim --left'

    # clipboard stuff
    abbr claptrap "pwd | xclip -selection clipboard"
    abbr --add clap "xclip -selection clipboard"

    alias creepy "xclip -selection clipboard"
    alias pasta "xclip -o -selection clipboard"

    alias zellij-new='zellij attach -c "$(~/.config/zellij/session-name)"'

    alias deathnote "ps -ef | fzf -m | awk '{print \$2}' | creepy"
    alias instakill "pasta | xargs -p kill -9; xclip -selection clipboard /dev/null"

    # Politly execute the last command as root (press space to see what will be executed)
    function _sudo_last
        set last_command (history -n 1)
        echo sudo $last_command
    end
    abbr -a please --position command --function _sudo_last

    # cool stuff
    function mkcd
        set arg $argv[1]
        mkdir $arg
        cd $arg
    end

    # Not sure wtf happens inside the 'if' but it works
    function boba
        argparse l/last -- $argv
        or return
        if set -q _flag_last
            $EDITOR (ls -Art -d -1 "$BOBAPATH"/{*,.*} | tail -n 1)
        else
            set dt (date '+%Y%m%d_%H%M%S.md')
            $EDITOR $BOBAPATH/$dt
        end
    end

    function when
        date '+%Y-%m-%d %H:%M:%S'
        printf '\n'
        cal
    end

    function rfc
        set arg $argv[1]
        set url "https://www.rfc-editor.org/rfc/rfc"
        set ext ".txt"
        curl (string join '' $url $arg $ext) | less
    end


    # ---------------------------------------------------
    # SSH Agent (start once per session)
    # ---------------------------------------------------

    set -l agent_env_file ~/.ssh/agent_env_fish

    if test -f $agent_env_file
        source $agent_env_file 2>/dev/null
    end

    if not set -q SSH_AGENT_PID; or not kill -0 $SSH_AGENT_PID 2>/dev/null; or not test -S "$SSH_AUTH_SOCK"
        echo "Starting new ssh-agent..."
        # ssh-agent -c | tee $agent_env_file | source
        # silence the 'Agent PID blablabla'
        ssh-agent -c | sed 's/^echo/#echo/' | tee $agent_env_file | source
    end

    if status is-interactive
        ssh-add -l >/dev/null 2>&1
        or begin
            echo "Adding SSH key..."
            ssh-add ~/.ssh/id_ed25519
        end
    end
end


# # bun
# set --export BUN_INSTALL "$HOME/.bun"
# set --export PATH $BUN_INSTALL/bin $PATH
