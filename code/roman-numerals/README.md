# Roman Numerals kata (Day 2)

TDD by hand in plain Ruby with RSpec — no AI completion.

## Setup
With Bundler (recommended — creates Gemfile.lock):
```bash
cd code/roman-numerals
bundle install
```
Or without Bundler:
```bash
gem install rspec
```

## Run the tests
```bash
cd code/roman-numerals
bundle exec rspec     # or just: rspec
```

## Run in irb or console
```bash
ruby -r ./roman_numerals -e "puts RomanNumerals.convert(999)"
```

## Files
- `roman_numerals.rb` — production code (written by hand, test-first)
- `spec/roman_numerals_spec.rb` — RSpec examples (written by hand)
- `Gemfile` — pins rspec; run `bundle install` to generate `Gemfile.lock`
- `.rspec` / `spec/spec_helper.rb` — optional config

## Workflow
1. Write one failing example (RED) → `rspec` → commit the failing test.
2. Minimum code to pass (GREEN) → `rspec` → commit.
3. Refactor if needed → `rspec` (still green) → commit.
4. Pick the next case with ZOMBIES and repeat.
