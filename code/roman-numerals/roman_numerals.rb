# roman_numerals.rb
class RomanNumerals
  PAIRS = [
    [1000, "M"], [900, "CM"], [500, "D"], [400, "CD"],
    [100, "C"],  [90, "XC"],  [50, "L"],  [40, "XL"],
    [10, "X"],   [9, "IX"],   [5, "V"],   [4, "IV"], [1, "I"]
  ].freeze

  def self.convert(number)
    raise ArgumentError, "out of range (1..3999)" unless number.between?(1, 3999)

    remaining = number
    result = ""
    PAIRS.each do |value, symbol|
      while remaining >= value
        result << symbol
        remaining -= value
      end
    end
    result
  end
end
