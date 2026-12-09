# Changelog

All notable changes to this project will be documented in this file.

## [1.2.2] - 2026-12-09

### Changed
- Picks up game-common 1.26.0: countdowns and timers measure fractions of a
  second (a round ends on time), and in the board zoom several short drags
  add up.

## [1.2.1] - 2026-12-09

### Changed
- Picks up game-common 1.25.0: thick lines from the Display setting reach
  more boards, the board zoom keeps clue bands on every side, and board
  refreshes go through the screen.

## [1.2.0] - 2026-12-09

### Added
- Records (menu → Records): puzzles solved, best time per board and
  difficulty and the streak of days with a puzzle solved, without a hint
  or the solution.
- The Dashboard marks the Daily Challenge done once today's puzzle is
  solved, rather than as soon as it is opened.

### Changed
- Picks up game-common 1.24.0: the shared Display setting (larger text,
  thicker grid lines, landscape controls on the left), Records and Daily
  Challenge solves, board zoom where cells are small.


## [1.1.10] - 2026-12-09

### Fixed
- With "Warn if unsolvable" on (the default), each jump shows at once: the
  solvability check (up to a second on an e-reader) now runs after the board
  and status line are repainted, and the warning appears when it is done.
  The check of a restored game no longer runs after the screen has closed.

### Changed
- Picks up game-common 1.23.0: timers and play time stop while the reader
  sleeps, and a saved game that can no longer be read offers to start a new
  one instead of keeping the game from opening.


## [1.1.9] - 2026-12-09

### Changed
- Picks up game-common 1.22.1: the category table knows the games released
  on 2026-11-30. No change to this game.

## [1.1.8] - 2026-11-30

### Changed
- Picks up game-common 1.22.0: grid topology and hexagon drawing for the new
  board variants, and the Daily Challenge's board of the day. No change to
  this game.

## [1.1.7] - 2026-11-24

### Changed
- Picks up game-common 1.20.0: a deferred action no longer runs once the
  game is closed or a new game has started, and the game is saved a few
  seconds after a move instead of after every one, and at once on close,
  suspend or power-off.

## [1.1.6] - 2026-11-24

### Changed
- Picks up game-common 1.19.0: with the Dashboard installed, the title bar's
  close icon becomes a house that goes back to it.

## [1.1.5] - 2026-11-24

### Changed
- Picks up game-common 1.18.0: a status line cut off with "…" opens in full
  when tapped, so a long hint can be read.

## [1.1.4] - 2026-11-18

### Changed
- Picks up game-common 1.17.0 (a board redraw fix used by chess, binairo and
  tatami; no change in this game).

## [1.1.3] - 2026-11-12

### Changed
- Picks up game-common 1.16.0: games for two readers (new Two readers
  category) and the shared Start / Join dialog.

## [1.1.2] - 2026-11-04

### Fixed
- A game no longer crashes when an outdated plugin is installed alongside:
  shared modules left behind by an older plugin are replaced by this
  plugin's own copy instead of being used as they are.

## [1.1.1] - 2026-11-04

### Changed
- Uses less memory: the game loads when you open it, not when KOReader
  starts, so it no longer takes memory or startup time while unplayed.
- Uses less memory: the puzzle bank and solver tables load when needed and
  are freed when the game closes.

## [1.1.0] - 2026-11-04

### Changed
- A hint never searches for more than about 2.5 s on an e-reader (it could
  take 5 s on a Kobo), and shows a progress bar when it takes a moment. In
  the rare position it can't settle in that time, it says "Can't tell
  quickly" and offers "Think longer" (up to 6 s, with a progress bar).
- The "Warn if unsolvable" check after each jump is capped at about 1 s,
  and when a saved game is reopened it runs once the board is on screen
  instead of delaying the opening.
- Finding the last solvable position to go back to is capped at 1.5 s.

## [1.0.3] - 2026-11-03

### Changed
- Picks up game-common 1.11.0: the shared on-screen keyboard (where used)
  gives every key the same letter size, and the no-repeat history helper.

## [1.0.2] - 2026-11-02

### Changed
- Picks up game-common 1.10.0: the shared Tools → Games menu also lists
  the games' new "· multiplayer" entries under Party & quiz.

## [1.0.1] - 2026-11-02

### Changed
- Listed under **Tools → Games**, grouped by category, instead of its own
  entry in the Tools menu (game-common 1.9.1).

## [1.0.0] - 2026-11-02

### Added
- First release: the classic peg solitaire. Jump a peg over a neighbour into
  the empty hole behind it, the jumped peg comes off; finish with one peg in
  the goal hole.
- Five boards: English (33 holes), French (37), triangles of 15 and 21 holes
  (six jump directions) and a 5×5 square.
- 35 puzzles: the full boards from their solvable starting holes (the French
  board's centre start has no one-peg finish, so its full-board puzzles start
  elsewhere) and classic figures — Cross, Plus, Fireplace, Pyramid, Up arrow,
  Diamond, Double cross, Heart, Star… Every puzzle is checked solvable by the
  offline solver and ships with a solution. Grouped by peg count: Easy (up to
  12), Medium (up to 24), Hard.
- Tap a peg, then one of the ringed holes it can jump into. Undo, Redo,
  Restart, pegs counter, timer and auto-save.
- End of game with the traditional rating (Genius, Excellent, Very good,
  Good, Fair, Beginner).
- Hint (two taps: mark the peg and its destination, then play it): always a
  jump that keeps the puzzle solvable from the current position, worked out
  by an on-device solver with a strict budget. When the position can no
  longer be solved, or the solver can't tell in time, it says so and offers
  to go back to the last position known to be solvable (or to think longer).
- "Warn if unsolvable" option: a quick check after each jump.
- Show solution: step through a solution from the start, forwards and back.
- "New game" opens the next unsolved puzzle of the board; a puzzle picker
  with solved marks and best results; a Daily Challenge.
