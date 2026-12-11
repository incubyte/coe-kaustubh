# FizzBuzz (Day 2 warm-up)

A gentle TDD warm-up before the graded Roman Numerals kata. By hand, no AI.

## Run
```bash
cd code/fizzbuzz
bundle install      # or: gem install rspec
bundle exec rspec
```

## ZOMBIES roadmap
- One: `say(1)` -> `"1"`, `say(2)` -> `"2"`
- Boundary: `say(3)` -> `"Fizz"`
- Boundary: `say(5)` -> `"Buzz"`
- Boundary: `say(15)` -> `"FizzBuzz"`

Red -> Green -> Refactor, commit each step.
