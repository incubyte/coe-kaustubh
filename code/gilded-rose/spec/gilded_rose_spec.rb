require_relative "../gilded_rose"

BRIE = "Aged Brie"
SULFURAS = "Sulfuras, Hand of Ragnaros"
PASS = "Backstage passes to a TAFKAL80ETC concert"

# Characterisation tests: pin down what the legacy code does TODAY, before any
# refactor. Every branch is covered. These must stay green through every step.
RSpec.describe GildedRose do
  def after_one_day(item)
    GildedRose.new([item]).update_quality
    item
  end

  describe "normal item" do
    it "drops quality and sell_in by 1" do
      i = after_one_day(Item.new("foo", 10, 20))
      expect([i.sell_in, i.quality]).to eq([9, 19])
    end

    it "drops quality twice as fast once sell_in is negative" do
      i = after_one_day(Item.new("foo", 0, 20))
      expect([i.sell_in, i.quality]).to eq([-1, 18])
    end

    it "never drops quality below 0" do
      i = after_one_day(Item.new("foo", 5, 0))
      expect(i.quality).to eq(0)
    end
  end

  describe "Aged Brie" do
    it "increases in quality as it ages" do
      i = after_one_day(Item.new(BRIE, 5, 20))
      expect([i.sell_in, i.quality]).to eq([4, 21])
    end

    it "increases twice as fast after sell_in passes" do
      i = after_one_day(Item.new(BRIE, 0, 20))
      expect([i.sell_in, i.quality]).to eq([-1, 22])
    end

    it "never exceeds quality 50" do
      i = after_one_day(Item.new(BRIE, 5, 50))
      expect(i.quality).to eq(50)
    end
  end

  describe "Sulfuras" do
    it "never changes" do
      i = after_one_day(Item.new(SULFURAS, 0, 80))
      expect([i.sell_in, i.quality]).to eq([0, 80])
    end
  end

  describe "Backstage passes" do
    it "increases by 1 when more than 10 days out" do
      i = after_one_day(Item.new(PASS, 15, 20))
      expect([i.sell_in, i.quality]).to eq([14, 21])
    end

    it "increases by 2 when 10 days or fewer" do
      i = after_one_day(Item.new(PASS, 10, 20))
      expect([i.sell_in, i.quality]).to eq([9, 22])
    end

    it "increases by 3 when 5 days or fewer" do
      i = after_one_day(Item.new(PASS, 5, 20))
      expect([i.sell_in, i.quality]).to eq([4, 23])
    end

    it "drops to 0 after the concert" do
      i = after_one_day(Item.new(PASS, 0, 20))
      expect([i.sell_in, i.quality]).to eq([-1, 0])
    end

    it "never exceeds quality 50" do
      i = after_one_day(Item.new(PASS, 5, 49))
      expect(i.quality).to eq(50)
    end
  end

  describe "Conjured items" do
    it "degrades quality twice as fast as a normal item" do
      i = after_one_day(Item.new("Conjured Mana Cake", 10, 20))
      expect([i.sell_in, i.quality]).to eq([9, 18])
    end

    it "degrades four times as fast once sell_in is negative" do
      i = after_one_day(Item.new("Conjured Mana Cake", 0, 20))
      expect([i.sell_in, i.quality]).to eq([-1, 16])
    end

    it "never drops quality below 0" do
      i = after_one_day(Item.new("Conjured Mana Cake", 5, 1))
      expect(i.quality).to eq(0)
    end
  end
end
