# Memory

## Rules (from goal.md)

1. Commit only to `minecraft_giftcard_holder/`.
2. Get approval from the user before a branch change.
3. Write files only in `minecraft_giftcard_holder/`.
4. Keep this file up to date.
5. After each task, poll `reviewer/` for 10 minutes. Iterate if a review is found.
6. Write all documents in ASD-STE100.

## Status

- Branch: `main`. Remote: `origin` = `git@github.com:suttonr/minecraft_giftcard_holder.git` (added outside this agent at 13:25 on 2026-12-23).
- `git fetch` from this agent times out (SSH auth is not available in the agent shell). The user must pull and push.
- History note: at 13:25 the user remade the history as 1 "Initial Commit" (`0b1c5bd`, on `origin/main`). The old commits `0babd5f` and `fc131ec` do not exist now. Their content is in `0b1c5bd`.
- Task 1 (create the holder): complete. Now in `0b1c5bd`.
- Task 1 review poll: 10 minutes, no review found.
- Task 2 (add inset panel STLs for the body and the lid): complete. Now in `0b1c5bd`.
- Task 2 review poll: 10 minutes, no review found.
- Task 3 (increase all fit clearances to 0.5 mm minimum): complete. Commit `4380fbf` (local only, not pushed).

## Design Decisions

- Theme: Minecraft chest. 4 unique parts: body, lid, long panel, short panel.
- Each part is 1 color. Panels can be a different color from the body and the lid.
- 12 panels: body has 2 on each side, lid has 1 on each side. All panels are 6.0 mm high, so only 2 panel types are necessary.
- Panel recess: 1.2 mm deep. Panel: 1.2 mm thick (flush). Clearance 0.5 mm on each edge (user request, task 3). Panels need glue. Back edges have a 0.3 mm chamfer.
- The latch moved from the lid to the body top band. It does not cover a recess, so all panels go in from the front.
- The latch underside is at 45 degrees. No supports are necessary.
- Card: CR80, 85.6 x 54.0 mm. Clearance: 1.7 mm on each side.
- The card lies flat in the body. A finger pocket in the floor helps to remove the card.
- The lid has a lip with 0.5 mm clearance on each side (user request, task 3). The lid is a loose fit.
- The latch has 0.5 mm clearance to the lid front face.
- The lid STL is turned over for printing. No supports are necessary.

## Tools

- OpenSCAD 2026.12.22 is in `tools/OpenSCAD.app`. `tools/` is in `.gitignore`.
- Run OpenSCAD with `HOME=$PWD/tools/home` so that it writes settings only in the repo.
- Use `--backend=manifold` for fast renders.

## Verification Results

- Body: manifold, genus 0.
- Lid: manifold, genus 0.
- Panels: manifold, genus 0. Long 88.0 x 5.0 x 1.2 mm. Short 56.4 x 5.0 x 1.2 mm.
- Panel plate: 12 separate solids.
- Collision checks (empty intersection): body and panels, lid and panels, body and lid.

## Incidents

- During setup, a temporary mount point was made in `/tmp` to open the OpenSCAD disk image. This did not obey rule 3. The directory was removed immediately. All later files are in the repo.

## Open Items

- No reviewer feedback received yet.
- A test print is necessary to confirm the lid fit and the panel fit.
