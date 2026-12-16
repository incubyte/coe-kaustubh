# Gilded Rose kata (Day 4 — refactoring legacy code safely)

## Run
```bash
cd code/gilded-rose
gem install rspec        # or: bundle install
rspec                    # characterisation tests must stay green at every step
```

## The kata rules
- `Item` is fixed — do not modify it (it belongs to the goblin).
- Write characterisation tests first, covering every branch.
- Refactor in small steps; tests green after every step; name the refactoring in
  each commit message.
- Only after the code is clean, add the "Conjured" item feature, test-first.

## Rules the code implements
- Every day `sell_in` and `quality` drop by 1; once `sell_in` < 0, quality drops twice as fast.
- Quality is never negative and never above 50.
- **Aged Brie** increases in quality as it ages.
- **Sulfuras** is legendary: never sold, never degrades (quality 80).
- **Backstage passes** increase: +2 at <=10 days, +3 at <=5 days, drop to 0 after the concert.
- **Conjured** items (added test-first on Day 4) degrade twice as fast as normal.
