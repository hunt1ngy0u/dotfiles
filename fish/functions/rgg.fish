function rgg
    set -l rg_cmd 'rg --column --line-number --no-heading --color=always --smart-case --hidden -g "!.git/**" -g "!node_modules/**" -g "!.venv/**" -g "!dist/**" -g "!build/**"'

    fzf \
        --ansi \
        --disabled \
        --delimiter=: \
        --prompt='❯ ' \
        --height=70% \
        --preview='bat --color=always --style=numbers --highlight-line {2} -- {1}' \
        --preview-window='right:60%:wrap:+{2}/2' \
        --bind "start:reload:$rg_cmd -- '' ." \
        --bind "change:reload:$rg_cmd -- {q} . || true" \
        --bind='ctrl-/:change-preview-window(right:60%:wrap|down:50%:wrap|hidden)' \
        --bind='enter:become(nvim +{2} -- {1})'
end
