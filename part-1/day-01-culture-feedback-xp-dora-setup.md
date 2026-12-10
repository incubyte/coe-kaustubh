# Part 1 · Day 1 — Incubyte Culture, Feedback, XP & DORA + AI Setup

**Date completed:** 2026-12-10 · **Time spent:** ~<fill in> h

Setup the initial workflow: COE repo, Incubyte essential plugins (BEE + Learn), and
git essentials, alongside reading the culture/feedback material and studying XP and
DORA.

## Success criteria

| Criterion (from the planner) | Done? | Evidence |
| --- | --- | --- |
| Explains Incubyte values and the pod model with examples | Yes | [Key learnings → Culture & pods](#culture--pods) |
| Knows the rules for giving and receiving feedback | Yes | [Key learnings → Feedback](#feedback) |
| Explains core XP practices and why quality lowers cost | Yes | [Key learnings → Extreme Programming](#extreme-programming) · [xp-summary.md](xp-summary.md) |
| Explains the four DORA metrics | Yes | [Key learnings → DORA metrics](#dora-metrics) |
| Has Claude Code with BEE and Learn working | Yes | [Exercises → AI setup](#exercises) |
| Has a COE repository with a first pull request | Yes | This repo; first PR opened on GitHub |

## Key learnings

### Culture & pods
Incubyte teams work as **independent pods** that own delivery end to end — a pod
holds the context, makes its own calls, and ships without waiting on hand-offs.
Values in Action describes values as things shown through behaviour, not posters:
e.g. craftsmanship means caring about internal quality even when no one is watching,
and continuous learning means treating every task as a chance to get better.

### Feedback
From the two Industrial Logic articles:
- **Giving feedback** is specific and about behaviour, not the person; it is timely,
  kind, and aimed at helping the other person improve rather than venting.
- **Receiving feedback** means listening first and assuming good intent instead of
  defending; ask clarifying questions, separate the signal from the delivery, and
  decide what to act on.

### Extreme Programming
XP pushes known-good practices to the extreme — continuous integration, refactoring,
TDD, and agile planning — and pairs technical discipline with management practice.
Small steps and fast feedback keep the cost of a mistake low; high internal quality
keeps the cost of the *next* change flat, which is why quality lowers cost over
time. Full notes: [xp-summary.md](xp-summary.md).

### DORA metrics
The four DORA metrics split into two pairs:
- **Throughput:** _Deployment frequency_ (how often you ship) and _Lead time for
  changes_ (commit → production).
- **Stability:** _Change failure rate_ (share of deploys causing a failure) and
  _Time to restore service_ (how fast you recover from one).
Together they show whether a team ships often *and* safely — speed without
stability, or stability without speed, is an incomplete picture.

## Exercises

**AI setup / initial workflow (Engineering track):**
- Installed Claude Code.
- Added the Incubyte marketplace: `/plugin marketplace add incubyte/ai-plugins`.
- Installed plugins: `/plugin install bee@incubyte-plugins` and
  `/plugin install learn@incubyte-plugins` — both verified working.
- Created this COE repository (`coe-kaustubh`) and opened the first pull request.

**XP study output:** wrote [`xp-summary.md`](xp-summary.md) in my own words from
Fowler's bliki entry.

> Evidence to add before ticking: a screenshot of `/plugin` showing BEE + Learn
> installed, saved under `assets/`, and the first PR link.

## Reflection

> _3–6 sentences in your own words — personalise before final submission._
Day 1 tied the culture reading to the practices: pods owning delivery only works if
feedback flows well and internal quality stays high. The XP reading made the DORA
metrics click — the metrics are just how you measure whether small steps and fast
feedback are actually paying off. <Add: what was new to you, what you'd do
differently, how it connects to your past work.>

## AI use

Used Claude (Claude Code) to research the reading, draft these notes, and summarise
the XP article. I reviewed the drafts against the source material rather than
pasting output as-is. All code for Days 2–8 will be written by hand with no AI
completion, per the Day 1 rule.

## Open questions

- <Add any questions for your buddy or reviewer here.>

## Reference links
- [Values in Action (Incubyte Playbook)]() · [Independent Pod (Incubyte Playbook)]()
- [Advice for Giving Feedback (Industrial Logic)]() · [Rules for Receiving Feedback (Industrial Logic)]()
- [Extreme Programming — Martin Fowler](https://martinfowler.com/bliki/ExtremeProgramming.html)
- [Is High Quality Software Worth the Cost — Martin Fowler]() · [DORA Metrics Guide]()
- [Incubyte AI-Plugins]()

## Changes after review
- _(none yet)_
