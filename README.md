# Project TBC — Required AddOns

The three WoW add-ons every Project TBC rotation needs, packaged for the
[Project TBC updater site](https://github.com/lJazzpahlol/project-tbc-updater):

| AddOn | What it does |
| --- | --- |
| **Togglz** | In-game toggle bar for the rotations — no macros, type `/tg`. |
| **RangeCheck** | Accurate range detection the rotations rely on (LibRangeCheck-3.0). |
| **LibClassicSwingTimerAPI** | Swing-timer library used for melee and wand timing. |

The updater site installs these straight into the user's
`Interface\AddOns` folder (its "🧩 Required add-ons" pop-up) and keeps them
updated, exactly like rotations: it reads `addons-manifest.json` from the
rolling GitHub release here, compares versions, verifies each zip's SHA-256,
and unzips in the browser.

## Publishing an update

1. Edit the addon's files in its folder here (or copy your live copy over it).
2. In `addons-manifest.json`, bump that addon's `version`, set `date`, and
   write the changelog `note` (users see it in the update pop-up).
3. Run `./publish.ps1` — it re-zips all three add-ons, fills in `sha256`/`size`,
   moves the previously released version into `history` automatically, uploads
   everything to the rolling `addons` release, and commits + pushes.

Each add-on versions and updates independently — bump only the one you changed.
