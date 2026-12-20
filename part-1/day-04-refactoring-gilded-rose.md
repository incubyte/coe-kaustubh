# Part 1 · Day 4 — Refactoring Legacy Code Safely (Gilded Rose)

**Date completed:** 2026-12-16 · **Time spent:** ~1 h

Took the Gilded Rose kata in Ruby, wrote characterisation tests covering every
branch, refactored the messy `update_quality` in small steps with tests green
throughout (naming the smell and refactoring in each commit), and only after the
code was clean added the Conjured item feature test-first.

Code: [`code/gilded-rose/`](../code/gilded-rose/) ·
Commits: [kata commits on GitHub](https://github.com/incubyte/coe-kaustubh/commits/main/code/gilded-rose) (while the PR is open use `.../commits/coe-day-04/code/gilded-rose`)

## Success criteria

| Criterion (from the planner) | Done? | Evidence |
| --- | --- | --- |
| Explains what refactoring is and is not | Yes | [Key learnings](#what-refactoring-is-and-is-not) |
| Writes characterisation tests before changing code | Yes | commit `b253e6e` (tests) precedes all refactor commits |
| Refactors in small steps with tests green throughout | Yes | [Refactoring log](#refactoring-log) — 12 tests green every step |
| Names the smell and refactoring for each step | Yes | commit messages name smell + refactoring |
| Adds a feature test-first to cleaned code | Yes | Conjured: RED `2f97ac2` → GREEN `d98ce9e` |

## Key learnings

### What refactoring is (and is not)
Refactoring is changing the *structure* of code without changing its *behaviour* —
tests must stay green after every step. It is **not** adding features or fixing
bugs (that changes behaviour). The safety net is tests: you only refactor code you
can already prove the behaviour of.

### Characterisation tests
When code has no tests, you first write **characterisation tests** that pin down
what it does *today* — not what it should do. You run the code, observe the output,
and lock those values in. They give you the safety net to refactor behind.

### The refactored shape
`update_quality` now loops and delegates to `update_item`, which dispatches on the
item name to one small method per type, with shared `increase_quality` /
`decrease_quality` helpers that clamp quality to `0..50`:

```ruby
def update_item(item)
  return if item.name == SULFURAS        # legendary: never changes
  case item.name
  when AGED_BRIE      then update_aged_brie(item)
  when BACKSTAGE_PASS then update_backstage_pass(item)
  when CONJURED       then update_conjured(item)
  else                     update_normal(item)
  end
end
```

The deep nested `if`/`else` is gone; each rule reads on its own.

## Conjured feature (test-first)
Added only after the code was clean:
- **RED** `2f97ac2` — test: Conjured items degrade twice as fast (and 4× after expiry); failing.
- **GREEN** `d98ce9e` — added a `CONJURED` case and `update_conjured`; a new branch
  rather than editing existing ones (Open-Closed). All 15 tests green.

## Reflection
How I knew each step was safe: the characterisation tests pinned the exact
behaviour for every item type *before* I touched the code, so after each refactor
I re-ran them — green meant behaviour was unchanged. The only place behaviour was
allowed to change was the Conjured feature, and that change was driven by a new
failing test first. <Personalise: add where you were nervous and how the tests
reassured you.>

## AI use
(Claude) assistance and verified green at each
step, The refactorings and their names are standard

## Open questions
- this can be converted to some code which is refactoring of small real feature as a feat refactor is more genegous here

## Reference links
- [Gilded Rose (Coding Dojo)]()
- [Taming Legacy Code With Characterization Tests (Honeybadger)]()
- [Code Smells (Refactoring Guru)]()
- [Catalog of Refactorings (Martin Fowler)]()

## Changes after review
- _(none yet)_
