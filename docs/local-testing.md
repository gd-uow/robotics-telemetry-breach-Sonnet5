# Local Testing

This repo can be fully exercised without a real Cyber Range deployment, using Docker + Ansible.

## How the local container works

`local-test/docker-compose.yml` builds and runs a single `server` container
(`local-test/Dockerfile.server`) from `ubuntu:22.04`. The image deliberately installs almost
nothing beyond `python3` and `sudo` - everything game-specific (Apache, OpenSSH, the
`researcher` user, the CGI script, the archive, etc.) is installed by the **same**
`provisioning/roles/server` role that would run against a real Cyber Range VM. This proves the
Ansible provisioning itself works, rather than just proving a pre-baked image works.

The container has no init system (no systemd), so it can't be managed the way a real VM would be.
The server role handles this with a `block`/`rescue`: it first tries the normal
`ansible.builtin.service` module (what a real KYPO VM uses), and only falls back to starting the
daemon directly (`apache2ctl start` / `/usr/sbin/sshd`, both guarded by `creates:` for
idempotency) if that fails. The role logic is otherwise identical between local testing and a
real deployment.

Container and network names (`rtb-sonnet5-server`, `rtb-sonnet5-net`) and the Compose project name
(`name: rtb-sonnet5` in `docker-compose.yml`) are deliberately unique, and host ports are
non-default (`8092` for HTTP, `2225` for SSH) and bound to `127.0.0.1` only. This avoids clashing
with other Cyber Range game repos or services that might be running on the same machine.

## How Ansible connects

`provisioning/inventory.local.ini` targets the running container directly via the
`community.docker.docker` connection plugin (`ansible_connection=community.docker.docker`), so
Ansible can configure the container - including installing and starting `sshd` - without needing
SSH access to already exist.

## How to run the tests

```bash
make up            # build + start the local-test container
make test-local     # syntax check -> apply -> verify packages -> verify sandbox -> exploit path
make evidence        # re-run test-local and save a timestamped log to docs/evidence/
make down           # tear down the container and network
```

Individual layers can also be run on their own: `make syntax`, `make apply-local`,
`make verify-packages`, `make verify-sandbox`, `make exploit-test`.

## What each verification layer proves

1. **`make syntax`** - `ansible-playbook --syntax-check` on the main playbook and both test
   playbooks. Catches YAML/Ansible syntax errors before anything is applied.
2. **`make apply-local`** - runs `provisioning/playbook.yml` against the container. Proves the
   provisioning actually applies cleanly (and idempotently - re-running it is a no-op change-wise
   after the first run, aside from the intentionally-skipped `creates:`-guarded steps).
3. **`make verify-packages`** (`tests/verify_packages.yml`) - uses `package_facts` + `assert` to
   prove `apache2`, `openssh-server`, `zip`, and `unzip` are actually installed.
4. **`make verify-sandbox`** (`tests/verify_sandbox.yml`) - uses `wait_for`, `getent`, `stat`,
   `uri`, and `assert` to prove: SSH and Apache are listening, the `researcher` user and
   `www-data` group exist, every required file exists with the correct owner/mode, and the web
   content and controlled CGI behaviour (normal request, allow-listed Shellshock-style payload,
   blocked payload) all behave as designed.
5. **`make exploit-test`** (`tests/exploit_path.sh`) - simulates the full learner path from
   outside the container, against `127.0.0.1:8092`/`127.0.0.1:2225` only: port scan, web
   enumeration, CGI discovery, triggering the controlled vulnerability, recovering credentials,
   SSH login, archive extraction, and flag validation against `provisioning/vars.local.yml`.
