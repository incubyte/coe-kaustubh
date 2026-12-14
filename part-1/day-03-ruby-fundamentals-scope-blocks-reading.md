# Part 1 · Day 3 — Ruby Fundamentals by Hand (Scope, Blocks, Reading Code)

**Date completed:** YYYY-MM-DD · **Time spent:** ~<fill in> h

Studied Ruby scope, blocks/procs/lambdas and core collection methods, then solved
4–6 Exercism Ruby exercises by hand (no AI), predicting tricky output before
running and reading an unfamiliar gem method.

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
<In your own words: how each handles `return` and argument count. Lambda checks
arity and `return`s from itself; proc is lenient and `return`s from the enclosing
method.>

### Collection methods
<In your own words: each, map, select, reduce, each_with_object — what each returns
and when you reach for it.>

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
AI used only for concept explanations and this template, not for solving the
Exercism exercises or writing the predictions. All solutions written by hand.

## Open questions
- <Questions for your buddy or reviewer.>

## Reference links
- [Assignment and Local Variable Scope (Ruby Docs)]()
- [Proc and Lambda (Ruby Docs)]()
- [Ruby Track (Exercism)]()

## Changes after review
- _(none yet)_
