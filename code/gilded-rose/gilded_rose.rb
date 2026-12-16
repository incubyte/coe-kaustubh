require_relative 'item'

class GildedRose
  AGED_BRIE = 'Aged Brie'
  SULFURAS = 'Sulfuras, Hand of Ragnaros'
  BACKSTAGE_PASS = 'Backstage passes to a TAFKAL80ETC concert'

  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each { |item| update_item(item) }
  end

  private

  # Extracted from the loop body; logic still identical to the legacy version.
  def update_item(item)
    if item.name != AGED_BRIE && item.name != BACKSTAGE_PASS
      item.quality -= 1 if item.quality > 0 && item.name != SULFURAS
    else
      if item.quality < 50
        item.quality += 1
        if item.name == BACKSTAGE_PASS
          item.quality += 1 if item.sell_in < 11 && item.quality < 50
          item.quality += 1 if item.sell_in < 6 && item.quality < 50
        end
      end
    end

    item.sell_in -= 1 if item.name != SULFURAS

    return unless item.sell_in < 0

    if item.name != AGED_BRIE
      if item.name != BACKSTAGE_PASS
        item.quality -= 1 if item.quality > 0 && item.name != SULFURAS
      else
        item.quality = 0
      end
    elsif item.quality < 50
      item.quality += 1
    end
  end
end
