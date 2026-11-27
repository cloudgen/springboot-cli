# springboot-cli - Spring Boot 3.3.5 or 2.7.18 in one command

![Version](https://img.shields.io/badge/Version-2.1.0-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
[![CIAO](https://img.shields.io/badge/Philosophy-CIAO%20(Caution%20%E2%80%A2%20Intentional%20%E2%80%A2%20Anti--fragile%20%E2%80%A2%20Over--engineered)-purple.svg)](https://github.com/cloudgen/ciao)
[![Stars](https://img.shields.io/github/stars/cloudgen/springboot-cli?style=flat-square)](https://github.com/cloudgen/springboot-cli)
<img src="https://img.shields.io/badge/Java-21%20or%208-orange?style=flat-square&logo=openjdk" alt="Java 21 or 8">
<img src="https://img.shields.io/badge/Spring%20Boot-3.3.5%20or%202.7.18-brightgreen?style=flat-square&logo=springboot" alt="Spring Boot 3.3.5 or 2.7.18">
<img src="https://img.shields.io/badge/Maven-3.9.14-red?style=flat-square&logo=apachemaven" alt="Maven 3.9.14">

**In one sentence:** You run `springboot-cli` as yourself. A pipe places the program only. `springboot-cli setup` installs SDKMAN, Java, Maven, and the default Spring Boot 3.3.5 demo. On a terminal with no command, a numbered menu offers Boot 3, Boot 2, setup only, language, and self-management. `--springboot2` selects Spring Boot 2.7.18 on Java 8.

| Box | Meaning | Example |
|-----|---------|---------|
| You / this login | Install the program for yourself, then install the demo with `setup` | `curl -fsSL …/src/springboot-cli \| bash` then `springboot-cli setup` |
| Optional root install | A Linux host with sudo may place the program under `/usr/local/bin` | `curl -fsSL …/src/springboot-cli \| sudo bash` |
| Not this | A Spring Boot 4 installer, or a signed-release claim | Boot 4 is out of scope. Boot 2 is an explicit switch, not the default |

| Includes | Excludes |
|----------|----------|
| One-liner install, a switch for Boot 2 or Boot 3, preserve existing demo files, `self-update` of this program | Changing the two pin sets as casual cleanup; host `apt` Java as product law |
| Automatic SHA-256 sidecar check (the program downloads the digest itself) | Requiring `CHECKSUM` for a normal install |

| You do… | What it means | What you type |
|---------|---------------|---------------|
| Install the CLI | Downloads this program and checks the companion digest. Does not install SDKMAN, Java, Maven, or the demo, and does not start an app. | `curl -fsSL https://raw.githubusercontent.com/cloudgen/springboot-cli/main/src/springboot-cli \| bash` |
| Install the demo | Installs SDKMAN, Java 21, Maven, and the Boot 3.3.5 project. Does not start the app. | `springboot-cli setup` |
| Open the menu | On a terminal, no command shows rows 1, 2, 3, 6, and 7. Pick 1 to start Boot 3.3.5. | `springboot-cli` |
| Start the demo | Builds and starts the Boot 3.3.5 app. Re-runs keep your `pom.xml` unless you ask to reset. | `springboot-cli run` |
| Run the Boot 2 demo | Same program, Java 8 and Spring Boot 2.7.18, in `~/springboot-springboot2`. | `springboot-cli setup --springboot2` then `springboot-cli run --springboot2` |
| Update this program | Replaces only the CLI script from the channel. Does not wipe the demo folder. | `springboot-cli self-update` |

Published at [github.com/cloudgen/springboot-cli](https://github.com/cloudgen/springboot-cli) (aligned with [CIAO](https://github.com/cloudgen/ciao)). Official recommendation: [RECOMMENDATION.md](./RECOMMENDATION.md).

## Features

- One-liner (`curl | bash`) places the `springboot-cli` program only
- `setup` installs the Spring Boot environment (SDKMAN, Java, Maven, demo project) and does not start the app
- Line switch: **`--springboot3`** (default, Boot 3.3.5 / Java 21 Temurin) or **`--springboot2`** (Boot 2.7.18 / Java 8 Amazon Corretto)
- Boot 2 payload: `springboot-cli setup --springboot2`
- User install (`~/.local/bin`) and optional system install (`/usr/local/bin`)
- Automatically installs SDKMAN! + the line's pinned Java + **Maven 3.9.14**
- Creates (or safely re-uses) a minimal "Hello World" project for the selected line
- Separate default folders: `~/springboot-springboot-cli` (port 8080) and `~/springboot-springboot2` (port 8081)
- **Project preservation by default** — re-runs keep your existing files (`pom.xml`, sources, properties)
- Self-management of this program: `self-update`, `version-check`, `self-uninstall`
- On a terminal, `springboot-cli` with no command opens a numbered menu. Rows 1 and 2 start Boot 3.3.5 and Boot 2.7.18. Row 3 is setup only. Row 6 is self-management (61 through 66). Row 7 is the language board (71 through 83, thirteen languages). `menu` and `main` open the same tree
- Flags: `--springboot2`/`--springboot3`/`--boot`, `--force`/`--reset`, `--project-dir`, `--project-base`/`--base-path`, `--prefix`, `--port`, `--no-run`, `--quiet`, `--json`
- Multi-shell PATH setup (bash, zsh, fish)
- Defensive CIAO style with safe defaults and anti-simplification guards
- Single output path (`out_text` / `out_json`)
- Help text with an automatic end-of-life warning for legacy versions

## Quick Installation

**For a normal login:**
```bash
curl -fsSL https://raw.githubusercontent.com/cloudgen/springboot-cli/main/src/springboot-cli | bash
```

**System-wide on Linux with sudo** (not for Termux, Git Bash, or Windows cmd):
```bash
curl -fsSL https://raw.githubusercontent.com/cloudgen/springboot-cli/main/src/springboot-cli | sudo bash
```

After the CLI is installed, install the demo:
```bash
springboot-cli setup
```

That installs SDKMAN, Java 21, Maven 3.9.14, and the Boot 3.3.5 project. It does not start the server. Start it with `springboot-cli run`, or open a terminal and run `springboot-cli`, then pick **1**. The demo listens on **http://localhost:8080**. If that port is already taken, stop the other process or pass `--port`.

### Install integrity (automatic SHA-256)

The program **downloads the companion digest itself**. You do **not** set `CHECKSUM` for a normal install.

| Fact | What happens |
|------|----------------|
| **Algorithm** | SHA-256 (`sha256sum` / equivalent helpers in the script) |
| **Companion** | `${SCRIPT_URL}.sha256` — in-repo file `src/springboot-cli.sha256` next to `src/springboot-cli` |
| **No pin required** | Automatic mode when `CHECKSUM` is unset |
| **Transparency (human mode)** | Prints the companion **link**, expected **value**, and **result** |
| **Match** | Install / self-update continues |
| **Mismatch** | Abort; downloaded bytes are not installed |
| **Missing sidecar** | **Warn and continue** (best-effort; not a signed-release claim) |

Optional `CHECKSUM=<hex>` is a **CI / out-of-band pin only**. It is not a help command and is not a stronger same-channel guarantee than the automatic sidecar.

### Main menu

On a terminal, `springboot-cli` with no command shows this list. The short name is bold. The explanation is italic. These transcripts leave the color codes out. The choose-prompt has one trailing space.

![Front menu](screenshots/front.png)

![Setup only](screenshots/setup.png)

![Language](screenshots/language.png)

![Self-management](screenshots/self-management.png)

![German front menu](screenshots/german.png)

```text
[INFO] **springboot-cli**(*2.1.0*)
1. **Spring Boot 3.3.5**: *set up and run Spring Boot 3.3.5 on Java 21*
2. **Spring Boot 2.7.18**: *set up and run Spring Boot 2.7.18 on Java 8*
3. **Setup only**: *write the project and do not start it*
6. **self-management**: *payload install, version, update, and remove this CLI*
7. **language**: *display language for this menu*
9. Exit
Choose a number, or type the command name: 
```

Choosing **3** opens:

```text
[INFO] **springboot-cli**(*2.1.0*)
31. **Spring Boot 3.3.5**: *write the Boot 3 project and do not start it*
32. **Spring Boot 2.7.18**: *write the Boot 2 project and do not start it*
0. Back
Choose a number, or type the command name: 
```

Choosing **7** opens:

```text
[INFO] **springboot-cli**(*2.1.0*)
71. **English**: *use English for this menu*
72. **简体中文**: *此菜单使用简体中文*
73. **繁體中文**: *此選單使用繁體中文*
74. **Español**: *usar español en este menú*
75. **العربية**: *استخدم العربية لهذه القائمة*
76. **Français**: *utiliser le français pour ce menu*
77. **Português**: *usar português neste menu*
78. **Русский**: *использовать русский для этого меню*
79. **Deutsch**: *Deutsch für dieses Menü verwenden*
80. **日本語**: *このメニューを日本語にする*
81. **한국어**: *이 메뉴를 한국어로 표시한다*
82. **Nederlands**: *Nederlands voor dit menu gebruiken*
83. **Ελληνικά**: *χρήση ελληνικών για αυτό το μενού*
0. Back
Choose a number, or type the command name: 
```

Choosing **6** opens:

```text
[INFO] **springboot-cli**(*2.1.0*)
61. **install**: *install the Spring Boot payload (default Boot 3.3.5)*
62. **version**: *show the local CLI version*
63. **about**: *show diagnostics*
64. **version-check**: *compare local and remote CLI versions*
65. **self-update**: *update this CLI from the channel*
66. **self-uninstall**: *remove this CLI*
0. Back
Choose a number, or type the command name: 
```

Choosing **7** then **79** returns to the front board in German:

```text
[INFO] **springboot-cli**(*2.1.0*)
1. **Spring Boot 3.3.5**: *Spring Boot 3.3.5 auf Java 21 einrichten und starten*
2. **Spring Boot 2.7.18**: *Spring Boot 2.7.18 auf Java 8 einrichten und starten*
3. **Nur einrichten**: *das Projekt schreiben und nicht starten*
6. **Selbstverwaltung**: *Spring-Boot-Nutzlast installieren, Version zeigen, aktualisieren und dieses CLI entfernen*
7. **Sprache**: *Anzeigesprache dieses Menüs*
9. Beenden
Wählen Sie eine Nummer oder geben Sie den Befehlsnamen ein: 
```

`9` leaves. `0` on a submenu goes back. A number that is not on the list reprints that list.

## Usage

```bash
springboot-cli                          # terminal: numbered menu (rows 1, 2, 3, 6, 7); pipe: install or update this CLI only
springboot-cli setup                    # SDKMAN, Java, Maven, and the Boot 3.3.5 demo (no app start)
springboot-cli run                      # build and start the demo
springboot-cli menu                     # same numbered menu (needs a terminal)
springboot-cli --springboot3            # set up and start the default Boot 3.3.5 line
springboot-cli --springboot2            # set up and start Boot 2.7.18 / Java 8 in ~/springboot-springboot2
springboot-cli --boot 2 --no-run        # Boot 2 setup only
springboot-cli setup --springboot2      # Boot 2 payload only (no app start)
springboot-cli install                  # same payload step as setup
springboot-cli uninstall --force        # Payload only: remove managed project dir (not the CLI)
springboot-cli --reset                  # Full reset: delete and regenerate project files
springboot-cli --no-run                 # Setup only (no build/run) — useful for CI/Docker
springboot-cli --project-dir <path>     # Run against one exact project directory
springboot-cli --prefix shop --port 8088 --no-run
springboot-cli --project-base /srv/apps --prefix api --port 9090 --springboot2 --no-run
springboot-cli version                  # Show current version
springboot-cli version-check            # Compare with latest on GitHub
springboot-cli self-update              # Update to latest version
springboot-cli self-uninstall           # Remove this program from the system
springboot-cli help                     # Show this help
springboot-cli --debug version          # Extra diagnostics on stderr (not under --json)
springboot-cli --force-user version     # Prefer ~/.local/bin for this CLI
springboot-cli --uname-s WORD           # test fixture for the host line; not a command and not a menu row
```

### Key behaviors

- **Command layers:** a pipe with no command, `self-update`, and `self-uninstall` change **this CLI script only**. `setup` / `install` / `uninstall` change the **environment and demo project**. `setup` does not start the app. `run` does.
- **Terminal with no command:** numbered menu for Boot 3, Boot 2, setup only, language, and self-management. A pipe, `--json`, or `--quiet` with no command installs or updates the CLI and does not wait for a key.
- **One-liner / empty arguments on a pipe:** places the CLI if needed and stops. It does not install SDKMAN, Java, Maven, or the demo. Run `springboot-cli setup` for that.
- **Line switch:** `--springboot2` or `--boot 2` selects Spring Boot **2.7.18**, Java **8** (`8.0.472-amzn`), `~/springboot-springboot2`, and TCP port **8081**. `--springboot3` or `--boot 3` selects Spring Boot **3.3.5**, Java **21** (`21.0.10-tem`), `~/springboot-springboot-cli`, and TCP port **8080**. `BOOT_LINE` accepts the same tokens. A flag wins over `BOOT_LINE`. `--project-dir` wins over the line's default folder.
- **More than one copy on this machine:** `--prefix <name>` builds `~/springboot-springboot-cli-<name>` (or the Boot 2 folder with the same suffix). `--project-base <path>` (alias `--base-path`) chooses the parent directory. `--port <1-65535>` sets `server.port` for that copy. `PROJECT_BASE`, `PROJECT_PREFIX`, and `PORT` are the matching environment names. An explicit `--project-dir` is the whole path and does not gain the prefix.
- **Line on an already installed CLI:** `springboot-cli setup --springboot2` or `springboot-cli run --springboot2`. `BOOT_LINE=springboot2` selects the same line.
- **Normal run:** Preserves your existing project folder, `pom.xml`, Java source, and `application.properties`.
- **`--reset` / `--force`:** Completely wipes and regenerates the project for a clean slate.
- **`--force-user` / `--force-root`:** Choose user (`~/.local/bin`) vs system (`/usr/local/bin`) place for this CLI.
- **Channel env:** `SCRIPT_URL`, `REPO_USER`, `REPO_NAME` (see `springboot-cli help`). `CHECKSUM` is not a help command.

## Examples

```bash
springboot-cli about                  # diagnostics (SDKMAN / Java / Maven / project)
springboot-cli --no-run               # ensure environment; do not build/run the demo
springboot-cli about --json           # machine-readable diagnostics
```

## Platform Compatibility

| Platform | Status | Notes |
|----------|--------|-------|
| **Ubuntu / Debian** | Excellent | Default bash |
| **Rocky / RHEL** | Excellent | No issues |
| **macOS** | Good | Supports official SDKMAN! |
| **Alpine Linux** | Good | SDKMAN needs **bash**, not BusyBox ash. Install bash first: `apk add bash`, then `bash <(curl -fsSL https://raw.githubusercontent.com/cloudgen/springboot-cli/main/src/springboot-cli)` |
| **Git Bash (Windows)** | Good | User-only install. Do not use the sudo one-liner. Do not invoke Termux `pkg`. |
| **Windows cmd** | Same class as Git Bash | User-only. Do not use the sudo one-liner. |
| **Termux** | User-only | Normal login only. Do not recommend `sudo curl \| sh`. |

## Related Projects

This program is the **springboot-cli** ship unit. It can set up two lines:

- `--springboot3` (default) → Spring Boot **3.3.5** / Java **21** Temurin
- `--springboot2` → Spring Boot **2.7.18** / Java **8** Amazon Corretto

Spring Boot 4 is not a line in this program. The two pins above stay fixed until a product decision changes them.

The script follows the **CIAO** defensive coding philosophy (Caution • Intentionality • Anti-fragility • Ownership) with heavy comments and `!!! DO NOT MODIFY OR SIMPLIFY !!!` blocks so it survives harsh environments and accidental “cleanup.”

See also [RECOMMENDATION.md](./RECOMMENDATION.md).

## Contributing

Please respect the defensive coding style and protective comments when submitting changes.
Any attempt to "clean up" or simplify the code will likely be rejected in favor of robustness.

## License

MIT. See [`LICENSE.md`](./LICENSE.md).

## Last Update

2026-11-27 — Product version **2.1.0**. Front row **6** is self-management (61 through 66). Front row **7** is language (71 through 83). Front row **8** is not a row. A pipe with no command still installs this CLI only. `setup` still installs the demo and does not start the app. `--springboot3` and `--springboot2` stay the Boot line switches.
