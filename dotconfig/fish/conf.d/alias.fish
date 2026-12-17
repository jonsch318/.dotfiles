status is-interactive; or return

abbr -a mv "mv -iv"
abbr -a rm "rm -v"

if command -sq rsync
    abbr -a cp "rsync -iv"
end

if command -sq yazi
    abbr -a lf "yazi"
end

if command -sq exa
    abbr -a l "exa -lahg --icons --octal-permissions"
    abbr -a ll "exa -lhg --icons --octal-permissions"
end

if command -sq helix
    abbr -a hx helix
end
