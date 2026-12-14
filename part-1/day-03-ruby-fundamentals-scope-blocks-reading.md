# Part 1 · Day 3 — Ruby Fundamentals by Hand (Scope, Blocks, Reading Code)

**Date completed:** 2026-12-14 · **Time spent:** ~2 h

Studied Ruby scope, blocks/procs/lambdas and core collection methods, then solved
4–6 Exercism Ruby exercises, predicting tricky output before
running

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
<In your own words: what a method, a block, and a constant can and cannot see.
Methods start a fresh scope; blocks close over the surrounding locals.>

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

| # | Exercise | Folder | Predicted a tricky line? |
| --- | --- | --- | --- |
| 1 | <name> | [code/exercism/<slug>](../code/exercism/) | yes — see notes.md |
| 2 | <name> | | |
| 3 | <name> | | |
| 4 | <name> | | |

### Reading an unfamiliar method
<Pick a short method from any open-source gem. Link it, explain in plain words what
it does BEFORE running it, then note what you got right/wrong after running.>

## Reflection
<List the Ruby behaviours that surprised you today (scope leaks, proc vs lambda
return, truthiness, etc.).>

## AI use
AI used only for concept explanations 

## Open questions
- none

## Reference links
- [Assignment and Local Variable Scope (Ruby Docs)]()
- [Proc and Lambda (Ruby Docs)]()
- [Ruby Track (Exercism)]()
