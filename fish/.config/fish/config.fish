if status is-interactive
    # Commands to run in interactive sessions can go here
    # set fish_greeting "好久不见，想我了吗～"
    set fish_greeting "May all the beauty be blessed"
    starship init fish | source

    alias cl="clear"
    alias ls="ls --color"
    alias suspend="systemctl suspend"
    alias hibernate="systemctl hibernate"
end

