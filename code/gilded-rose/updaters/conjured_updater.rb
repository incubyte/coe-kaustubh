# frozen_string_literal: true

require_relative 'item_updater'

# Conjured items degrade twice as fast as normal.
class ConjuredUpdater < ItemUpdater
  private

  def adjust_quality
    decrease_quality(2)
    decrease_quality(2) if expired?
  end
end
