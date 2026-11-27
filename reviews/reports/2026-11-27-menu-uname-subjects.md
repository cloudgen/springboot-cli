# Report: menu card, uname wrapper, suite subjects

**Date:** 2026-11-27  
**Product:** springboot-cli **2.1.0** (`src/springboot-cli`)  
**Status:** closed  
**Suite:** PASS=373 FAIL=0 SKIP=1  
**Skip:** **TP-CURL-09** — `RUN_ONLINE_CURL_TESTS` was not set

## Summary

The numbered menu now uses the shared card. **6** is self-management (**61–66**). **7** is language (**71–83**). **8** is not a row. **67** stays unprinted because this program has no `self-install` verb. Boot rows **1**, **2**, and setup-only **3** (children **31** and **32**) are unchanged. Every product read of `uname` goes through `util_uname`. `--uname-s WORD` and `--uname-a WORD` overlay that run. The suite is one subject per file.

## In one sentence

A person at a terminal still sees Boot 3, Boot 2, and setup only, with language on **7** and self-management on **6**, and a test can name the host line without planting a `uname` file.

| Box | Meaning | Example |
|-----|---------|---------|
| You / this login | Person using the numbered menu | `springboot-cli` then `7` then `79` |
| The other role | A test that must pretend another host | `springboot-cli --uname-s Darwin version` |
| Not this | A printed **67**, a front row **8**, or a `PATH` file named `uname` | Those stay out |

## What changed

1. `src/springboot-cli` **2.1.0** — menu numbers, `util_uname`, and the two test-purpose switches. Companion `src/springboot-cli.sha256` regenerated.
2. Requirements for the menu, language, interface, script coding, storage, and zero arguments.
3. Tests split into surface, storage, menu, domain, install lifecycle, online curl, and uname. `./tests/run.sh uname` runs one subject.
4. README transcripts and `screenshots/` show the live **2.1.0** boards.

## Suite

`./tests/run.sh` on 2026-11-27: PASS=373 FAIL=0 SKIP=1 RESULT: OK.
