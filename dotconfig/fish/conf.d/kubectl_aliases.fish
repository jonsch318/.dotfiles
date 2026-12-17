status is-interactive; or return

function __kubectl_aliases_expand
    abbr --erase __kubectl_aliases_loader
    functions -e __kubectl_aliases_expand
    __kubectl_aliases_load
    functions -e __kubectl_aliases_load

    set -l escaped (string escape --style=regex -- $argv[1])
    set -l match (abbr --show | string match -r "^abbr -a -- $escaped (.*)\$")
    if set -q match[2]
        string unescape -- $match[2]
        return 0
    end
    return 1
end

abbr -a --regex '^k($|(sys|a|d|ex|g|k|lo|p|rm|run)[a-zA-Z0-9_-]*)$' --function __kubectl_aliases_expand -- __kubectl_aliases_loader
