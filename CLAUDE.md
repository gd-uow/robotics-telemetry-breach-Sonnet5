# CLAUDE.md

This is a Cyber Range game repository: **The Robotics Telemetry Breach**.

Before making changes, read:

1. `GAME_BRIEF.md` — the game concept, learner path, and required behaviour.
2. `docs/AI_GAME_HARNESS.md` — the build specification this repo was generated from.
3. `docs/reference/` — original reference material used while building this repo.

## Layout

- `training.json` — the learner-facing training layer (story, levels, hints, answers).
- `topology.yml` + `provisioning/` — the sandbox layer (Ansible provisioning for the KYPO/Cyber
  Range topology).
- `local-test/` — Docker Compose harness used to test provisioning without a real Cyber Range.
- `tests/` — package validation, sandbox-state validation, and exploit-path verification.
- `docs/` — design docs, local testing notes, test evidence, and Cyber Range import notes.

## Rules for future changes

- Do not integrate with the Cyber Range API.
- Do not target public IP addresses. All local tests use `127.0.0.1` and Docker-mapped ports.
- Keep all secrets/flags as placeholders (see `provisioning/vars.local.yml`).
- The Shellshock-style CGI behaviour must stay a controlled simulation — only the allow-listed
  commands (`whoami`, `id`, `cat` of the hidden creds file) may execute; everything else is
  blocked. Never widen this into real unrestricted command execution.
- Prefer fully-qualified Ansible module names over `shell`/`command`. Where `shell`/`command` is
  unavoidable, document why in a comment next to the task.
- After changing provisioning or tests, re-run:

  ```bash
  make down
  make up
  make test-local
  make evidence
  ```
