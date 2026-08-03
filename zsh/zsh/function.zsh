gwpath() {
   local -a matches
   matches=("${(@f)$(git worktree list 2>/dev/null | rg -F -- "$1" | awk '{print $1}')}")
   matches=("${(@)matches:#}")

   if (( ${#matches} == 0 )); then
      echo "No worktree matching '$1'" >&2
      return 1
   fi

   if (( ${#matches} > 1 )); then
      echo "Ambiguous: '$1' matches ${#matches} worktrees:" >&2
      printf '  %s\n' "${matches[@]}" >&2
      return 1
   fi

   echo "${matches[1]}"
}

gwcd() {
   local result=$(gwpath "$1")
   if [[ -z "$result" ]]; then
      return 1
   fi

   cd "$result"
}
