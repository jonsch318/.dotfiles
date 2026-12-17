# Check if VIRTME_ROOT environment variable is set
if set -q virtme_hostname
    echo "virtme-ng environment detected. Switching to bash..."
    exec bash
end

set -gx SHELL /usr/bin/fish
set -gx VISUAL /usr/bin/nvim
set -gx EDITOR $VISUAL

# Use systemd socket-activated gpg-agent SSH socket without forking gpgconf
if set -q XDG_RUNTIME_DIR
    set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/gnupg/S.gpg-agent.ssh"
end

# Expose default fnm Node binaries statically without spawning fnm on startup
set -l _fnm_default_bin "$HOME/.local/share/fnm/aliases/default/bin"
if test -d "$_fnm_default_bin"; and not contains -- "$_fnm_default_bin" $PATH
    set -gx PATH "$_fnm_default_bin" $PATH
end

status is-interactive; or return

# Disable slow greeting (pfetch)
set -g fish_greeting

# Cached starship init (regenerates automatically when starship binary updates)
set -l _starship_cache "$HOME/.cache/fish/starship_init.fish"
if not test -f "$_starship_cache"; or test /usr/bin/starship -nt "$_starship_cache"
    mkdir -p "$HOME/.cache/fish"
    starship init fish --print-full-init >"$_starship_cache"
end
source "$_starship_cache"

# Defer GPG_TTY lookup until first command execution (0ms startup cost)
function __init_gpg_tty --on-event fish_preexec
    functions -e __init_gpg_tty
    set -gx GPG_TTY (tty)
end

# Vi key bindings (fish runs $fish_key_bindings once, then fish_user_key_bindings)
set -g fish_key_bindings fish_vi_key_bindings
function fish_user_key_bindings
    bind -M insert ctrl-e accept-autosuggestion
    if set -q sudope_sequence
        bind -M insert $sudope_sequence sudope
    end
end

# Lazy-load fnm multishell & --use-on-cd hook only when needed
function _fnm_lazy_init
    functions -e _fnm_lazy_init _fnm_autoload_hook fnm
    command fnm env --use-on-cd --shell fish | source
end

function _fnm_autoload_hook --on-variable PWD --description 'Lazy-load fnm on Node project directories'
    status --is-command-substitution; and return
    if test -f .node-version -o -f .nvmrc -o -f package.json
        _fnm_lazy_init
        fnm use --silent-if-unchanged
    end
end

function fnm --wraps=fnm
    _fnm_lazy_init
    command fnm $argv
end
