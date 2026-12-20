# frozen_string_literal: true

require_relative 'item_updater'

# Sulfuras is legendary: never sold, never degrades.
class SulfurasUpdater < ItemUpdater
  def update
    # no-op
  end
end
