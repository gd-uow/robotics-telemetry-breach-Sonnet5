# Game Design: The Robotics Telemetry Breach

## Story

A university robotics lab has a forgotten telemetry backup server, quietly logging sensor data
from test rigs for years. The learner plays a security intern asked to review the box before
decommissioning. It still runs a legacy CGI diagnostics page nobody remembers configuring
correctly, and that page is vulnerable to a controlled, safe simulation of the Shellshock bug
(CVE-2014-6271). The learner must use that vulnerability to recover valid SSH credentials, log in
as the `researcher` account, and retrieve a password-protected research archive before the server
is wiped.

## Target audience

Beginner to early-intermediate learners: people comfortable with basic Linux commands and HTTP
requests, who have not necessarily exploited a real vulnerability before. No exploit development
is required — the vulnerability is deliberately simulated in a fixed, learnable shape.

## Learning objectives

- Perform basic reconnaissance and service discovery against a target host.
- Enumerate a web server, including using `robots.txt` to find directories not meant to be
  crawled.
- Recognise Shellshock-style (CVE-2014-6271) behaviour: a crafted header value that causes a
  script to execute unintended commands.
- Use a web-based vulnerability to recover credentials rather than guessing or brute-forcing them.
- Use recovered SSH credentials to gain shell access and extract password-protected sensitive
  data.

## Level list

See `training.json` for the full text. Summary:

| # | Title | Type | Answer |
|---|-------|------|--------|
| 0 | Introduction | Info | - |
| 1 | Access level | Training | `ping` |
| 2 | Service discovery | Training | `22` |
| 3 | Web enumeration | Training | `80` |
| 4 | Find the CGI endpoint | Training | `/cgi-bin/telemetry.cgi` |
| 5 | Identify Shellshock-style behaviour | Training | `Shellshock` |
| 6 | Recover credentials | Training | `researcher` |
| 7 | SSH access | Training | `researcher` |
| 8 | Extract research archive | Training | `research-archive.zip` |
| 9 | Final flag | Training | `FLAG{telemetry_cgi_chain_complete}` |
| 10 | Feedback / assessment | Info | - |

## Flags and placeholders

All credentials and the final flag are placeholders defined in `provisioning/vars.local.yml` and
mirrored in `GAME_BRIEF.md`:

- SSH: `researcher` / `Researcher123!`
- Archive password: `robotics2026`
- Final flag: `FLAG{telemetry_cgi_chain_complete}`

These are safe to keep as-is for a fully isolated training sandbox. Rotate them if this repo is
ever adapted for a non-isolated environment.

## Hints

Each training level carries 1-2 progressively more direct hints (see `training.json`), so a
learner who is stuck can nudge themselves toward the answer without it being given away outright
on the first hint.
