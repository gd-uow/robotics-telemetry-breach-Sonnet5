# Test Evidence

## What was tested

The full local verification stack was run against the Docker-based local test target described in
`docs/local-testing.md`:

1. Ansible syntax check (playbook + both test playbooks).
2. Ansible apply of `provisioning/playbook.yml` to the local `server` container.
3. Package validation (`tests/verify_packages.yml`).
4. Sandbox-state validation (`tests/verify_sandbox.yml`): services listening, users, files,
   permissions, web content, and controlled CGI (Shellshock-style) behaviour.
5. End-to-end exploit-path verification (`tests/exploit_path.sh`), simulating the full learner
   path from scan through flag recovery.

## Commands run

```bash
make down
make up
make test-local
make evidence
```

`make test-local` runs, in order: `make syntax`, `make apply-local`, `make verify-packages`,
`make verify-sandbox`, `make exploit-test`.

## Result

All layers passed on the first attempt, with no fixes required. `make test-local` was also
re-run a second time to confirm the provisioning is idempotent (no failures, no unexpected
changes on re-apply). Final exploit-path output:

```
[exploit-path] SUCCESS: full exploit path verified end-to-end. Flag = FLAG{telemetry_cgi_chain_complete}
test-local: all validation layers passed
```

## Where evidence output is stored

`make evidence` re-runs `make test-local` and saves the full timestamped console output to
`docs/evidence/test-local-<UTC-timestamp>.log`. The first recorded run is:

- `docs/evidence/test-local-20260723T172857Z.log`

Re-running `make evidence` at any time appends a new timestamped log rather than overwriting the
previous one, so the directory accumulates a history of verification runs.
