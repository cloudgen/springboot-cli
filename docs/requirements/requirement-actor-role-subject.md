**file**: docs/requirements/requirement-actor-role-subject.md  
**Status**: Active (Version 1.0.0)  
**Area**: actor  
**Key**: `requirement-actor-role-subject`  
**Philosophy**: CIAO **v2.10.2** / CIAO-Lite (Caution • Intentional • Anti-fragile • Over-engineered / Over-protect)

## 1. Purpose

This requirement is the who-is-who catalog for springboot-cli. It names who runs each command family, in what job, and for whom.

This product has no approval drop-box. The catalog has three columns: **Actor**, **Role**, and **Subject**. Subject is **None** on every row because no command is a request for someone else.

Command names, flags, and the dispatcher stay on `requirement-shell-cli-interface.md`. The numbered menu stays on `requirement-shell-cli-default-interaction.md`. Menu language stays on `requirement-shell-cli-language.md`. A bare pipe stays on `requirement-shell-cli-zero-arguments.md`. Payload setup stays on `requirement-shell-payload-online-install.md`. Ship-unit update and removal stay on `requirement-shell-self-management.md`. Spring Boot pins stay on `requirement-domain-springboot-cli.md`. This file does not redefine those behaviors.

---

### 1.1 Human-facing

**In one sentence:** The person at this login runs `springboot-cli`, and this file records that person, the job, and that the command is not for someone else’s request.

| Box | Meaning | Example |
|-----|---------|---------|
| You / this login | The person who types the command | `springboot-cli help` |
| The other role | A maintainer keeping this who-is-who list | This file |
| Not this file | Command behavior, menu numbers, and Spring Boot pins | Peer requirements named in Purpose |

| Includes | Excludes |
|----------|----------|
| Actor, Role, and Subject for every command family people run | An approver column, a submitter column, and a made-up admin account |

| Surface | What you open | What for |
|---------|---------------|----------|
| `springboot-cli help` | command | the words people type |
| `src/springboot-cli` | program file | the dispatcher those words reach |
| `requirement-actor-role-subject.md` | this file | who runs them |

| You do… | What it means | What you type |
|---------|---------------|---------------|
| Read help | This login reads usage. The subject is None. | `springboot-cli help` |
| Set up the demo | This login ensures the demo tools and project. The demo is not an approval subject. | `springboot-cli setup` |

## 2. Core Rules (Mandatory)

1. A product people operate, with no approval drop-box, **MUST** publish this three-column catalog as its own requirement file. A class residual sentence does not replace the file.  
2. The printed table **MUST** use only these columns: **Actor**, **Role**, **Subject**.  
3. **Actor** is the login or session that can run the command. It **MUST NOT** be empty.  
4. **Role** is the job that login is doing. It **MUST NOT** be empty.  
5. **Subject** is who an approval request would be for. When there is no such request, Subject **MUST** be **None**.  
6. The table **MUST NOT** add a Submitter column or an Approver column.  
7. The table **MUST NOT** invent an approver account, including any account whose name ends in `-adm`.  
8. Every command family people actually run **MUST** have at least one row. Day-to-day help and install, with no approval subject, **MUST** still appear, with Subject **None**.  
9. If an approval drop-box is later part of this product, this three-column file **MUST** be retired in the same change as a full who-is-who file that can name an approver. This three-column table **MUST NOT** be kept as coverage of that drop-box.  
10. This file **MUST NOT** own command text, menu numbers, storage paths, or Spring Boot version pins.

### 2.1 Implementation Notes (this project)

| Item | Value |
|------|--------|
| Product | `springboot-cli` |
| Ship unit | `src/springboot-cli` |
| Approval drop-box | None |
| Approver account | None |
| Confirmed | 2026-11-01, nine rows kept |

| Actor | Role | Subject |
|-------|------|---------|
| This login | Reads help and opens the numbered menu (`help`, `menu`, `main`, and an interactive run with no command) | None |
| This login | Places or updates only the CLI (a pipe with no command) | None |
| This login | Reads version and diagnostics (`version`, `about`, `status`, `version-check`) | None |
| This login | Updates or removes only the CLI (`self-update`, `self-upgrade`, `self-uninstall`) | None |
| This login | Sets up the Spring Boot demo (`setup`, `install`, including a Boot line switch) | None |
| This login | Removes the demo project (`uninstall`) | None |
| This login | Builds and runs the demo (`run`) | None |
| This login | Replaces the CLI and sets up the demo (`reinstall`) | None |
| This login | Chooses the menu language (front row 5; not a command-line verb) | None |

### 2.2 Why This Requirement Exists (Direct CIAO Alignment)

- **CIAO Principle 1 – Caution** (https://github.com/cloudgen/ciao): An empty approver seat stays empty. The catalog does not invent a person to fill it.  
- **CIAO Principle 2 – Intentional** (https://github.com/cloudgen/ciao): Who runs help, a bare pipe, setup, and removal is written down.  
- **CIAO Principle 5 – SSOT** (https://github.com/cloudgen/ciao): One file owns the who-is-who table. The class file only points here.  
- **CIAO Principle 8 – Least-privilege user** (https://github.com/cloudgen/ciao): The actor is this login. No dedicated system user is required for these commands.  
- **CIAO Principle 21 – Dual policies** (https://github.com/cloudgen/ciao): Core rules stay free of one product’s command list. Implementation Notes hold the confirmed rows.

## Under command line for normal user only

When the program detects Termux, Git Bash, Windows Command Prompt, or the same class (this login only; no root switch):

| MUST | MUST NOT |
|------|----------|
| Keep the actor as this login, at **normal user privilege** | Add a row that needs **admin privilege** or a **dedicated system user** |
| Keep Subject **None** | Invent an approver because that class was detected |
| Git Bash / Windows cmd: same ceiling | Invoke Termux `pkg`, in-tool `sudo`, or `sudo curl \| sh` because that class was detected |

Detect (typical): Termux — `PREFIX` contains `com.termux`. Git Bash — `MSYSTEM` is `MINGW*` / `MSYS*`. Windows cmd — `OS` is `Windows_NT` after excluding Git Bash, Cygwin, and WSL.

**This requirement:** the who-is-who rows stay this login on that class. Do not add an admin-privilege actor because Git Bash was detected.

## 3. Design Principles (CIAO / CIAO-Lite)

- **Caution:** Subject **None** is a finished answer when there is no approval request.  
- **Intentional:** Each command family people run has a row. Aliases stay inside the family that already owns them.  
- **Anti-fragile:** Help and a bare pipe still have rows when nothing is being approved.  
- **Over-protect:** Do not add an Approver column to make the sheet look official.  
- **SSOT:** Command behavior stays on the peer requirements named in Purpose.  
- **Least privilege:** This login runs the commands. Elevation is not product law.

## 4. Protection Rule (Sacred)

**Future AI assistants, Grok, or maintainers MUST NOT**:

1. Delete this file and leave only a class residual sentence while people still operate the CLI and no approval drop-box exists.  
2. Add a Submitter column or an Approver column to this table.  
3. Invent an approver account, including any `*-adm` name, so the table looks complete.  
4. Treat the command catalog or the numbered menu as a substitute for this who-is-who table.  
5. Mark **TP-ARS-*** **have** before the suite asserts this table.  
6. Keep this three-column file as the coverage of an approval drop-box after that drop-box exists.  
7. Copy another product’s command rows into this table.

**Violating any of these is a critical regression.**

## 5. Related artifacts (versioned surface only)

| Artifact | Role |
|----------|------|
| `docs/requirements/index.md` | Registry |
| `docs/requirements/requirement-class-software-dev.md` | Points here; does not own the table |
| `docs/requirements/requirement-shell-cli-interface.md` | Command names and dispatcher |
| `docs/requirements/requirement-shell-cli-default-interaction.md` | Numbered menu |
| `docs/requirements/requirement-shell-cli-language.md` | Menu language, front row 5 |
| `docs/requirements/requirement-shell-cli-zero-arguments.md` | A bare pipe places the CLI only |
| `docs/requirements/requirement-shell-payload-online-install.md` | `setup` / `install` payload |
| `docs/requirements/requirement-shell-self-management.md` | `self-update`, `self-upgrade`, `self-uninstall`, version checks |
| `docs/requirements/requirement-domain-springboot-cli.md` | Demo pins and `run` |
| `reviews/test-plan.md` | **TP-ARS-01..03** are **todo** |
| `src/springboot-cli` | Ship unit |

## Design-time verification

| TP-ID | Intent | Suite | Status |
|-------|--------|-------|--------|
| TP-ARS-01 | This file’s table has only Actor, Role, and Subject | `tests/` not yet asserting | **todo** |
| TP-ARS-02 | Help and install families are present, and Subject is None | `tests/` not yet asserting | **todo** |
| TP-ARS-03 | No Approver column and no invented approver account | `tests/` not yet asserting | **todo** |

## Terminologies

### Actor / role / subject

**Definition:** Actor / role / subject is the light consider catalog for software people operate when there is no approval drop-box: who runs a command, in what job, and for whom (if anyone). The printed table has three columns — Actor, Role, and Subject. It must not grow an Approver column. When an approval drop-box exists, the full catalog that can name an approver is the one to publish instead.

**Human daily-life explanation:** Actor / role / subject is the short who-is-who list for a kitchen that has no stamp person: who cooks, in what job, and whose cake it is (if anyone’s). You still write the list. You do not add a fake teacher signature.

**Daily-life example:** A home bake has a mixer (actor), the job “mix” (role), and None for whose form it is (subject) because nobody submits a form for approval. You do not invent a vice-principal so the sheet looks official.

## 6. Status history

| Date | Status | Notes |
|------|--------|-------|
| 2026-11-01 | Active 1.0.0 | Light catalog. Nine confirmed rows. No approval drop-box. **TP-ARS-01..03** todo. |

**Last Updated**: 2026-11-01  
**Owner**: springboot-cli project maintainers  
**Alignment**: Registry `docs/requirements/index.md`; CIAO (https://github.com/cloudgen/ciao); CIAO-Lite (https://github.com/cloudgen/ciao-lite).
