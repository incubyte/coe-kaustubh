# Part 1 · Day 5 — Object-Oriented Design with Sandi Metz

**Date completed:** 2026-12-18 · **Time spent:** ~3 h

Studied object-oriented design with Sandi Metz: single responsibility, managing
dependencies, the Open-Closed Principle and Tell-Don't-Ask, then refactored the
Gilded Rose conditionals toward small objects with tests green throughout.

Code: [`code/gilded-rose/`](../code/gilded-rose/)

## Success criteria

| Criterion (from the planner) | Done? | Evidence |
| --- | --- | --- |
| Explains single responsibility and dependency management in Ruby | Yes | [Key learnings → SRP & dependencies](#single-responsibility--managing-dependencies) |
| Gives a clear OCP example from own work | Yes | [OCP example from my own work](#ocp-example-from-my-own-work) |
| Refactors conditionals into small objects with tests green | Yes | [`code/gilded-rose/updaters/`](../code/gilded-rose/updaters/) · 15 tests green |
| Explains when duplication is better than a wrong abstraction | Yes | [Reflection](#reflection) |

## Watched / read
- **Watch:** *All the Little Things* — Sandi Metz refactoring Gilded Rose into small objects.
- **Read:** *Practical Object-Oriented Design in Ruby* (POODR) — single responsibility and managing dependencies.

## Key learnings

### Single responsibility & managing dependencies
SRP means a class has one reason to change — it does one job. In my refactor each
updater owns exactly one item kind's rules, so a change to backstage behaviour only
touches `BackstagePassUpdater`. Managing dependencies means depending on behaviour,
not concrete classes, and keeping the points where one object knows about another
few and explicit: `GildedRose` depends only on "something that responds to
`#update`", and `UpdaterFactory` is the single place that knows which concrete
class maps to which item name.

### Open-Closed Principle
add behaviour by **adding code, not changing working code**.
Eg. ReportPrinter that only knows a Formatter interface. To add PDF output, you write a new PdfFormatter class and plug it in. ReportPrinter doesn't change, so it stays closed, but the system still gains a new feature, so it's open.

### Tell, Don't Ask
Put behaviour **next to the data it uses** — tell an object to do the work instead
of pulling its data out and deciding for it.

```ruby
# Ask (before): the caller inspects the item, then decides
if item.name == "Aged Brie" && item.quality < 50
  item.quality += 1
end

# Tell (after): the right object does the work itself
UpdaterFactory.for(item).update
```

## Exercise — refactor Gilded Rose toward small objects

Compare the Day 4 Gilded Rose with Sandi Metz's approach and refactor once more
toward small objects (one object per item kind), keeping tests green at every step.

Done: the Day 4 `case` statement is replaced by one small object per item kind.
`GildedRose#update_quality` now just does
`items.each { |i| UpdaterFactory.for(i).update }`; each rule lives in its own
updater under [`code/gilded-rose/updaters/`](../code/gilded-rose/updaters/), with a
shared `ItemUpdater` base for the clamp helpers. The same characterisation spec
stayed green (15 examples) — behaviour unchanged.

Commit history (small steps, tests green):
[kata commits on GitHub](https://github.com/incubyte/coe-kaustubh/commits/coe-day-05-small-objects/code/gilded-rose)

### OCP example from my own work
Payment Gateway integration using Adapter pattern make it extendable in flow and more maintainable

## Reflection
When is duplication cheaper than the wrong abstraction?
```
def calculate_total(items, promo: nil, is_admin: false, tax_exempt: false, override_total: nil)
  return override_total if is_admin && override_total

  subtotal = items.sum(&:price)
  subtotal -= promo.discount(subtotal) if promo && !is_admin
  tax = tax_exempt ? 0 : subtotal * 0.18
  subtotal + tax
end
```

## AI use
 - starting through and summerize
## Open questions
- none



## Reference links
- [All the Little Things (Sandi Metz — RubyEvents)]()
- [Practical Object-Oriented Design in Ruby, 2nd Ed (Sandi Metz — O'Reilly)]()
- [The Open-Closed Principle (Robert C. Martin)]()
- [Tell, Don't Ask (Martin Fowler)]()

## Changes after review
- _(none yet)_
