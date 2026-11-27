# Requirements

Authoritative product and engineering requirements for this project live here.

**Current state (2026-11-27 — shared menu card and `util_uname`):** **One** class file (`requirement-class-software-dev`), **thirteen** live `requirement-shell-*.md` files (automatic-checksum, CLI interface, CLI storage, CLI zero-arguments, default-interaction, language, idempotency, interactive vs noninteractive, modular design, **script-coding**, output, payload-online-install, self-management), **`requirement-actor-role-subject`** (Actor, Role, Subject; no approval drop-box), plus **`requirement-domain-springboot-cli`**. Status **Active**. Registry: `index.md` (must stay in sync). The TTY menu and the thirteen menu languages are in `src/springboot-cli`. Front **6** is self-management (61–66). Front **7** is language (71–83). Host lines come from `util_uname`. A pipe with no command installs the CLI only. `setup` installs the payload.

**Live Implementation honesty:** Notes must name live A helpers (`app_main`, `out_text`, `inst_perform_install`, `util_resolve_storage`, …). Prefix families `out_*`/`inst_*`/`app_*`/`util_*`/`ver_*`/`path_*` are product law (§3.1 option 1). Storage: cache folder plus persistence in **`requirement-shell-cli-storage`** (`util_resolve_storage`). Non-interactive empty argv with no line switch = CLI self-install only. `setup` is the payload. Interactive TTY with no line switch = numbered menu.

**Identity SSOT (do not diverge):** Product name and install channel come from ship unit `src/springboot-cli` — `APP_NAME="springboot-cli"`, `VERSION="2.1.0"`, `REPO_USER="cloudgen"`, `REPO_NAME="springboot-cli"`, `SCRIPT_URL=https://raw.githubusercontent.com/cloudgen/springboot-cli/main/src/springboot-cli`. **Type O-P** payload online installer law: **`requirement-shell-payload-online-install.md`**. Ship-unit self-* vs payload install/uninstall split. Domain pins, SDKMAN under `${HOME}/.sdkman`, Bash instead of `/bin/sh`, and the `sdk use` / `sdk default` Java swap: **`requirement-domain-springboot-cli.md`**. Class residual stack: **`requirement-class-software-dev.md`**. Coding-style specialize-in: **`requirement-shell-script-coding.md`**. Composition also covers zero-arguments, CLI, checksum, self-management, interactive, idempotency, storage, modular design. Do **not** invent requirement paths without a real ownership gap — register new files in `index.md` in the same change.

**Sufficiency (glossary):** Coverage review language uses project glossary terms *requirement-sufficient-check* and *domain-requirements* when those terms exist in the local agent workspace. This versioned folder does not re-export harness path inventories.

## Purpose

- **Plan mode** designs work by reading and **updating** these docs — not only the session `plan.md`.
- **Implement** delivers code and docs that **trace** to requirement IDs.
- **Review** verifies delivery against requirements **and** defensive (CIAO) checklists.

## Layout

| Path | Role |
|------|------|
| `docs/requirements/index.md` | Registry of all requirements (IDs, status, owners) — keep in sync with files |
| `docs/requirements/requirement-*.md` | CIAO-style project requirements (flat; primary live convention) |
| `docs/requirements/<area>/<REQ-ID>.md` | Optional council-style `REQ-<AREA>-<NNN>` files |

Suggested areas (if using subdirs): `product/`, `platform/`, `security/`, `ops/` — create as needed.

## ID scheme

- Format: `REQ-<AREA>-<NNN>` (example: `REQ-PLAT-001`).
- IDs are stable. Prefer status/`supersedes` over renumbering.
- Record every ID in `index.md` when created or status changes.

## Status values

| Status | Meaning |
|--------|---------|
| `draft` | Proposed; not yet approved for implementation |
| `approved` | Ready to implement |
| `in-progress` | Implementation underway |
| `done` | Delivered and reviewed against checklists |
| `deprecated` | No longer active; keep file for history |
| `superseded` | Replaced by another REQ-ID (link it) |

## Plan-mode rules (mandatory)

When planning non-trivial work:

1. Search `docs/requirements/` (and `index.md`) for related requirements.
2. Decide: **new requirement**, **update existing**, or **no requirements impact** (state why).
3. Apply requirement file changes **before** or as part of finishing the plan.
4. Session plan (`plan.md`) must list affected REQ-IDs and whether each is create / update / no-change.
5. Do not implement against unstated intent — if behavior is required, it belongs in a requirement file.

## Implementation rules

- Every non-trivial PR/change set cites one or more REQ-IDs in commit/PR/summary when requirements exist.
- Do not invent requirements only in code comments; promote durable intent here.
- **No placeholders** in requirement files: no `TBD`/`TODO` acceptance criteria, hollow sections, or stub “later” text. Claimed-complete law must be complete; escalate unknowns to the user rather than dummy product names.
- Product source comments cite only **live** `requirement-*.md` files (never invent basenames).

## Review rules

- Requirements changes and code/docs delivery use the project’s plan/implement/code-review/security checklist process.
- Empty registry is valid for genesis; do not invent requirements to “fill” the index.
