# Commands to run in interactive sessions can go here
if status is-interactive
    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end

    # Colors
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # Aliases
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman
    alias q 'qs -c ii'
    if test "$TERM" != "linux"
        alias ls 'eza --icons=auto'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end

    # Anastasya Fastfetch (auto-pick working image protocol per terminal)
    function fastfetch --wraps fastfetch
        if test "$TERM" = "xterm-kitty"
            command fastfetch --logo-type kitty-direct $argv
        else if set -q KONSOLE_VERSION
            command fastfetch --logo-type kitty $argv
        else
            command fastfetch --logo-type sixel $argv
        end
    end
    alias fetch fastfetch

    # Run once after TTY init (prevents Hyprland/Kitty startup race)
    function fish_greeting
        if command -q fastfetch; and test "$TERM" != "linux"
            fastfetch
        end
    end
end
