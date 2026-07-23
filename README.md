# The Robotics Telemetry Breach

A beginner-to-early-intermediate Cyber Range training game. A university robotics lab's forgotten
telemetry backup server runs a legacy CGI diagnostics endpoint with a safe, controlled simulation
of the Shellshock vulnerability (CVE-2014-6271). See `GAME_BRIEF.md` for the full concept.

## Learner path

1. Scan the target.
2. Discover HTTP and SSH.
3. Enumerate the web server.
4. Find `/cgi-bin/telemetry.cgi`.
5. Identify Shellshock-style CGI behaviour.
6. Use the controlled vulnerability to recover SSH credentials.
7. SSH as `researcher`.
8. Find `research-archive.zip`.
9. Extract `final-evidence.txt`.
10. Submit the final flag.

## Repo structure

```
README.md                        this file
CLAUDE.md                        rules for anyone (human or AI) changing this repo
GAME_BRIEF.md                    the game concept and requirements this repo implements
training.json                    learner-facing training layer (story, levels, hints, answers)
topology.yml                     sandbox topology (hosts, network, routers)
Makefile                         up/down/syntax/apply-local/verify-*/exploit-test/test-local/evidence
provisioning/                    Ansible: playbook, roles, local inventory + mock variables
local-test/                      Docker Compose harness for testing provisioning locally
tests/                           package validation, sandbox validation, exploit-path script
docs/                            design docs, local testing guide, test evidence, import notes
docs/evidence/                   timestamped `make evidence` run logs
```

## Local test command

```bash
make down
make up
make test-local   # syntax -> apply -> verify packages -> verify sandbox -> exploit path
make evidence      # re-run test-local, save a timestamped log to docs/evidence/
```

See `docs/local-testing.md` for what each layer proves and how the local Docker container is
wired up (no public IPs, no Cyber Range API calls, placeholder credentials only).

## Cyber Range import summary

This repo is not integrated with the Cyber Range API. Importing it is a manual process: upload
`training.json` as a Linear Training Definition, create a Sandbox Definition from this repo's
HTTPS Git URL (revision `main`), create a pool of size 1, allocate a sandbox to smoke-test it, and
create a Training Instance linked to the pool. Full details, including which variables to review
before a real deployment, are in `docs/cyber-range-import-notes.md`.
