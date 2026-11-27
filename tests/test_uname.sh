# =============================================================================
# tests/test_uname.sh — util_uname and --uname-s / --uname-a
# =============================================================================
# One subject. The runner starts it alone: ./tests/run.sh uname
# =============================================================================

. "${TESTS_ROOT}/helpers.sh"

run_test_uname() {
    t_header "uname wrapper"

    require_cmd sh
    require_cmd grep

    # TP-UNAME-01: the uname binary is called only inside util_uname.
    _hits=$(awk '
        /^util_uname\(\)/ { in_fn=1 }
        in_fn && /^}/ { in_fn=0; next }
        in_fn { next }
        /^[[:space:]]*#/ { next }
        /(^|[[:space:]`(])uname([[:space:]]|$)/ { print NR }
    ' "${SCRIPT}")
    if [ -z "${_hits}" ]; then
        t_pass "TP-UNAME-01 uname binary is only inside util_uname"
    else
        t_fail "TP-UNAME-01 uname binary outside util_uname at lines: ${_hits}"
    fi

    # TP-UNAME-02: --uname-s selects the cache chain. No PATH file named uname.
    ci_isolated_env
    _out=$(env -u SPRINGBOOT3_CACHE_HOST HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
        sh "${SCRIPT}" --uname-s Darwin --json about 2>/dev/null)
    _ec=$?
    assert_eq "TP-UNAME-02 Darwin overlay exit 0" 0 "${_ec}"
    _pref=$(printf '%s' "$_out" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    case "${_pref}" in
        /tmp/cache/cache-springboot-cli-*) t_pass "TP-UNAME-02 Darwin overlay uses the Mac cache chain" ;;
        *) t_fail "TP-UNAME-02 Darwin overlay cache_preferred unexpected: '${_pref:-empty}'" ;;
    esac
    sm_drop_cache_leaf "${_pref}"

    _out=$(env -u SPRINGBOOT3_CACHE_HOST HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
        sh "${SCRIPT}" --json about --uname-s MINGW64_NT-10.0 2>/dev/null)
    _ec=$?
    assert_eq "TP-UNAME-02 switch after the verb exit 0" 0 "${_ec}"
    _pref=$(printf '%s' "$_out" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    _fb=$(printf '%s' "$_out" | sed -n 's/.*"cache_fallback":"\([^"]*\)".*/\1/p' | head -n1)
    case "${_pref}" in
        /tmp/cache/cache-springboot-cli-*) t_pass "TP-UNAME-02 Git Bash overlay preferred is /tmp/cache" ;;
        *) t_fail "TP-UNAME-02 Git Bash overlay preferred unexpected: '${_pref:-empty}'" ;;
    esac
    case "${_fb}" in
        */AppData/Local/Temp/cache-springboot-cli-*) t_pass "TP-UNAME-02 Git Bash overlay fallback is AppData" ;;
        *) t_fail "TP-UNAME-02 Git Bash overlay fallback unexpected: '${_fb:-empty}'" ;;
    esac
    sm_drop_cache_leaf "${_pref}"

    _out=$(env HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_HOST=linux \
        sh "${SCRIPT}" --uname-s Darwin --json about 2>/dev/null)
    _ec=$?
    assert_eq "TP-UNAME-02 cache host hook beats --uname-s exit 0" 0 "${_ec}"
    _pref=$(printf '%s' "$_out" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    case "${_pref}" in
        /dev/shm/cache/cache-springboot-cli-*) t_pass "TP-UNAME-02 SPRINGBOOT3_CACHE_HOST wins over --uname-s" ;;
        *) t_fail "TP-UNAME-02 cache host hook did not win: '${_pref:-empty}'" ;;
    esac
    sm_drop_cache_leaf "${_pref}"

    # -m stays the real machine. The overlay must not replace it.
    _real_m=$(uname -m 2>/dev/null || printf '%s' "unknown")
    _out=$(sh "${SCRIPT}" --uname-s Darwin --uname-a "Linux localhost 0.0 not-the-machine Android" version 2>/dev/null)
    _ec=$?
    assert_eq "TP-UNAME-02 both overlays with version exit 0" 0 "${_ec}"
    assert_contains "TP-UNAME-02 version still prints the product version" "${_out}" "${PRODUCT_VERSION}"
    if [ "${_real_m}" = "not-the-machine" ]; then
        t_fail "TP-UNAME-02 -a overlay replaced the real machine line"
    else
        t_pass "TP-UNAME-02 -m stays the real uname"
    fi

    # TP-UNAME-03: missing, empty, or dash-leading WORD dies and names the next field.
    _out=$(sh "${SCRIPT}" --uname-s 2>&1)
    _ec=$?
    if [ "${_ec}" -ne 0 ]; then
        t_pass "TP-UNAME-03 missing WORD is non-zero"
    else
        t_fail "TP-UNAME-03 missing WORD exited 0"
    fi
    assert_contains "TP-UNAME-03 missing WORD names Next" "${_out}" "Next:"

    _out=$(sh "${SCRIPT}" --uname-a --version 2>&1)
    _ec=$?
    if [ "${_ec}" -ne 0 ]; then
        t_pass "TP-UNAME-03 dash-leading WORD is non-zero"
    else
        t_fail "TP-UNAME-03 dash-leading WORD exited 0"
    fi
    assert_contains "TP-UNAME-03 dash-leading WORD names Next" "${_out}" "Next:"

    _err=$(sh "${SCRIPT}" --json --uname-s 2>&1 >/dev/null)
    _ec=$?
    if [ "${_ec}" -ne 0 ]; then
        t_pass "TP-UNAME-03 JSON missing WORD is non-zero"
    else
        t_fail "TP-UNAME-03 JSON missing WORD exited 0"
    fi
    assert_contains "TP-UNAME-03 JSON die is JSON" "${_err}" '"type":"out_error"'

    # TP-UNAME-04: help lists the two switches and does not invent -m/-o/-r switches.
    _out=$(sh "${SCRIPT}" help 2>/dev/null)
    assert_contains "TP-UNAME-04 help lists --uname-s" "${_out}" "--uname-s WORD"
    assert_contains "TP-UNAME-04 help lists --uname-a" "${_out}" "--uname-a WORD"
    assert_not_contains "TP-UNAME-04 help does not list --uname-m" "${_out}" "--uname-m"
    assert_not_contains "TP-UNAME-04 help does not list --uname-o" "${_out}" "--uname-o"
    assert_not_contains "TP-UNAME-04 help does not list --uname-r" "${_out}" "--uname-r"
    _out=$(sh "${SCRIPT}" --json help 2>/dev/null)
    assert_contains "TP-UNAME-04 JSON help names --uname-s" "${_out}" "--uname-s"
    assert_contains "TP-UNAME-04 JSON help names --uname-a" "${_out}" "--uname-a"

    # The operand is data. A command substitution in the word is not run.
    _mark="${CI_HOME}/springboot-cli-uname-mark"
    rm -f "${_mark}"
    sh "${SCRIPT}" --uname-s "Linux; touch ${_mark}" version >/dev/null 2>&1 || true
    if [ -e "${_mark}" ]; then
        t_fail "TP-UNAME-04 overlay word was executed"
        rm -f "${_mark}"
    else
        t_pass "TP-UNAME-04 overlay word is not executed"
    fi
    ci_cleanup_env

    unset _hits _out _ec _pref _fb _real_m _mark _err
}
