# Journal Save Regression Checklist

Run these checks against the single-slot `user://save.json` flow before release.

## Cases

- [ ] **Normal save and Continue round trip**
  - Save a game after discovering one or more journal entries, return to the title menu, then select Continue.
  - **Expected:** The saved scene loads; all saved story flags retain their values; journal entries reappear in their original discovery order.

- [ ] **Existing save with no journal field**
  - Continue from a valid pre-journal save containing `version`, `scene`, and `flags`, but no `journal_entries`.
  - **Expected:** The scene and flags load exactly as before; the journal is empty; Continue succeeds without an error.

- [ ] **New Game reset**
  - Discover entries and set story flags, then choose New Game.
  - **Expected:** Story flags are cleared, the journal is empty, and the current scene resets to `res://scenes/game.tscn`.

- [ ] **Discovering the same entry twice**
  - Call `Journal.discover()` twice with the same entry ID, then save and Continue.
  - **Expected:** The journal contains that ID once only, before and after the round trip.

- [ ] **Malformed journal data**
  - Continue from an otherwise valid save whose `journal_entries` is not an array, or contains non-string, empty, or duplicate values.
  - **Expected:** The saved scene and flags still load. A non-array journal restores as empty; invalid values are ignored; duplicate string IDs are retained once in first-seen order.
