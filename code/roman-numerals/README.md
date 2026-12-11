# Roman Numerals kata (Day 2)

TDD by hand in plain Ruby with RSpec — no AI completion.

## Setup
```bash
gem install rspec          # if not already installed
```

## Run the tests
```bash
cd code/roman-numerals
rspec                      # watch RED -> GREEN as you go
```

## Files
- `roman_numerals.rb` — production code (written by hand, test-first)
- `spec/roman_numerals_spec.rb` — RSpec examples (written by hand)
- `.rspec` / `spec/spec_helper.rb` — optional config

## Workflow
1. Write one failing example (RED) → `rspec` → commit the failing test.
2. Minimum code to pass (GREEN) → `rspec` → commit.
3. Refactor if needed → `rspec` (still green) → commit.
4. Pick the next case with ZOMBIES and repeat.
