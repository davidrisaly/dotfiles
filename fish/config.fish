function fish_greeting
end
function fish_prompt
    printf "%s%s%s %% " (set_color cyan) (prompt_pwd) (set_color normal)
end

alias hx="helix"
alias v="nvim"
alias clr="clear"
alias ls="eza"

if status is-interactive
end
