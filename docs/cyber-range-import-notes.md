# Cyber Range Import Notes

This repo is intentionally **not** wired up to the Cyber Range API. Importing it into a real
Cyber Range (e.g. KYPO CRP) is a manual process:

1. **Upload `training.json` as a Linear Training Definition.**
   Use the Cyber Range training-definitions UI to create a new Linear Training Definition and
   upload `training.json` directly. Review the levels once imported - the UI will show the story,
   levels, hints, and answers exactly as authored here.

2. **Create a Sandbox Definition using the HTTPS Git URL of this repository.**
   Point the Sandbox Definition at this repo's HTTPS clone URL. The Cyber Range will read
   `topology.yml` from the repo root and `provisioning/` (via `provisioning/playbook.yml`) to
   build and configure the sandbox.

3. **Use revision `main`.**
   Set the Sandbox Definition's Git revision to `main` (or whichever branch you push this repo's
   contents to) so the Cyber Range always builds from a known, reviewed commit.

4. **Create a pool of size 1.**
   Create a Sandbox Pool referencing the Sandbox Definition with an initial size of `1`, to
   validate the build before allocating it more broadly.

5. **Allocate +1 sandbox.**
   Request one additional sandbox allocation from the pool to get a live instance to smoke-test
   manually (walk the learner path once by hand) before opening it up to real learners.

6. **Create a Training Instance linked to the pool.**
   Create a Training Instance from the Linear Training Definition uploaded in step 1, and link it
   to the Sandbox Pool created in step 4, so learners get sandboxes from that pool when they start
   the training.

7. **Rebuild the pool after any infrastructure change.**
   Any change to `topology.yml` or `provisioning/` requires rebuilding the Sandbox Definition and
   the Pool before it takes effect for new sandbox allocations. Changes to `training.json` alone
   only require re-uploading/publishing the Training Definition, not a pool rebuild.

## Variables to review before a real deployment

`provisioning/vars.local.yml` currently holds **placeholder** values used only for local Docker
testing (`user_network_ip: "127.0.0.1"`, `global_pool_id: "local"`, etc.). Before a real import,
confirm how the target Cyber Range instance supplies these variables (e.g. via its own sandbox
variable injection mechanism) and update or replace this file's values accordingly - do not ship
the literal `127.0.0.1`/`local` placeholders into a real training environment's variable wiring.

Credentials and the flag (`researcher` / `Researcher123!`, archive password `robotics2026`, flag
`FLAG{telemetry_cgi_chain_complete}`) are safe to keep as-is for an isolated training sandbox, but
should be rotated if this repo is ever adapted to a non-isolated or shared environment.
