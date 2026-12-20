# frozen_string_literal: true

require_relative "updaters/normal_updater"
require_relative "updaters/conjured_updater"
require_relative "updaters/aged_brie_updater"
require_relative "updaters/backstage_pass_updater"
require_relative "updaters/sulfuras_updater"

# Picks the right small object for an item. Adding a new item kind means adding a
# class and one line here — not editing existing behaviour (Open-Closed).
class UpdaterFactory
  UPDATERS = {
    "Aged Brie" => AgedBrieUpdater,
    "Sulfuras, Hand of Ragnaros" => SulfurasUpdater,
    "Backstage passes to a TAFKAL80ETC concert" => BackstagePassUpdater,
    "Conjured Mana Cake" => ConjuredUpdater
  }.freeze

  def self.for(item)
    (UPDATERS[item.name] || NormalUpdater).new(item)
  end
end
