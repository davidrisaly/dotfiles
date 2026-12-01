export PATH="$HOME/.cargo/bin:$PATH"

autoload -Uz add-zsh-hook vcs_info

setopt prompt_subst
add-zsh-hook precmd vcs_info

zstyle ':completion:*' menu select
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git*' formats '󰘬 %b '
zstyle ':vcs_info:git*' actionformats '󰘬 %b|%a '
zstyle ':vcs_info:git*' unstagedstr '*'
zstyle ':vcs_info:git*' stagedstr '+'

PROMPT='%B%F{blue}%2~%f%b %F{yellow}$vcs_info_msg_0_%f%(?.%F{white}.%F{red})%#%f '

alias ls="eza"
alias grep="grep --color=auto"
alias clr="clear"
alias v="nvim"

bindkey "^[[1;5C" forward-word # Ctrl+Right
bindkey "^[[1;5D" backward-word # Ctrl+Left
bindkey "^[[H" beginning-of-line # Home
bindkey "^[[F" end-of-line # End
