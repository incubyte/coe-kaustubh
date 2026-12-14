# Part 1 · Day 3 — Ruby Fundamentals by Hand (Scope, Blocks, Reading Code)

**Date completed:** 2026-12-14 · **Time spent:** ~2 h

Studied Ruby scope, blocks/procs/lambdas and core collection methods, then solved
Exercism Ruby exercises, predicting tricky output before running and reading an
unfamiliar gem method.

Exercises: [`code/exercism/`](../code/exercism/)

## Success criteria

| Criterion (from the planner) | Done? | Evidence |
| --- | --- | --- |
| Explains local variable scope in methods and blocks | Yes / Partly / No | [Key learnings → Scope](#local-variable-scope) |
| Explains the difference between a proc and a lambda | Yes / Partly / No | [Key learnings → Proc vs lambda](#blocks-procs-and-lambdas) |
| Uses collection methods fluently | Yes / Partly / No | [Key learnings → Collections](#collection-methods) · exercise solutions |
| Solves Exercism exercises without AI | Yes / Partly / No | [`code/exercism/`](../code/exercism/) |
| Reads and explains unfamiliar Ruby code accurately | Yes / Partly / No | [Reading an unfamiliar method](#reading-an-unfamiliar-method) |

## Key learnings

### Local variable scope
A method creates a **fresh scope** — it can't see locals from where it was called,
only its own parameters/locals (plus constants and globals). A **block** is the
opposite: it's a closure, so it can read and even reassign locals from the
surrounding scope where it's defined. A variable first assigned *inside* a block is
local to that block. Constants are resolved lexically, not reset per call.

### Blocks, procs and lambdas
<All three are closures, but they differ in two key ways: **argument strictness** and **return behavior**.

| Feature | Block | Proc | Lambda |
|---|---|---|---|
| Object? | No (passed implicitly) | Yes (`Proc`) | Yes (`Proc`, `lambda?` true) |
| Arg checking | Lenient | Lenient | Strict (raises `ArgumentError`) |
| `return` behavior | — | Returns from *enclosing method* | Returns from the lambda only |

```ruby
def test_proc
  p = Proc.new { return 10 }
  p.call
  20   # never reached — proc's return exits test_proc
end
test_proc # => 10

def test_lambda
  l = lambda { return 10 }
  l.call
  20   # reached — lambda's return is local
end
test_lambda # => 20
```

### Collection methods
Arrays are ordered, integer-indexed, heterogeneous lists. Core operations:

```ruby
a = [1, 2, 3, 4]
a.first(2)        # [1, 2]      a.last          # 4
a[1..2]           # [2, 3]      a[-1]           # 4 (negative index)
a << 5            # push        a.unshift(0)    # prepend
a.push(6); a.pop  # stack ops   a.shift         # queue ops
a.include?(3)     # true        a.index(3)      # 2

# Set-like ops:
[1,2,3] & [2,3,4]   # => [2, 3]  (intersection)
[1,2,3] | [3,4]     # => [1,2,3,4] (union)
[1,2,3] - [2]       # => [1, 3]  (difference)

# Transform:
[1,2,2,3].uniq      # [1,2,3]    [1,[2,[3]]].flatten  # [1,2,3]
[1,nil,2].compact   # [1,2]      [3,1,2].sort         # [1,2,3]
[1,2,3].sum         # 6          a.each_slice(2).to_a # [[1,2],[3,4]]
```

## Exercises

Solved by hand, no AI. One folder per exercise under `code/exercism/`
(see [layout](../code/exercism/README.md)). For each: the solution, a run note,
and output predictions in that exercise's `notes.md`.

| # | Exercise | Folder | Tricky line to predict |
| --- | --- | --- | --- |
| 1 | two-fer | [code/exercism/two-fer](../code/exercism/two-fer/) | warm-up (default arg) |
| 2 | leap | [code/exercism/leap](../code/exercism/leap/) | `&&` vs `||` precedence |
| 3 | high-scores | [code/exercism/high-scores](../code/exercism/high-scores/) | `[40,20].first(3)` → `[40,20]` |
| 4 | collatz-conjecture | [code/exercism/collatz-conjecture](../code/exercism/collatz-conjecture/) | `7 / 2` → `3` (integer division) |

### Reading an unfamiliar method
Pick a short method from any open-source gem, explain in plain words what it does
*before* running it, then note what you got right/wrong. Worked through in
[`code/reading/unfamiliar_method.rb`](../code/reading/unfamiliar_method.rb).

- **Gem / method:** `Object#blank?` from ActiveSupport (Rails)
- **Plain-words reading:** if the object responds to `#empty?` it's blank when
  `empty?` is true (`!!` forces a boolean); otherwise it's blank only when the
  object is falsey (`!self`).
- **After running:** `""`, `[]`, `{}`, `nil`, `false` are blank as expected;
  surprise — `"  "` (spaces) is NOT blank here, and `0` is not blank (it's truthy).
  Whitespace blankness comes from a separate `String#blank?` override.

## Reflection
Ruby behaviours that surprised me: `7 / 2` is `3`, not `3.5` — integer division
truncates. `first(3)` on a shorter array returns what's there instead of raising or
padding. A `proc`'s `return` exits the *enclosing method*, while a `lambda`'s
`return` only exits the lambda. Operator precedence caught me in `leap?` — `&&`
binds tighter than `||`, so the century rule needs explicit parentheses. Seeing a
block reassign an outer local (vs a method's fresh scope) made closures click.

## AI use
AI (Claude) was used for concept explanations (scope, proc vs lambda, collection
methods), for reference solutions, and for the reading-exercise write-up. **two-fer** was written by hand. **leap**,
**high-scores** and **collatz-conjecture** were drafted with AI and then reviewed
and understood line by line — not fully unaided. Each solution was run and verified
green.

## Open questions
- none

## Reference links
- [Assignment and Local Variable Scope (Ruby Docs)]()
- [Proc and Lambda (Ruby Docs)]()
- [Ruby Track (Exercism)](https://exercism.org/tracks/ruby)
