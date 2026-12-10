# Extreme Programming (XP) — Summary

Source: Martin Fowler, _Extreme Programming_ (bliki) — https://martinfowler.com/bliki/ExtremeProgramming.html

## What XP is

Extreme Programming is a software development methodology developed mainly by Kent
Beck. It was one of the first agile methods and the dominant one in the late 1990s
and early 2000s, before Scrum overtook it in popularity. Its defining idea is to
take practices that are known to be good and push them to the "extreme": if code
review is good, review continuously (pair programming); if testing is good, test
all the time (test-driven development); if integration is good, integrate many
times a day (continuous integration).

## Origins

Kent Beck developed XP while consulting on Smalltalk projects in the late 1980s and
early 1990s. The full set of practices was first used together on the C3 project,
where Martin Fowler worked alongside Beck. The name and the method were described
later — first on the WikiWikiWeb, then in a series of books. Teams that picked up
the approach from that written description showed it could work outside its
original setting.

## Values

Beck frames XP as a progression from broad, abstract **values**, through
**principles**, down to concrete **practices**. The commonly cited values are:

- **Communication** — keep knowledge flowing across the team instead of siloed.
- **Simplicity** — build the simplest thing that works today; don't over-engineer.
- **Feedback** — get fast signals from tests, the build, and the customer.
- **Courage** — be willing to change design, refactor, or throw work away.
- **Respect** — (added later) team members value each other and the work.

## Core practices

XP's practices combine technical and management disciplines. The ones it is most
credited with popularizing:

- **Continuous integration** — merge and build frequently, many times a day.
- **Refactoring** — continuously improve internal design without changing behaviour.
- **Test-driven development** — write a failing test first, then the code to pass it.
- **Agile planning** — short iterations, small releases, planning as a living activity.

Other well-known XP practices include pair programming, collective code ownership,
a sustainable pace, small/frequent releases, coding standards, and an on-site
customer.

## Why small steps and fast feedback matter

Each practice shortens the loop between doing something and finding out whether it
was right. Small steps keep the cost of a mistake low, because the gap between
introducing a defect and catching it stays short. High internal quality — clean,
well-tested, continuously refactored code — keeps the cost of the _next_ change
flat instead of letting it climb as the system grows. That is the economic argument
behind XP: investing in quality makes delivery faster and cheaper over time.

## Fowler's view

- Fowler sees XP as the main catalyst for the broad attention agile methods
  received, and a better starting point than Scrum.
- Scrum covers only management practices, which leaves it vulnerable to becoming
  what he calls "Flaccid Scrum" — the ceremonies without the technical discipline.
  XP's mix of technical and management practices is its strength.
- He thinks debating whether a team "is doing XP" is not very useful; what matters
  is being influenced by its practices. Most Thoughtworks projects, he notes, are
  primarily influenced by XP.
- He recommends Kent Beck's "white book" as the definitive description, and James
  Shore's _The Art of Agile Development_ for learning XP today.

## One value and one practice I want in my own work

- **Value:** _Feedback_ — fill in why on the CoE call.
- **Practice:** _Test-driven development_ — fill in why on the CoE call.
