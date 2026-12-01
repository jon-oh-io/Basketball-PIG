# Office Basketball PIG Tracker

A tracker for the office PIG game. The page is hosted on GitHub Pages; games and players live in Supabase
(project **office-pig** ## Logging games and players
Use the "Add a game" and "Add a player" forms on the page. Saves are instant for everyone; other people's games
show up when they reload or come back to the tab.

- **Winner finished with:** how many letters the winner had when the game ended (none = clean sweep, P, or P-I).
- **Beat:** everyone else who played. Games with 3+ players count as a win over each loser in head-to-heads.

## Fixing a mistake
The page can only add, not edit or delete (so nobody can wipe the log). To fix or remove a game or player, open the
office-pig project in Supabase → Table Editor → `games` or `players`, and edit or delete the row there.

## How it's set up
- `schema.sql` is the full database setup: tables and the rules (row level security). The player list starts empty: add players from the page.
- The page talks to Supabase with the project's **publishable** key, which is designed to be public. The database
  rules are what protect the data: anyone can read and insert; inserts are checked (known players only, winner not
  among the losers, letters 0–2, no future dates); updates and deletes are blocked.
- Free-tier Supabase projects pause after a week with no activity. If the page says it can't load games,
  restore the project from the Supabase dashboard.

local storage only (separate from the foosball page's token), and is used for both games and players.

## What's on the page
- **Top stats:** longest win streak (marked Active if still running), Clean sweeps (most wins without a letter),
  Top rivalry (most-played pair; click to open it) and Hot hand (best record over the last 10 games).
- **Leaderboard:** games, wins, losses, win %, sweeps, comebacks (wins on P-I) and streak. Ranked by win % once
  a player has 5 games; anyone with fewer is listed as provisional (change `MIN_GAMES` in `index.html`).
- **Head-to-head:** pick any two players (or click a name on the leaderboard). Counts games where one of them beat
  the other. Link straight to a matchup with `#Jon-vs-Josh` at the end of the URL.
- **Recent games:** the last 5 games, with "Show all" (change `SHOW_GAMES` in `index.html`).
