# frozen_string_literal: true

require_relative 'item_updater'

# Aged Brie improves with age.
class AgedBrieUpdater < ItemUpdater
  private

  def adjust_quality
    increase_quality
    increase_quality if expired?
  end
end
