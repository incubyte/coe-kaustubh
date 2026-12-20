# frozen_string_literal: true

require_relative "item"
require_relative "updater_factory"

# Tell, Don't Ask: GildedRose no longer inspects each item and decides what to do.
# It tells the right updater object to update itself.
class GildedRose
  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each { |item| UpdaterFactory.for(item).update }
  end
end
