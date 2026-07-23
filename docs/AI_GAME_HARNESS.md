# AI Game Harness Instructions

This file tells Claude how to create a complete Cyber Range game repo from a short game idea.

Claude should treat this as the main build specification.

---

## 1. Core task

Create a complete Cyber Range game repository.

The finished repo must contain:

- `README.md`
- `CLAUDE.md`
- `GAME_BRIEF.md`
- `training.json`
- `topology.yml`
- `Makefile`
- `provisioning/playbook.yml`
- `provisioning/requirements.yml`
- `provisioning/inventory.local.ini`
- `provisioning/vars.local.yml`
- `provisioning/roles/hosts/`
- `provisioning/roles/attacker/`
- `provisioning/roles/server/`
- `local-test/Dockerfile.server`
- `local-test/docker-compose.yml`
- `tests/verify_packages.yml`
- `tests/verify_sandbox.yml`
- `tests/exploit_path.sh`
- `docs/game-design.md`
- `docs/sandbox-design.md`
- `docs/local-testing.md`
- `docs/test-evidence.md`
- `docs/cyber-range-import-notes.md`
- `docs/evidence/`

---

## 2. Reference material

Before creating or changing files, inspect available reference material.

Read these if they exist:

- `docs/reference/guide-cyber-range-instructor.pdf`
- `docs/reference/skills/`
- `reference/junior-hacker/training.json`
- `reference/junior-hacker/topology.yml`
- `reference/junior-hacker/provisioning/playbook.yml`
- `reference/junior-hacker/provisioning/roles/`

If reference files are missing, continue with sensible Cyber Range assumptions and record missing context in:

- `docs/missing-reference-notes.md`

---

## 3. Cyber Range structure

The game must separate the training layer from the sandbox layer.

### Training layer

The learner-facing game should be in:

- `training.json`

It should contain:

- story
- levels
- tasks
- hints
- answers
- final feedback

### Sandbox layer

The infrastructure and provisioning should be in:

- `topology.yml`
- `provisioning/`

The provisioning directory should contain Ansible playbooks and roles.

---

## 4. Required local verification

The game is not complete just because Ansible runs.

The local test workflow must prove:

1. Ansible syntax is valid.
2. Ansible can apply provisioning to a local container.
3. Required packages are installed.
4. Expected users, services, files, permissions, and paths exist.
5. The learner exploit path actually works.

The repo must support:

```bash
make down
make up
make test-local
make evidence

The make test-local target must run:

syntax check
local Ansible apply
package validation
sandbox state validation
exploit-path verification
5. Required Makefile targets

Create these targets:

make up
make down
make syntax
make apply-local
make verify-packages
make verify-sandbox
make exploit-test
make test-local
make evidence
6. Required Ansible standards

Use these rules:

Use fully qualified Ansible module names.
Prefer Ansible modules over shell or command.
If shell or command is required, document why.
Set ownership and permissions explicitly.
Keep roles idempotent.
Use variables instead of hardcoded values.
Avoid recursive variable definitions.
Use local mock variables in provisioning/vars.local.yml.
7. Required validation files
tests/verify_packages.yml

Use:

ansible.builtin.package_facts
ansible.builtin.assert

Validate all packages required by the game.

tests/verify_sandbox.yml

Use suitable Ansible modules such as:

ansible.builtin.stat
ansible.builtin.getent
ansible.builtin.service_facts
ansible.builtin.uri
ansible.builtin.assert

Validate:

services
users
files
permissions
web content
challenge artefacts
tests/exploit_path.sh

This script must simulate the learner path locally.

It must:

use only 127.0.0.1 and Docker-mapped ports
exit non-zero on failure
print clear progress messages
clean temporary files
never target public systems
8. Safety rules
Do not target public IP addresses.
Do not integrate with the Cyber Range API.
Do not deploy automatically.
Use placeholder credentials and flags.
Keep old-CVE features as controlled training simulations unless explicitly instructed otherwise.
Do not create uncontrolled real-world exploitation behaviour.
Keep everything suitable for an isolated Cyber Range sandbox.
9. Required documentation

Create or update:

README.md

Explain:

game purpose
learner path
repo structure
local test command
Cyber Range import summary
docs/game-design.md

Explain:

story
target audience
learning objectives
level list
flags/placeholders
hints
docs/sandbox-design.md

Explain:

topology
services
users
files
vulnerabilities or misconfigurations
safety boundaries
docs/local-testing.md

Explain:

how the local container works
how Ansible connects
how to run tests
what each verification layer proves
docs/test-evidence.md

Explain:

what was tested
commands run
expected passing result
where evidence output is stored
docs/cyber-range-import-notes.md

Explain manual import:

upload training.json as a Linear Training Definition
create Sandbox Definition using HTTPS Git URL
use revision main
create pool size 1
allocate +1 sandbox
create Training Instance linked to the pool
rebuild the pool after infrastructure changes
10. Build process

Claude must follow this process:

Read GAME_BRIEF.md.
Read this file.
Inspect reference material.
Create a concise implementation plan.
Create all missing directories and files.
Implement the game.
Run make down.
Run make up.
Run make test-local.
Fix failures.
Repeat until make test-local passes, or stop after three fix attempts and explain the blocker.
Run make evidence.
Summarise:
files created
validation layers added
exploit path tested
commands run
failures fixed
remaining Cyber Range import steps

Claude must not stop after planning.
Claude must not only create documentation.
The final result should be a usable repo that can be pushed to GitHub and shared as the training repo.
