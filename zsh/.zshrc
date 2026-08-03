if [[ -f ~/zsh/pre.zsh ]]; then
  source ~/zsh/pre.zsh
fi

if [[ -t 1 ]] && command -v tmux &> /dev/null && [[ -z "$TMUX" ]]; then
  tmux new-session -A -s main
fi

source ~/zsh/bootstrap.zsh
source ~/zsh/global.zsh
source ~/zsh/history.zsh
source ~/zsh/path.zsh
source ~/zsh/alias.zsh
source ~/zsh/function.zsh
source ~/zsh/style.zsh
source ~/zsh/theme.zsh
source ~/zsh/prompt.zsh

if [[ -f ~/zsh/post.zsh ]]; then
  source ~/zsh/post.zsh
fi
