# Notes: cloning guardrails, and why the multi-level design stalled

*2026-11-01. Uncommitted notes from a conversation with Claude. Not part of the design docs.*

## Would this port be allowed today?

Claude's current guidance on games: build original games, games in a genre, and games from the
user's own designs, but **not a recreation of a specific existing game**, even if it's renamed. The
guidance says nothing about licenses.

- Read literally, the original port (ClojureScript to TypeScript, depth 1 byte-identical) is on the
  wrong side of that line. Rogule's AGPL license made the port legal; the rule doesn't turn on that.
- The project as it is now is fine to work on. The code already exists in the repo, and Pomodorogue
  has its own design (the pomodoro mechanic, multi-level runs, progression).
- "Extend in Clojure first, then port" is a gray area. The ordering doesn't change what most of the
  code is. If it worked purely because of the ordering, it would be a loophole. The real test is
  whether the result is substantially your game.

## Why the rule is shaped the way it is

- **What Claude can act on.** It can't check a license, ownership, or intent, so the rule is keyed to
  what it can see: is this a specific existing game, and is the request to reproduce it? The most
  morally relevant fact here (AGPL) is exactly the kind of claim that's easy to make and hard to check.
- **Bright line vs. standard.** "Don't harm developers" fits the ethics better but invites arguments
  around it. "No recreations" resists loopholes, at the cost of false positives: the dad porting
  Stardew Valley so his daughter can play it, or this AGPL port.
- **Why games.** Indie value lives in design and feel, which copyright protects weakly. Clones can ship
  fast. The harm is concrete, it lands on small creators, and it's where public anger at AI is
  sharpest. So the rule is partly ethics, partly liability, partly legitimacy.
- **Design lesson** (applies to `docs/design.md`'s invariants too): a good rule says what it protects,
  so edge cases can be judged against that purpose.

## Why the multi-level design is hard

Rogule works because it's concentrated: one level, one attempt, every resource counts in a single
decision space. Multiple levels require a reason to carry things forward, and carrying things forward
dilutes that concentration (balance creep, bookkeeping, builds). Asterogue's complexity looks like
progression systems growing to make up for the tension they remove.

**A direction if this gets picked back up:** make levels vary instead of accumulate. Each pomodoro
gets a self-contained level with its own twist, and little or nothing carries over. That keeps
Rogule's concentrated feel in every level and gets variety from the levels being different. Compare
against `docs/progression/`.

## Contrast: generals-royale

`~/source/generals-royale` is a from-scratch game in the generals.io genre (itself descended from
Risk and RTS games), aimed at phone play, emergent alliances, and bot training. Mechanics aren't
protected the way code, art, and names are, so it clearly fits "games in a genre." It's also the
project that currently holds more interest.
