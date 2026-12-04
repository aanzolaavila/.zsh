# Environment variables. PATH itself is managed in ~/.zprofile (chezmoi).

export EDITOR="nvim"
export PURE_CHECK_SSH=false

# Workaround while this is solved
# https://github.com/bitwarden/clients/issues/6689
export NODE_OPTIONS="--no-deprecation"

# Rust
export CARGO_HOME="$HOME/.cargo"
export CARGO_INSTALL_ROOT="$CARGO_HOME"

# Go
export GOPATH="$HOME/go"

# Python
export PYTHONUSERBASE="$HOME/.local/python"
[[ -d $PYTHONUSERBASE ]] || mkdir -p $PYTHONUSERBASE

# OpenSSL workaround
export LDFLAGS="-L/usr/local/opt/openssl@1.1/lib"
export CPPFLAGS="-I/usr/local/opt/openssl@1.1/include"
export PKG_CONFIG_PATH="/usr/local/opt/openssl@1.1/lib/pkgconfig"
export GUILE_TLS_CERTIFICATE_DIRECTORY=/usr/local/etc/gnutls/

# LLVM
export LDFLAGS="$LDFLAGS -L/opt/homebrew/opt/llvm/lib"
export CPPFLAGS="$CPPFLAGS -I/opt/homebrew/opt/llvm/include"

# NeoVim
export UNCRUSTIFY_CONFIG="-"

# Perl local::lib
export PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}"
export PERL_LOCAL_LIB_ROOT="$HOME/perl5${PERL_LOCAL_LIB_ROOT:+:$PERL_LOCAL_LIB_ROOT}"
export PERL_MB_OPT="--install_base \"$HOME/perl5\""
export PERL_MM_OPT="INSTALL_BASE=$HOME/perl5"

# Manpager
if (( $+commands[nvim] )); then
  export MANPAGER="nvim +Man!"
else
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi

# zk (zettelkasten notebook): build the index once if it is missing
export ZK_NOTEBOOK_DIR="$HOME/wiki"
if (( $+commands[zk] )) && [[ -d $ZK_NOTEBOOK_DIR/.zk && ! -f $ZK_NOTEBOOK_DIR/.zk/notebook.db ]]; then
  (cd $ZK_NOTEBOOK_DIR && zk index)
fi
