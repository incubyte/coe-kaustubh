# frozen_string_literal: true

require_relative 'item_updater'

# Backstage passes: rise faster as the concert nears, worthless afterwards.
class BackstagePassUpdater < ItemUpdater
  private

  def adjust_quality
    return @item.quality = MIN_QUALITY if expired?

    increase_quality
    increase_quality if @item.sell_in < 10
    increase_quality if @item.sell_in < 5
  end
end
