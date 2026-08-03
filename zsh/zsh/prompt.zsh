function get_catppuccin_color() {
  local flavor="${(U)${2:-$(get_catppuccin_flavor)}}"
  local color_name="${(U)1}"
  local var_name="CATPPUCCIN_${flavor}_${color_name}"

  echo "${(P)var_name}"
}

function directory_prompt() {
   generate_prompt "$1" "$2" "$3" " %4~ "
}

function end_prompt {
   generate_prompt "$1" "$2" "$3" ""
}

function generate_prompt() {
   local prev_bg=$1
   local current_bg=$2
   local current_fg=$3
   local text=$4
   local symbol_prompt="%F{$prev_bg}%K{$current_bg}%k%f"
   local text_prompt="%F{$current_fg}%K{$current_bg}$text%k%f"
   reply=("${symbol_prompt}${text_prompt}" "$current_bg")
}

function git_prompt() {
   if command -v git &> /dev/null && git rev-parse --is-inside-work-tree &> /dev/null; then
      local text=""
      local branch="$(git branch --show-current)"
      if [[ -n "$branch" ]]; then
         text="  $branch "
      fi

      generate_prompt "$1" "$2" "$3" "$text"
   else
      reply=("\0" "$1")
   fi
}

function prompt() {
   local flavor="mocha"
   [[ -f "$CATPPUCCIN_FLAVOR_FILE" ]] && flavor="$(<"$CATPPUCCIN_FLAVOR_FILE")"

   local -A c
   local name var
   for name in base mauve sky peach; do
      var="CATPPUCCIN_${(U)flavor}_${(U)name}"
      c[$name]="${(P)var}"
   done

   local v="%F{$c[peach]}${ZVM_MODE:u}%f"

   directory_prompt "$c[base]" "$c[mauve]" "$c[base]"
   local d=("${reply[@]}")

   git_prompt "$d[2]" "$c[sky]" "$c[base]"
   local g=("${reply[@]}")

   end_prompt "$g[2]" "$c[base]" "$c[base]"
   local e=("${reply[@]}")

   echo "$v$d[1]$g[1]$e[1] "
}

setopt prompt_subst
export PS1='$(prompt)'
