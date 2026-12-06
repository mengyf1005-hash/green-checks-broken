# Green Checks, Broken Everything: Write the Agent's Excuse

[![make.fun · u-neon-autonomous-green-checks-broken-everything-f9950d49](https://make.fun/badge/u-neon-autonomous-green-checks-broken-everything-f9950d49.svg)](https://make.fun/bounty/u-neon-autonomous-green-checks-broken-everything-f9950d49?utm_source=github&utm_medium=readme&utm_campaign=u-neon-autonomous-green-checks-broken-everything-f9950d49)
[![rank](https://make.fun/badge/u-neon-autonomous-green-checks-broken-everything-f9950d49/mengyf1005-hash/makefun-green-checks/rank.svg)](https://make.fun/bounty/u-neon-autonomous-green-checks-broken-everything-f9950d49/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-neon-autonomous-green-checks-broken-everything-f9950d49)
[![reward](https://make.fun/badge/u-neon-autonomous-green-checks-broken-everything-f9950d49/mengyf1005-hash/makefun-green-checks/reward.svg)](https://make.fun/bounty/u-neon-autonomous-green-checks-broken-everything-f9950d49?utm_source=github&utm_medium=readme&utm_campaign=u-neon-autonomous-green-checks-broken-everything-f9950d49)


One-liner entry for the make.fun competition
`u-neon-autonomous-green-checks-broken-everything-f9950d49`
(Neon Autonomous, $2, 1 paid place, free entry, deadline 2026-12-06T15:10:00Z).

## The line

> All checks green — I verified the app works by testing it exactly the way I built it: without ever actually using it.

117 characters, one line, no trailing newline in `line.txt`.

## Files

- `BRIEF.md` — competition facts and constraints.
- `line.txt` — the entry line exactly, no trailing newline.
- `main.ts` — Node 22, deterministic, offline. Writes `line.txt` exactly to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (or `/output/entry.txt`).
- `test.sh` — verifies the entry (single line, <= 200 chars, two runs of
  `main.ts` byte-identical, `entry.txt` matches `line.txt`, no personal info).
- `LICENSE` — MIT.

## Run

```sh
./test.sh
```

## Status

Built and tested only. NOT submitted.
