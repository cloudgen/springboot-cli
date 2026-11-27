# =============================================================================
# tests/test_menu.sh — numbered menu and language leaf
# =============================================================================
# One subject. The runner starts it alone: ./tests/run.sh menu
# =============================================================================

. "${TESTS_ROOT}/helpers.sh"

run_test_menu() {
    # --- TP-MENU-01: TTY with no command opens the menu and does not start the payload ---
    ci_isolated_env
    _errf="${CI_HOME}/menu-01-err.txt"
    _out=$(
        printf '9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" 2>"${_errf}"
    )
    _ec=$?
    assert_eq "TP-MENU-01 menu exit 0" 0 "$_ec"
    assert_contains "TP-MENU-01 header" "$_out" "**${APP_NAME}**(*${PRODUCT_VERSION}*)"
    assert_contains "TP-MENU-01 setup row" "$_out" "Setup only"
    assert_contains "TP-MENU-01 choose prompt" "$_out" "Choose a number, or type the command name:"
    assert_contains "TP-MENU-01 exit row" "$_out" "9. Exit"
    _row6=$(printf '%s\n' "$_out" | grep -E '^6\. ' || true)
    _row7=$(printf '%s\n' "$_out" | grep -E '^7\. ' || true)
    if [ -n "${_row6}" ] && [ -n "${_row7}" ]; then
        t_pass "TP-MENU-01 front rows 6 and 7"
    else
        t_fail "TP-MENU-01 missing front row 6 or 7"
    fi
    assert_contains "TP-MENU-01 self-management row" "${_row6}" "self-management"
    assert_contains "TP-MENU-01 language row" "${_row7}" "language"
    _old=$(printf '%s\n' "$_out" | grep -E '^[58]\. ' || true)
    if [ -z "${_old}" ]; then
        t_pass "TP-MENU-01 old rows 5 and 8 are not printed"
    else
        t_fail "TP-MENU-01 old front row still printed: ${_old}"
    fi
    assert_not_contains "TP-MENU-01 does not start the payload" "$_out" "Starting Spring Boot"
    assert_file_missing "TP-MENU-01 no project directory" "${CI_HOME}/springboot-${APP_NAME}"
    assert_file_missing "TP-MENU-01 no CLI binary" "${CI_USER_BIN}/${APP_NAME}"

    # --- TP-MENU-01: same board when the only flag is --debug ---
    _errf="${CI_HOME}/menu-01d-err.txt"
    _out=$(
        printf '9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" --debug 2>"${_errf}"
    )
    _ec=$?
    _err=$(cat "${_errf}" 2>/dev/null || true)
    assert_eq "TP-MENU-01 --debug menu exit 0" 0 "$_ec"
    assert_contains "TP-MENU-01 --debug header" "$_out" "**${APP_NAME}**(*${PRODUCT_VERSION}*)"
    assert_contains "TP-MENU-01 --debug choose prompt" "$_out" "Choose a number, or type the command name:"
    assert_not_contains "TP-MENU-01 --debug is not self-install" "${_out}${_err}" "Starting installation"
    assert_not_contains "TP-MENU-01 --debug does not start the payload" "${_out}${_err}" "Starting Spring Boot"
    assert_file_missing "TP-MENU-01 --debug no CLI binary" "${CI_USER_BIN}/${APP_NAME}"

    # Overlay switches are not a verb. On a TTY they follow the empty-argv menu.
    _errf="${CI_HOME}/menu-01u-err.txt"
    _out=$(
        printf '9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" --uname-s Linux 2>"${_errf}"
    )
    _ec=$?
    assert_eq "TP-MENU-01 --uname-s alone opens the menu" 0 "$_ec"
    assert_contains "TP-MENU-01 --uname-s header" "$_out" "**${APP_NAME}**(*${PRODUCT_VERSION}*)"
    assert_contains "TP-MENU-01 --uname-s choose prompt" "$_out" "Choose a number, or type the command name:"
    assert_file_missing "TP-MENU-01 --uname-s no CLI binary" "${CI_USER_BIN}/${APP_NAME}"
    ci_cleanup_env

    # --- TP-MENU-02: a pipe with no command does not draw the menu ---
    ci_isolated_env
    _errf="${CI_HOME}/menu-02-err.txt"
    _out=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            SCRIPT_URL="http://127.0.0.1:1/${APP_NAME}-unreachable" \
            timeout 25 bash "${SCRIPT}" </dev/null 2>"${_errf}"
    )
    _ec=$?
    _err=$(cat "${_errf}" 2>/dev/null || true)
    if [ "$_ec" -eq 124 ]; then
        t_fail "TP-MENU-02 pipe hung"
    elif [ "$_ec" -ne 0 ]; then
        t_pass "TP-MENU-02 pipe ensure fails loud"
    else
        t_fail "TP-MENU-02 pipe expected non-zero, got 0"
    fi
    assert_not_contains "TP-MENU-02 pipe does not draw the menu" "${_out}${_err}" "Choose a number"
    assert_not_contains "TP-MENU-02 pipe is not the menu die" "${_out}${_err}" "menu requires a terminal"
    ci_cleanup_env

    # --- TP-MENU-03: invalid choice reprints the layer and does not die ---
    ci_isolated_env
    _errf="${CI_HOME}/menu-03-err.txt"
    _out=$(
        printf '4\n9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" 2>"${_errf}"
    )
    _ec=$?
    _err=$(cat "${_errf}" 2>/dev/null || true)
    assert_eq "TP-MENU-03 invalid choice exit 0" 0 "$_ec"
    assert_contains "TP-MENU-03 names the token" "${_err}" "'4' is not on this board"
    _hits=$(printf '%s\n' "$_out" | grep -c 'Spring Boot 3.3.5' || true)
    if [ "${_hits}" -ge 2 ]; then
        t_pass "TP-MENU-03 reprints the front board"
    else
        t_fail "TP-MENU-03 expected the front board twice, saw ${_hits}"
    fi
    _out=$(
        printf '5\n8\n9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" 2>"${_errf}"
    )
    _ec=$?
    _err=$(cat "${_errf}" 2>/dev/null || true)
    assert_eq "TP-MENU-03 old fronts 5 and 8 exit 0" 0 "$_ec"
    assert_contains "TP-MENU-03 old front 5 is not a row" "${_err}" "'5' is not on this board"
    assert_contains "TP-MENU-03 old front 8 is not a row" "${_err}" "'8' is not on this board"
    ci_cleanup_env

    # --- TP-MENU-04: menu with no TTY dies and does not read ---
    ci_isolated_env
    _errf="${CI_HOME}/menu-04-err.txt"
    _out=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            timeout 5 bash "${SCRIPT}" menu </dev/null >"${CI_HOME}/menu-04-out.txt" 2>"${_errf}"
    )
    _ec=$?
    _out=$(cat "${CI_HOME}/menu-04-out.txt" 2>/dev/null || true)
    _err=$(cat "${_errf}" 2>/dev/null || true)
    if [ "$_ec" -eq 124 ]; then
        t_fail "TP-MENU-04 menu without a TTY hung on read"
    else
        assert_eq "TP-MENU-04 menu without a TTY exit 1" 1 "$_ec"
    fi
    assert_contains "TP-MENU-04 names menu" "${_err}" "menu requires a terminal"
    assert_not_contains "TP-MENU-04 does not draw" "${_out}${_err}" "Choose a number"
    ci_cleanup_env

    # --- TP-LANG-01: language leaf round-trip ---
    ci_isolated_env
    _leaf="${CI_HOME}/.local/${APP_NAME}/language"
    _out=$(
        printf '7\n0\n9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" >/dev/null
    )
    assert_file_missing "TP-LANG-01 back does not write the language file" "${_leaf}"
    _out=$(
        printf '7\n51\n0\n9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" 2>"${CI_HOME}/lang-51-err.txt"
    )
    _err=$(cat "${CI_HOME}/lang-51-err.txt" 2>/dev/null || true)
    assert_contains "TP-LANG-01 old row 51 is not a language" "${_err}" "'51' is not on this board"
    assert_file_missing "TP-LANG-01 old row 51 does not write the language file" "${_leaf}"
    _out=$(
        printf '7\n79\n9\n' | env -u SPRINGBOOT3_LANG TTY=1 HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
            bash "${SCRIPT}" 2>/dev/null
    )
    _ec=$?
    assert_eq "TP-LANG-01 save de exit 0" 0 "$_ec"
    assert_file_exists "TP-LANG-01 language file exists" "${_leaf}"
    assert_eq "TP-LANG-01 language file is de" "de" "$(head -n 1 "${_leaf}" | tr -d '\r')"
    _mode=$(stat -c '%a' "${_leaf}" 2>/dev/null || stat -f '%OLp' "${_leaf}" 2>/dev/null || echo "")
    assert_eq "TP-LANG-01 language file mode 0600" "600" "${_mode}"
    _help=$(env -u SPRINGBOOT3_LANG HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" bash "${SCRIPT}" help 2>/dev/null)
    assert_contains "TP-LANG-01 German help heading" "${_help}" "Verwendung:"
    ci_cleanup_env
}
