#!/bin/sh
# =============================================================================
# tests/run.sh — CI entrypoint for springboot-cli
# =============================================================================
#
# GENERAL PURPOSE:
# Run the product test suite in a non-interactive, network-isolated-friendly
# way suitable for local development and GitHub Actions.
#
# Specialized from selfmanaged bootstrap Type 0 suite + domain suite for
# Spring Boot hybrid empty-argv (install when absent; domain when installed).
#
# Usage:
#   ./tests/run.sh
#   ./tests/run.sh <subject>
#   sh tests/run.sh
#
# One subject per script. The default subject is all.
# Exit 0 when all assertions pass; non-zero when any fail.
# An unknown subject exits 2.
#
# Requirements: POSIX sh, curl, python3 (local channel), sha256sum, grep
# =============================================================================

set -u

TESTS_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "${TESTS_ROOT}/.." && pwd)
APP_NAME="${APP_NAME:-springboot-cli}"
export TESTS_ROOT REPO_ROOT APP_NAME
SCRIPT="${REPO_ROOT}/src/springboot-cli"
export SCRIPT

# shellcheck source=helpers.sh
. "${TESTS_ROOT}/helpers.sh"
# shellcheck source=test_cli_surface.sh
. "${TESTS_ROOT}/test_cli_surface.sh"
# shellcheck source=test_storage.sh
. "${TESTS_ROOT}/test_storage.sh"
# shellcheck source=test_menu.sh
. "${TESTS_ROOT}/test_menu.sh"
# shellcheck source=test_domain.sh
. "${TESTS_ROOT}/test_domain.sh"
# shellcheck source=test_install_lifecycle.sh
. "${TESTS_ROOT}/test_install_lifecycle.sh"
# shellcheck source=test_online_curl_install.sh
. "${TESTS_ROOT}/test_online_curl_install.sh"
# shellcheck source=test_uname.sh
. "${TESTS_ROOT}/test_uname.sh"

PASS=0
FAIL=0
SKIP=0

_cleanup() {
    ci_stop_channel 2>/dev/null || true
    ci_cleanup_env 2>/dev/null || true
}
trap _cleanup EXIT INT HUP TERM

printf 'springboot-cli CI tests\n'
printf 'script: %s\n' "${SCRIPT}"
printf 'APP_NAME=%s VERSION=%s SPRINGBOOT_VER=%s\n' "${PRODUCT_APP}" "${PRODUCT_VERSION}" "${SPRINGBOOT_VER}"
printf 'RUN_ONLINE_CURL_TESTS=%s\n' "${RUN_ONLINE_CURL_TESTS:-0}"

if [ ! -f "${SCRIPT}" ]; then
    printf 'ERROR: ship unit missing: %s\n' "${SCRIPT}" >&2
    exit 2
fi
if [ ! -x "${SCRIPT}" ]; then
    chmod +x "${SCRIPT}" 2>/dev/null || true
fi

case "${1:-all}" in
    all)
        run_test_cli_surface
        run_test_storage
        run_test_menu
        run_test_domain
        run_test_install_lifecycle
        run_test_online_curl_install
        run_test_uname
        ;;
    cli-surface|surface) run_test_cli_surface ;;
    storage) run_test_storage ;;
    menu) run_test_menu ;;
    domain) run_test_domain ;;
    install-lifecycle|lifecycle) run_test_install_lifecycle ;;
    online-curl|curl) run_test_online_curl_install ;;
    uname) run_test_uname ;;
    *)
        printf 'Unknown test subject: %s\n' "${1}" >&2
        printf 'Use: all, cli-surface, storage, menu, domain, install-lifecycle, online-curl, uname\n' >&2
        exit 2
        ;;
esac

printf '\n== summary ==\n'
printf 'PASS=%s FAIL=%s SKIP=%s\n' "${PASS}" "${FAIL}" "${SKIP}"

if [ "${FAIL}" -gt 0 ]; then
    printf 'RESULT: FAILED\n' >&2
    exit 1
fi

printf 'RESULT: OK\n'
exit 0
