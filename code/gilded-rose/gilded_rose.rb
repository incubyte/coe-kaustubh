require_relative 'item'

class GildedRose
  AGED_BRIE = 'Aged Brie'
  SULFURAS = 'Sulfuras, Hand of Ragnaros'
  BACKSTAGE_PASS = 'Backstage passes to a TAFKAL80ETC concert'
  CONJURED = 'Conjured Mana Cake'
  MIN_QUALITY = 0
  MAX_QUALITY = 50

  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each { |item| update_item(item) }
  end

  private

  def update_item(item)
    return if item.name == SULFURAS # legendary: never sold, never degrades

    case item.name
    when AGED_BRIE      then update_aged_brie(item)
    when BACKSTAGE_PASS then update_backstage_pass(item)
    when CONJURED       then update_conjured(item)
    else                     update_normal(item)
    end
  end

  def update_normal(item)
    item.sell_in -= 1
    decrease_quality(item)
    decrease_quality(item) if item.sell_in.negative?
  end

  def update_conjured(item)
    item.sell_in -= 1
    2.times { decrease_quality(item) }
    2.times { decrease_quality(item) } if item.sell_in.negative?
  end

  def update_aged_brie(item)
    item.sell_in -= 1
    increase_quality(item)
    increase_quality(item) if item.sell_in.negative?
  end

  def update_backstage_pass(item)
    item.sell_in -= 1
    return item.quality = MIN_QUALITY if item.sell_in.negative? # concert passed

    increase_quality(item)
    increase_quality(item) if item.sell_in < 10
    increase_quality(item) if item.sell_in < 5
  end

  def increase_quality(item)
    item.quality += 1 if item.quality < MAX_QUALITY
  end

  def decrease_quality(item)
    item.quality -= 1 if item.quality > MIN_QUALITY
  end
end
