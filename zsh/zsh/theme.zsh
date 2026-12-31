export CATPPUCCIN_FLAVOR_FILE="$HOME/.local/state/catppuccin-flavor"

get_catppuccin_flavor() {
   if [[ -f "$CATPPUCCIN_FLAVOR_FILE" ]]; then
      print -r -- "$(<"$CATPPUCCIN_FLAVOR_FILE")"
   else
      print -r -- "mocha"
   fi
}

reload_apps() {
   reload_tmux
   reload_nvim
   reload_ghostty
}

reload_tmux() {
   tmux source-file ~/.config/tmux/tmux.conf 2>/dev/null
}

reload_nvim() {
   pkill -USR1 nvim 2>/dev/null
}

reload_ghostty() {
   echo "theme = catppuccin $(< ~/.local/state/catppuccin-flavor)" > ~/.local/state/ghostty-theme
   pkill -SIGUSR2 ghostty 2>/dev/null
}

toggle_theme() {
   mkdir -p "$(dirname "$CATPPUCCIN_FLAVOR_FILE")"
   if [[ ! -f "$CATPPUCCIN_FLAVOR_FILE" ]]; then
      echo "mocha" > "$CATPPUCCIN_FLAVOR_FILE"
   fi

   local target="mocha"
   [[ "$(get_catppuccin_flavor)" == "mocha" ]] && target="latte"

   echo "$target" > "$CATPPUCCIN_FLAVOR_FILE"

   reload_apps
}

_load_catppuccin() {
   local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/catppuccin"
   local json_file="$cache_dir/palette.json"
   local url="https://raw.githubusercontent.com/catppuccin/palette/main/palette.json"

   mkdir -p "$cache_dir"

   if [[ ! -f "$json_file" ]] && command -v curl &> /dev/null; then
      local tmp="$json_file.tmp.$$"
      if curl -s --fail --max-time 5 "$url" -o "$tmp"; then
         mv "$tmp" "$json_file"
      else
         rm -f "$tmp"
      fi
   fi

   [[ -f "$json_file" ]] && command -v jq &> /dev/null || return 0

   local line
   while read -r line; do
      export "$line"
   done <<< "$(jq -r '
      ["latte", "mocha"] as $flavors
      | to_entries[]
      | select(.key as $k | $flavors | index($k))
      | .key as $flavor
      | .value.colors
      | to_entries[]
      | "CATPPUCCIN_\($flavor | ascii_upcase)_\(.key | ascii_upcase)=\(.value.hex)"
   ' "$json_file")"
}

_load_catppuccin
