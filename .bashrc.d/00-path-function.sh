pathremove() {
  case ":${PATH}:" in
    *":${1}:"*)
      PATH=":${PATH}:"
      PATH="${PATH%%:"${1}":*}:${PATH#*:"${1}":}"
      PATH="${PATH#:}"
      PATH="${PATH%:}"
      ;;
  esac
}

pathprepend() {
  for dir in "$@"; do
    dir="${dir%/}"
    [ -d "$dir" ] || continue
    rc_debug "prepending $dir to $PATH"
    pathremove "$dir"
    PATH="${dir}${PATH:+:${PATH}}"
    rc_debug "path: $PATH"
  done
  export PATH
}

pathappend() {
  for dir in "$@"; do
    dir="${dir%/}"
    [ -d "$dir" ] || continue
    rc_debug "appending $dir to $PATH"
    pathremove "$dir"
    PATH="${PATH:+${PATH}:}${dir}"
    rc_debug "path: $PATH"
  done
  export PATH
}
