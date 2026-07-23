# Game Brief

## Title

The Robotics Telemetry Breach

## Concept

A university robotics lab has an old telemetry backup server.

The server exposes a legacy CGI diagnostics endpoint.

The endpoint simulates a Shellshock-style vulnerability inspired by CVE-2014-6271, in a safe,
controlled way suitable for training.

The learner must enumerate the server, discover the CGI endpoint, trigger the controlled
vulnerability, recover SSH credentials, log in as `researcher`, extract a protected research
archive, and submit the final flag.

## Difficulty

Beginner to early intermediate.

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

## Required training levels

0. Info / story introduction
1. Access level
2. Service discovery
3. Web enumeration
4. Find the CGI endpoint
5. Identify Shellshock-style behaviour
6. Recover credentials
7. SSH access
8. Extract research archive
9. Final flag
10. Feedback / assessment

## Placeholder answers

- `80`
- `22`
- `/cgi-bin/telemetry.cgi`
- `Shellshock`
- `researcher`
- `research-archive.zip`
- `FLAG{telemetry_cgi_chain_complete}`

## Required local variables

```yaml
researcher_username: "researcher"
researcher_password: "Researcher123!"
archive_password: "robotics2026"
final_flag: "FLAG{telemetry_cgi_chain_complete}"
web_root: "/var/www/html"
cgi_dir: "/usr/lib/cgi-bin"
cgi_endpoint: "telemetry.cgi"
hidden_creds_path: "/opt/telemetry/.researcher-creds"
research_archive_name: "research-archive.zip"
global_pool_id: "local"
global_sandbox_id: "local"
global_sandbox_allocation_unit_id: "local"
user_network_ip: "127.0.0.1"
```

## Required server behaviour

The server role must configure:

- Apache2 with CGI enabled
- OpenSSH server
- `researcher` Linux user
- `/var/www/html/index.html`
- `/var/www/html/robots.txt`
- `/usr/lib/cgi-bin/telemetry.cgi`
- `/opt/telemetry/.researcher-creds`
- `/home/researcher/notes.txt`
- `/home/researcher/research-archive.zip`

### Controlled CGI behaviour

The CGI endpoint must simulate Shellshock-style behaviour safely.

It may allow only controlled outputs for training, such as:

- `whoami`
- `id`
- `cat /opt/telemetry/.researcher-creds`

For any other command, it should return a safe blocked message.

### Hidden credentials file

The hidden credentials file should contain:

```
SSH_USER=researcher
SSH_PASS=Researcher123!
```

### Final archive

The researcher archive should contain:

- `final-evidence.txt`

with:

```
FLAG{telemetry_cgi_chain_complete}
```
