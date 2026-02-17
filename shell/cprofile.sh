# cprofile shell integration
# Source this file in your shell rc to make `cprofile use` affect current shell.

cprofile() {
  if [ "$#" -gt 0 ] && [ "$1" = "use" ]; then
    local _cprofile_out
    if ! _cprofile_out="$(command cprofile-cli env "$@")"; then
      return $?
    fi
    eval "${_cprofile_out}"

    # Auto-open the selected CLI after profile switch.
    # Set CPROFILE_AUTO_OPEN=0 to disable this behavior.
    if [ "${CPROFILE_AUTO_OPEN:-1}" = "0" ]; then
      echo "✓ 已切换到 ${CPROFILE_ACTIVE_TOOL}/${CPROFILE_ACTIVE_PROFILE}"
      return 0
    fi

    case "${CPROFILE_ACTIVE_TOOL:-}" in
      codex)
        if command -v codex >/dev/null 2>&1; then
          echo "✓ 已切换并启动 codex/${CPROFILE_ACTIVE_PROFILE}"
          command codex
          return $?
        fi
        echo "cprofile: 'codex' command not found in PATH" >&2
        return 127
        ;;
      claude)
        if command -v claude >/dev/null 2>&1; then
          echo "✓ 已切换并启动 claude/${CPROFILE_ACTIVE_PROFILE}"
          command claude
          return $?
        fi
        echo "cprofile: 'claude' command not found in PATH" >&2
        return 127
        ;;
      *)
        echo "cprofile: unknown active tool: ${CPROFILE_ACTIVE_TOOL:-<empty>}" >&2
        return 2
        ;;
    esac
  fi

  command cprofile-cli "$@"
}
