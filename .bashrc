# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

. "$HOME/.cargo/env"
export PATH="$HOME/.cargo/bin:$PATH"

export PATH="$HOME/.venv/bin:$PATH"

export NPM_CONFIG_PREFIX="$HOME/.npm-global"
export PATH="$HOME/.npm-global/bin:$PATH"

export GOPATH="$HOME/.go"
export PATH="$PATH:$GOPATH/bin"

alias vimup='for d in ~/.vim/pack/*/start/*/.git; do p="${d%/.git}"; echo "==> ${p##*/}"; git -C "$p" pull --ff-only; done'
