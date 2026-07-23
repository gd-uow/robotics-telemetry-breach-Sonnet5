# Sandbox Design: The Robotics Telemetry Breach

## Topology

Defined in `topology.yml`:

- **attacker** - Kali-based workstation the learner works from.
- **server** - Ubuntu 22.04 "telemetry backup server", the target.
- **router** - connects the lab network (`lab-net`, `10.10.30.0/24`) to the sandbox WAN.

Only two hosts are provisioned by Ansible (`attacker`, `server`); the router is topology-only
infrastructure with no game-specific configuration.

## Services

On `server` (`provisioning/roles/server/`):

- **Apache2**, with `mod_cgid` enabled, serving `{{ web_root }}` (`/var/www/html`) on port 80.
- **OpenSSH server** on port 22.

On `attacker` (`provisioning/roles/attacker/`): recon/exploitation tooling (`nmap`, `curl`,
`openssh-client`, `unzip`).

## Users

- `researcher` - a real Linux user on `server`, home directory `/home/researcher`, password
  `Researcher123!` (placeholder, see `provisioning/vars.local.yml`).

## Files

| Path | Purpose |
|------|---------|
| `/var/www/html/index.html` | Homepage - generic lab description. |
| `/var/www/html/robots.txt` | Disallows `/cgi-bin/`, the enumeration hint. |
| `/usr/lib/cgi-bin/telemetry.cgi` | The controlled Shellshock-style CGI endpoint. |
| `/opt/telemetry/.researcher-creds` | Hidden file with `SSH_USER`/`SSH_PASS`, readable only by `root`/`www-data`. |
| `/home/researcher/notes.txt` | Clue revealing the archive password. |
| `/home/researcher/research-archive.zip` | Password-protected archive containing `final-evidence.txt`. |

## The vulnerability

`telemetry.cgi` (`provisioning/roles/server/templates/telemetry.cgi.j2`) simulates CVE-2014-6271
(Shellshock) **without relying on an actually-unpatched Bash binary**. It parses the
`User-Agent` header itself for the classic payload shape:

```
() { :; }; <command>
```

If the header matches, it extracts `<command>` and only executes it if it is exactly one of an
allow-list:

- `whoami`
- `id`
- `cat /opt/telemetry/.researcher-creds`

Any other command returns `BLOCKED: command not permitted in this training sandbox.` and nothing
else executes. This reproduces the observable learner-facing behaviour of the real CVE (a crafted
header causing unexpected command output) without ever allowing real arbitrary code execution.

CGI scripts run as the Apache worker user (`www-data` on Ubuntu), which is why `whoami`/`id`
return `www-data`, and why the hidden credentials file is group-owned by `www-data` with mode
`0640` rather than being world-readable.

## Safety boundaries

- No public IP addresses anywhere in provisioning, tests, or documentation.
- No integration with the Cyber Range API.
- All secrets/flags are explicit placeholders, defined once in `provisioning/vars.local.yml`.
- The CGI "vulnerability" is allow-list-only; it can never execute arbitrary attacker-supplied
  commands, in local testing or in a real sandbox deployment.
- Local testing only ever touches `127.0.0.1` and Docker-mapped ports (see
  `docs/local-testing.md`).
