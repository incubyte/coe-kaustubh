# Part 1 · Day 2 — TDD in Ruby with RSpec (Roman Numerals, by hand)

**Date completed:** 2026-12-11 · **Time spent:** ~3 h

Completed the Roman Numerals kata test-first in plain Ruby with RSpec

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
Red: write a small failing test. Green: write the least code to pass it. 
Refactor: clean up with the test still green. Writing the test first fixes what the code does
(name, input, output) before how, so I only build what a test asks for and always
have a safety net before changing anything.

### ZOMBIES (choosing the next test)
Reminder of the acronym — **Z**ero, **O**ne, **M**any, **B**oundaries,
**I**nterfaces, **E**xceptions, **S**imple scenarios.
I went One (1→I) and Many (3→III) first, then **Boundaries** mattered most: the
subtractive cases (4→IV, 9→IX, 40/90...) broke naive repetition and forced the
value→symbol table. Exceptions (0, 4000, negatives) fixed the valid range last.

### RSpec basics
`describe` groups examples for one thing (`.convert`); `context` groups examples
for a shared situation; `it` is one example (one behaviour); `expect(x).to eq(y)`
asserts a value, and `expect { ... }.to raise_error(...)` asserts an error; `let`
is lazy, memoized shared setup (not needed here — each example is a one-liner).

## Exercises

### How to run
```bash
cd code/roman-numerals
bundle install          # generates Gemfile.lock
bundle exec rspec       # or just: rspec
ruby -r ./roman_numerals -e "puts RomanNumerals.convert(3)"
```
Ruby 3.4.3, RSpec 3.14.0

### Commit history (the cycle)
[kata commits on GitHub](https://github.com/incubyte/coe-kaustubh/commits/main/code/roman-numerals).

## Line-by-line walkthrough
- `VALID_RANGE = 1..3999` — range Roman numerals can represent (no zero, max 3999).
- `PAIRS = [...].freeze` — value→symbol pairs, descending, with subtractive pairs
  (CM/CD/XC/XL/IX/IV) so one loop handles them; frozen so the constant isn't mutated.
- `raise ArgumentError ... unless number.is_a?(Integer) && VALID_RANGE.cover?(number)`
  — reject non-integers and out-of-range input before doing any work.
- `PAIRS.each_with_object(String.new) do |(value, symbol), result|` — walk the table,
  building the result string; destructure each pair into `value` and `symbol`.
- `count, remaining = remaining.divmod(value)` — how many times `value` fits (`count`)
  and the leftover (`remaining`) in one step, threaded into the next iteration.
- `result << symbol * count` — append the symbol that many times (e.g. `"X" * 3`).

## Reflection
The Boundary step found the case I'd have missed. Repeating letters works to 3 but
silently gives "IIII" for 4; writing the 4→IV test first exposed that and pushed me
to the descending value→symbol table, where the subtractive pairs are just more
rows. The shift was trusting the smallest failing test to tell me what to build
next instead of designing the whole algorithm up front.

## AI use
AI was used only for notes structure and concept explanations (ZOMBIES, the
red-green-refactor rhythm, RSpec syntax)

## Open questions
- None for now 

## Open TODO or WIP
- added a fizzbizz kata as well for more practice

## Reference links
- [Test Driven Development — Martin Fowler]()
- [TDD Guided by ZOMBIES — James Grenning]()
- [RSpec Documentation]()
- [Roman Numerals Kata — Coding Dojo]()

## Changes after review

