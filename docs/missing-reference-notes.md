# Missing Reference Notes

`docs/AI_GAME_HARNESS.md` names specific reference paths to inspect before building:

- `docs/reference/guide-cyber-range-instructor.pdf` - **not present**.
- `docs/reference/skills/` - **not present**.
- `reference/junior-hacker/training.json` - not present at this exact path.
- `reference/junior-hacker/topology.yml` - not present at this exact path.
- `reference/junior-hacker/provisioning/playbook.yml` - not present at this exact path.
- `reference/junior-hacker/provisioning/roles/` - not present at this exact path.

## What was actually found and used instead

An equivalent reference project was present at
`docs/reference/reference/junior-hacker/` (note the extra nested `reference/` directory), with:

- `Junior Hacker Training.json` (used to confirm the KYPO-style training-definition JSON schema:
  `title`, `description`, `prerequisites`, `outcomes`, `state`, `show_stepper_bar`, `levels`,
  `estimated_duration`, `variant_sandboxes`, and per-level `title`/`level_type`/`order`/
  `estimated_duration`/`answer`/`answer_variable_name`/`content`/`solution`/
  `solution_penalized`/`hints`/`incorrect_answer_limit`/`attachments`/`max_score`/
  `reference_solution`).
- `topology.yml` (used to confirm the KYPO topology schema: `hosts`, `routers`, `wan`, `networks`,
  `net_mappings`, `router_mappings`, `groups`).
- `provisioning/playbook.yml` and `provisioning/roles/{hosts,attacker,server}/tasks/main.yml`
  (used to confirm the convention of a common `hosts` role plus one role per topology host,
  included by inventory group name).

No `guide-cyber-range-instructor.pdf` or `skills/` directory was found anywhere in the repo, so no
instructor-specific guidance beyond `GAME_BRIEF.md` and `docs/AI_GAME_HARNESS.md` was available.
Build decisions in the absence of that material (e.g. exact wording of hints, level count beyond
the game brief's required list, how to script the controlled Shellshock simulation) were made
using sensible, safety-first Cyber Range training conventions and are explained in
`docs/game-design.md` and `docs/sandbox-design.md`.
