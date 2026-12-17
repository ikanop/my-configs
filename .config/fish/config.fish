if status is-interactive
    # Commands to run in interactive sessions can go here
    starship init fish | source

    alias ls='eza --group-directories-first --icons=auto --color=auto'
    alias l='eza -blF --git --header --group-directories-first --icons=auto --color=auto'
    alias ll='eza -la --git --header --octal-permissions --group-directories-first --icons=auto --color=auto'
    alias lm='eza -l --git --header --sort=modified --reverse --group-directories-first --icons=auto --color=auto'

    # Compact and specialist views
    alias lt='eza --tree --level=2 --group-directories-first --icons=auto --color=auto'
    alias l.='eza -d .* --group-directories-first --icons=auto --color=auto'

    alias cat="bat"

    abbr -a ... "cd ../.."

    abbr -a gs "git status"
    abbr -a ga 'git add'
    abbr -a gc 'git commit'
    abbr -a gp 'git push'
    abbr -a gl 'git log --oneline'
    abbr -a gpm 'git push -u origin main'

    abbr -a update 'sudo pacman -Syu'
    abbr -a reload 'source ~/.config/fish/config.fish'
    test -f ~/.config/fish/secrets.fish; and source ~/.config/fish/secrets.fish
end

function pingme
    curl -d "$argv" ntfy.sh/$NTFY_TOPIC
end
funcsave pingme
