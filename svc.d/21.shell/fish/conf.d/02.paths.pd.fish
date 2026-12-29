set -gx PYENV_ROOT $HOME/.pyenv
set -gx PATH $PYENV_ROOT/bin $PATH
set -gx PATH $PATH \
    /usr/sbin /snap/bin $HOME/.local/bin \
    /opt/winstubs
pyenv init - fish | source
# config.fish does this again at the end, after everything else has changed PATH.
set -gx PATH $GR_ROOT/cmds (string match -v -- $GR_ROOT/cmds $PATH)
