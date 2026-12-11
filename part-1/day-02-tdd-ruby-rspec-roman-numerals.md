# Part 1 · Day 2 — TDD in Ruby with RSpec (Roman Numerals, by hand)

**Date completed:** YYYY-MM-DD · **Time spent:** ~<fill in> h

Completed the Roman Numerals kata test-first in plain Ruby with RSpec, by hand
(no AI completion), driving each step with ZOMBIES and committing after every
green and every refactor so the history shows the red-green-refactor cycle.

Code & tests: [`code/roman-numerals/`](../code/roman-numerals/)

## Success criteria

| Criterion (from the planner) | Done? | Evidence |
| --- | --- | --- |
| Follows red-green-refactor without skipping steps | Yes / Partly / No | [Commit history](#commit-history-the-cycle) |
| Chooses the next test using ZOMBIES | Yes / Partly / No | [Key learnings → ZOMBIES](#zombies-choosing-the-next-test) · commit table |
| Writes clear RSpec examples | Yes / Partly / No | [spec/roman_numerals_spec.rb](../code/roman-numerals/spec/roman_numerals_spec.rb) |
| Completes the kata by hand with a readable test-first commit history | Yes / Partly / No | [Commit history](#commit-history-the-cycle) |
| Explains every line of own code | Yes / Partly / No | [Line-by-line walkthrough](#line-by-line-walkthrough) |

## Key learnings

### Red-green-refactor (why the test comes first)
<In your own words: what each step is, and why writing the test first changes how
you design the code.>

### ZOMBIES (choosing the next test)
<In your own words. Zero, One, Many, Boundaries, Interfaces, Exceptions, Simple
scenarios — note how you used it to pick each next case.>

### RSpec basics
<In your own words: describe, context, it, expect, let — what each is for.>

## Exercises

### How to run
```bash
cd code/roman-numerals
rspec            # or: bundle exec rspec
```
<Note your Ruby / RSpec versions here.>

### Commit history (the cycle)
Fill this in as you go — one row per step, so a reviewer can see no steps were
skipped. Get SHAs with: `git log --oneline`.

| Step | Z-O-M-B-I-E-S case | R/G/R | Test added / change | Commit |
| --- | --- | --- | --- | --- |
| 1 | Zero → `0` returns "" | RED | first failing example | `<sha>` |
| 2 | " | GREEN | minimal code to pass | `<sha>` |
| 3 | One → `1` returns "I" | RED | ... | `<sha>` |
| ... | | | | |

## Line-by-line walkthrough
<Read your own code aloud, line by line, and explain what each line does and why.
Paste the final code here or walk through it section by section.>

## Reflection
<3–6 sentences, your own words. The prompted question: which ZOMBIES step found a
case you would have missed?>

## AI use
AI was used only for notes structure and concept explanations, not for the kata.
All Ruby and RSpec in `code/roman-numerals/` was written by hand with no AI
completion, per the Day 2 rule.

## Open questions
- <Questions for your buddy or reviewer.>

## Reference links
- [Test Driven Development — Martin Fowler]()
- [TDD Guided by ZOMBIES — James Grenning]()
- [RSpec Documentation]()
- [Roman Numerals Kata — Coding Dojo]()

## Changes after review
- _(none yet)_
