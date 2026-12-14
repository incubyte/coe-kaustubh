# Exercism Ruby exercises (Day 3)

4–6 Ruby exercises solved **by hand, no AI**. One folder per exercise.

## Per-exercise layout
```
code/exercism/
  _template/            # copy this for each new exercise
    solution.rb         # your solution (write by hand)
    solution_spec.rb    # the exercise's tests (paste from Exercism, or write)
    notes.md            # output predictions + what you got wrong
  <exercise-slug>/      # e.g. two-fer, high-scores, matching-brackets
    solution.rb
    solution_spec.rb
    notes.md
```

## Add an exercise
```bash
cp -r code/exercism/_template code/exercism/<exercise-slug>
# write solution.rb by hand; drop the exercise's tests into solution_spec.rb
cd code/exercism/<exercise-slug>
rspec solution_spec.rb        # or: ruby solution.rb
```

## The Day 3 exercise rule
For each exercise, before running a tricky line, **predict its output** in
`notes.md`, then run and record where you were wrong.
