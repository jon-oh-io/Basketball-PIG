# Office Basketball PIG Tracker

A static tracker for the office PIG game, hosted on GitHub Pages. No server, no database: all game data lives in `pig-games.js`.

## Adding a player
Use the "Add a player" form on the page (with a token saved, it commits for you), or open `pig-players.js`,
add the name in quotes followed by a comma just above `// NEW PLAYERS ABOVE THIS LINE`, and commit:

```js
  "Sarah",
```

## Adding a game

**Option 1: edit the file (always works)**
Open `pig-games.js`, add a line above `// NEW GAMES ABOVE THIS LINE`, and commit.
Add games in the order they're played: games on the same day are ordered by their position in the file,
which is what streaks and Hot hand use.

```js
  { date: "2026-12-01", winner: "Jon", letters: 1, losers: ["Josh", "Jimmy"] },
```

- `letters`: how many letters the winner had when the game ended (0 = clean sweep, 1 = P, 2 = P-I).
- `losers`: everyone else who played. Games with 3+ players count as a win over each loser in head-to-heads.

**Option 2: from the web page**
Fill in the "Add a game" form. Without a token, the page shows you the exact line to paste into `pig-games.js`.
With a token saved (see below), it commits the line for you and the site updates in about a minute.

### Optional: one-click saving
1. GitHub → Settings → Developer settings → Fine-grained tokens → Generate new token.
2. Repository access: **Only this repository**. Permissions: **Contents → Read and write**.
3. On the page, open "Save straight to GitHub", paste the token, click **Save token**.
The token is kept in that browser's local storage only (separate from the foosball page's token), and is used for both games and players.

## What's on the page
- **Top stats:** longest win streak (marked Active if still running), Clean sweeps (most wins without a letter),
  Top rivalry (most-played pair; click to open it) and Hot hand (best record over the last 10 games).
- **Leaderboard:** games, wins, losses, win %, sweeps, comebacks (wins on P-I) and streak. Ranked by win % once
  a player has 5 games; anyone with fewer is listed as provisional (change `MIN_GAMES` in `index.html`).
- **Head-to-head:** pick any two players (or click a name on the leaderboard). Counts games where one of them beat
  the other. Link straight to a matchup with `#Jon-vs-Josh` at the end of the URL.
- **Recent games:** the last 5 games, with "Show all" (change `SHOW_GAMES` in `index.html`).
