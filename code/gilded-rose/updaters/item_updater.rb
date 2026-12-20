# frozen_string_literal: true

# Base updater: default (normal item) behaviour plus shared quality helpers.
# One small object per item kind, instead of a conditional.
class ItemUpdater
  MIN_QUALITY = 0
  MAX_QUALITY = 50

  def initialize(item)
    @item = item
  end

  def update
    @item.sell_in -= 1
    adjust_quality
  end

  private

  def adjust_quality
    decrease_quality
    decrease_quality if expired?
  end

  def expired?
    @item.sell_in.negative?
  end

  def increase_quality(by = 1)
    @item.quality = [@item.quality + by, MAX_QUALITY].min
  end

  def decrease_quality(by = 1)
    @item.quality = [@item.quality - by, MIN_QUALITY].max
  end
end
