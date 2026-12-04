# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/kotoji/.docker/bin"
# End of Docker Desktop section.

if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_color_command 8890ff #8f7cff
set -g fish_color_param a0b7f4 #769bcf
set -g fish_color_operator a0b7f4 #a0b7f4
set -g fish_color_end 98c78a #98c78a
set -g fish_color_redirection a0b7f4
set -g fish_color_quote 98c78a #98c78a
set -g fish_color_error e88b8a #e88b8a

ulimit -n 65536
set -g HOMEBREW_NO_PATH_SHADOW_CHECK 1
