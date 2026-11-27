# =============================================================================
# tests/test_storage.sh — cache folder and persistence
# =============================================================================
# One subject. The runner starts it alone: ./tests/run.sh storage
# =============================================================================

. "${TESTS_ROOT}/helpers.sh"

run_test_storage() {
    t_header "Storage"

    # --- per-process cache folder + persistence (STORAGE_DIR is not an override) ---
    ci_isolated_env
    _login=$(id -un 2>/dev/null || echo unknown)
    _out=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
        bash "${SCRIPT}" --json about 2>/dev/null
    )
    _ec=$?
    assert_eq "TP-CLI-05 about isolated HOME" 0 "$_ec"
    assert_contains "TP-CLI-12 isolated about has app in cache" "$_out" "${APP_NAME}"
    _pref=$(printf '%s' "$_out" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    _pid="${_pref##*-}"
    assert_eq "TP-CLI-12 cache_preferred is shm login process leaf" \
        "/dev/shm/cache/cache-${APP_NAME}-${_login}-${_pid}" "${_pref}"
    _fb=$(printf '%s' "$_out" | sed -n 's/.*"cache_fallback":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 cache_fallback 1st" "/tmp/cache/cache-${APP_NAME}-${_login}-${_pid}" "${_fb}"
    _fb2=$(printf '%s' "$_out" | sed -n 's/.*"cache_fallback_2":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 cache_fallback 2nd" "${CI_HOME}/.cache/cache-${APP_NAME}-${_pid}" "${_fb2}"
    _eff=$(printf '%s' "$_out" | sed -n 's/.*"effective_storage":"\([^"]*\)".*/\1/p' | head -n1)
    _used=$(printf '%s' "$_out" | sed -n 's/.*"cache_used":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 cache_used matches effective" "${_eff}" "${_used}"
    assert_eq "TP-CLI-05 storage_dir is 1st fallback" "${_fb}" \
        "$(printf '%s' "$_out" | sed -n 's/.*"storage_dir":"\([^"]*\)".*/\1/p' | head -n1)"
    if [ -n "${_eff}" ] && [ -d "${_eff}" ]; then
        t_pass "TP-CLI-12 effective cache directory exists"
    else
        t_fail "TP-CLI-12 effective cache missing: '${_eff:-empty}'"
    fi
    case "${_eff}" in
        "/dev/shm/${APP_NAME}"|"/dev/shm/${APP_NAME}-${_login}")
            t_fail "TP-CLI-12 effective cache must not be ram-drive project shape: '${_eff}'" ;;
        *) t_pass "TP-CLI-12 effective cache is not a ram-drive project shape" ;;
    esac
    case "${_eff}" in
        *"${_login}"*|*unknown*) t_pass "TP-CLI-05 effective_storage user segment" ;;
        *) t_fail "effective_storage missing user segment for '${_login}': $(_trunc "$_out")" ;;
    esac
    _custom="${CI_HOME}/custom-storage-root"
    _out=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" STORAGE_DIR="${_custom}" \
        bash "${SCRIPT}" --json about 2>/dev/null
    )
    _ec=$?
    assert_eq "TP-CLI-05 STORAGE_DIR is not an override exit" 0 "$_ec"
    assert_not_contains "TP-CLI-05 storage_dir ignores STORAGE_DIR" "$_out" "custom-storage-root"
    _mode=$(stat -c '%a' "${_eff}" 2>/dev/null || stat -f '%OLp' "${_eff}" 2>/dev/null || echo "")
    assert_eq "TP-CLI-12 effective cache mode 0700" "700" "${_mode}"
    _hum_l=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" \
        bash "${SCRIPT}" about 2>/dev/null
    )
    assert_contains "TP-CLI-12 linux about used" "${_hum_l}" "Cache folder used:"
    assert_contains "TP-CLI-12 linux about preferred path" "${_hum_l}" "/dev/shm/cache/cache-${APP_NAME}-${_login}-"
    assert_contains "TP-CLI-12 linux about 2nd path" "${_hum_l}" "/.cache/cache-${APP_NAME}-"
    assert_contains "TP-CLI-05 human Cache folder preferred" "${_hum_l}" "Cache folder (preferred):"
    assert_contains "TP-CLI-05 human Cache folder 1st fallback" "${_hum_l}" "Cache folder (1st fallback):"
    assert_contains "TP-CLI-05 human Cache folder 2nd fallback" "${_hum_l}" "Cache folder (2nd fallback):"
    assert_contains "TP-CLI-05 human Persistence storage" "${_hum_l}" "Persistence storage:"
    assert_not_contains "TP-CLI-05 no Storage (effective) label" "${_hum_l}" "Storage (effective)"
    assert_not_contains "TP-CLI-05 no Cache fall label" "${_hum_l}" "Cache fall."
    _errf="${CI_HOME}/cache-skip-err.txt"
    _out=$(
        HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_SKIP=preferred \
        bash "${SCRIPT}" --json about 2>"${_errf}"
    )
    _err=$(cat "${_errf}" 2>/dev/null || true)
    assert_not_contains "TP-CLI-12 silent cache fallback" "${_err}" "fallback"
    assert_not_contains "TP-CLI-12 silent cache fallback error" "${_err}" "Cannot create cache"
    _skip_eff=$(printf '%s' "$_out" | sed -n 's/.*"effective_storage":"\([^"]*\)".*/\1/p' | head -n1)
    _skip_fb=$(printf '%s' "$_out" | sed -n 's/.*"cache_fallback":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 skipped preferred uses 1st fallback" "${_skip_fb}" "${_skip_eff}"
    _gb=$(HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_HOST=gitbash bash "${SCRIPT}" --json about 2>/dev/null)
    _gb_pref=$(printf '%s' "$_gb" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    _gb_pid="${_gb_pref##*-}"
    assert_eq "TP-CLI-12 gitbash preferred" "/tmp/cache/cache-${APP_NAME}-${_login}-${_gb_pid}" "${_gb_pref}"
    _gb_fb=$(printf '%s' "$_gb" | sed -n 's/.*"cache_fallback":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 gitbash 1st fallback" "${CI_HOME}/AppData/Local/Temp/cache-${APP_NAME}-${_gb_pid}" "${_gb_fb}"
    _gb_fb2=$(printf '%s' "$_gb" | sed -n 's/.*"cache_fallback_2":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 gitbash no 2nd fallback" "" "${_gb_fb2}"
    _mac=$(HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_HOST=mac bash "${SCRIPT}" --json about 2>/dev/null)
    _mac_pref=$(printf '%s' "$_mac" | sed -n 's/.*"cache_preferred":"\([^"]*\)".*/\1/p' | head -n1)
    _mac_pid="${_mac_pref##*-}"
    assert_eq "TP-CLI-12 mac preferred" "/tmp/cache/cache-${APP_NAME}-${_login}-${_mac_pid}" "${_mac_pref}"
    _mac_fb=$(printf '%s' "$_mac" | sed -n 's/.*"cache_fallback":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 mac 1st fallback" "${CI_HOME}/Library/Caches/cache-${APP_NAME}-${_mac_pid}" "${_mac_fb}"
    _mac_fb2=$(printf '%s' "$_mac" | sed -n 's/.*"cache_fallback_2":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 mac 2nd fallback" "${CI_HOME}/cache/cache-${APP_NAME}-${_mac_pid}" "${_mac_fb2}"
    _hum_gb=$(HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_HOST=gitbash bash "${SCRIPT}" about 2>/dev/null)
    assert_contains "TP-CLI-12 gitbash about 1st" "${_hum_gb}" "AppData/Local/Temp/cache-${APP_NAME}-"
    assert_not_contains "TP-CLI-12 gitbash about omits 2nd" "${_hum_gb}" "Cache folder (2nd fallback)"
    _hum_mac=$(HOME="${CI_HOME}" USER_BIN="${CI_USER_BIN}" SPRINGBOOT3_CACHE_HOST=mac bash "${SCRIPT}" about 2>/dev/null)
    assert_contains "TP-CLI-12 mac about 1st" "${_hum_mac}" "Library/Caches/cache-${APP_NAME}-"
    assert_contains "TP-CLI-12 mac about 2nd path" "${_hum_mac}" "Cache folder (2nd fallback): ${CI_HOME}/cache/cache-${APP_NAME}-"
    _persist=$(printf '%s' "$_gb" | sed -n 's/.*"persistence_storage":"\([^"]*\)".*/\1/p' | head -n1)
    assert_eq "TP-CLI-12 persistence_storage path" "${CI_HOME}/.local/${APP_NAME}" "${_persist}"
    if [ -d "${_persist}" ]; then
        t_pass "TP-CLI-12 persistence storage directory exists"
    else
        t_fail "TP-CLI-12 persistence storage missing: '${_persist:-empty}'"
    fi
    case "${_persist}" in
        */.local/bin|*/.local/bin/) t_fail "TP-CLI-12 persistence must not be USER_BIN: '${_persist}'" ;;
        *) t_pass "TP-CLI-12 persistence is not the install bin directory" ;;
    esac
    ci_cleanup_env
}
