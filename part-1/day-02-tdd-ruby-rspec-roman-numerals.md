# Part 1 · Day 2 — TDD in Ruby with RSpec (Roman Numerals, by hand)

**Date completed:** 2026-12-11 · **Time spent:** ~3 h

Completed the Roman Numerals kata test-first in plain Ruby with RSpec, by hand
(no AI completion), driving each step with ZOMBIES and committing after every
green and every refactor so the history shows the red-green-refactor cycle.

Code & tests: [`code/roman-numerals/`](../code/roman-numerals/) ·
Warm-up: [`code/fizzbuzz/`](../code/fizzbuzz/)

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
Reminder of the acronym — **Z**ero, **O**ne, **M**any, **B**oundaries,
**I**nterfaces, **E**xceptions, **S**imple scenarios.
<In your own words: how you actually used it to pick each next case, and which
letter mattered most for this kata.>

### RSpec basics
<In your own words: describe, context, it, expect, let — what each is for.>

## Exercises

### How to run
```bash
cd code/roman-numerals
bundle install          # generates Gemfile.lock
bundle exec rspec       # or just: rspec
```
<Note your Ruby / RSpec versions here.>

### Commit history (the cycle)
Planned ZOMBIES order below — fill the `<sha>` column as you go
(`git log --oneline`), add rows if you split a step, and delete any you merge.
One row per red / green / refactor so a reviewer can see no step was skipped.

| Step | ZOMBIES case | R/G/R | Test / change | Commit |
| --- | --- | --- | --- | --- |
| 1 | One → `1` returns `"I"` | RED | first failing example | `<sha>` |
| 2 | " | GREEN | hardcode `"I"` | `<sha>` |
| 3 | Many → `3` returns `"III"` | RED | add example | `<sha>` |
| 4 | " | GREEN | generalise to `"I" * number` | `<sha>` |
| 5 | Boundary → `5` returns `"V"` | RED | add example | `<sha>` |
| 6 | " | GREEN | value→symbol table + greedy loop | `<sha>` |
| 7 | " | REFACTOR | lift table to a frozen constant | `<sha>` |
| 8 | Boundary → `4` returns `"IV"` | RED→GREEN | add `[4,"IV"]` row | `<sha>` |
| 9 | Boundary → `9` returns `"IX"` | RED→GREEN | add `[9,"IX"]` row | `<sha>` |
| 10 | Boundary → `10/40/90` | RED→GREEN | add `X/XL/XC` rows | `<sha>` |
| 11 | Boundary → `100/400/900/1000` | RED→GREEN | add `C/CD/CM/M` rows | `<sha>` |
| 12 | Many/combined → `1994` → `"MCMXCIV"` | RED→GREEN | passes with no new code | `<sha>` |
| 13 | Boundary (max) → `3999` → `"MMMCMXCIX"` | RED→GREEN | confirm upper bound | `<sha>` |
| 14 | Exception → `0`, `4000`, `-1` raise | RED→GREEN | add range guard | `<sha>` |

## Line-by-line walkthrough
<Read your own code aloud, line by line, and explain what each line does and why.
Paste your final `roman_numerals.rb` here and annotate it.>

## Reflection
<3–6 sentences, your own words. The prompted question: which ZOMBIES step found a
case you would have missed? (Hint: for most people it's a Boundary — the 4/9/40/90
subtractive cases.)>

## AI use
AI was used only for notes structure and concept explanations (ZOMBIES, the
red-green-refactor rhythm, RSpec syntax), not for the kata. All Ruby and RSpec in
`code/roman-numerals/` was written by hand with no AI completion, per the Day 2
rule.

## Open questions
- <Questions for your buddy or reviewer.>

## Reference links
- [Test Driven Development — Martin Fowler]()
- [TDD Guided by ZOMBIES — James Grenning]()
- [RSpec Documentation]()
- [Roman Numerals Kata — Coding Dojo]()

## Changes after review
- _(none yet)_
