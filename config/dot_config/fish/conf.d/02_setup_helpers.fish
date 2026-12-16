status is-interactive; or return

if type -q direnv
    direnv hook fish | source
end

if type -q fzf
    set -gx FZF_DEFAULT_OPTS '--layout=reverse --cycle --ansi --height=100%'
    set -e FZF_TMUX
end

if type -q zoxide
    zoxide init fish | source
end

if type -q fnm
    set -gx PATH (string match -v '*/fnm_multishells/*' -- $PATH)
    fnm env --use-on-cd --corepack-enabled --log-level quiet --shell fish | source
end
