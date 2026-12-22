SPACESHIP_PROMPT_ASYNC=false
SPACESHIP_ASYNC_SHOW=false

SPACESHIP_DIR_SUFFIX=" "

SPACESHIP_GIT_BRANCH_COLOR="yellow"
SPACESHIP_GIT_PREFIX="on "
SPACESHIP_GIT_SUFFIX=" "

SPACESHIP_CHAR_SYMBOL="❥  "

SPACESHIP_PROMPT_ORDER=(host google3 dir git char)

spaceship_host() {
  if [[ -n $SSH_CONNECTION ]]; then
    local host="$(hostname -a).$(hostname -d | sed 's/\..*//')"
  else
    local host="🎄"
  fi

  spaceship::section::v4 \
    --prefix "" \
    --suffix " " \
    --color "magenta" \
    "$host"
}
