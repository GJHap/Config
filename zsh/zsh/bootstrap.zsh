ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [[ ! -d "$ZINIT_HOME" ]]; then
   mkdir -p "$(dirname "$ZINIT_HOME")"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-completions

autoload -Uz compinit
_zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
[[ -d "${_zcompdump:h}" ]] || mkdir -p "${_zcompdump:h}"
# -C trusts the existing dump; after adding completions, rm "$_zcompdump"
compinit -C -d "$_zcompdump"
unset _zcompdump

zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light jeffreytse/zsh-vi-mode

zinit cdreplay -q

source ~/zsh/fzf.zsh

if command -v direnv &> /dev/null; then
   eval "$(direnv hook zsh)"
fi

if command -v zoxide &> /dev/null; then
   eval "$(zoxide init zsh --cmd cd)"
fi
