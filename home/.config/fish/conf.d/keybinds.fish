# Ctrl+R to reload the fish configuration
bind \cr 'exec fish'

# Bind Ctrl+P to the fzf_find_file function
if functions -q fzf_find_file
    bind \cp fzf_find_file
end

# Bind Ctrl+O to open the current directory in $EDITOR
bind \co 'eval "$EDITOR ."'

# Enables fish+alacritty ctrl+left/right to jump words
bind \e\[1\;5C forward-word
bind \e\[1\;5D backward-word

# Ctrl+Z no longer suspends the foreground job. This is the tty line discipline,
# not a fish binding, so clear the special char instead. Inherited by children.
status is-interactive; and stty susp undef 2>/dev/null
