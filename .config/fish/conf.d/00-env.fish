# Default editor
set -gx VISUAL fresh
set -gx EDITOR $VISUAL

# XDG
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share

# PATH helper
function __add_to_path --argument dir
	if not contains $dir $PATH
		set -gx PATH $dir $PATH
	end
end

__add_to_path $HOME/.local/bin

