# frozen_string_literal: true

# roman_numerals.rb
class RomanNumerals
  VALID_RANGE = (1..3999)
  PAIRS = [
    [1000, "M"], [900, "CM"], [500, "D"], [400, "CD"],
    [100, "C"],  [90, "XC"],  [50, "L"],  [40, "XL"],
    [10, "X"],   [9, "IX"],   [5, "V"],   [4, "IV"], [1, "I"]
  ].freeze

  def self.convert(number)
    raise ArgumentError, "out of range (#{VALID_RANGE})" unless number.is_a?(Integer) && VALID_RANGE.cover?(number)

    remaining = number
    PAIRS.each_with_object(String.new) do |(value, symbol), result|
      count, remaining = remaining.divmod(value) # 1994.divmod(1000) returns [1, 994]
      result << (symbol * count)
    end
  end
end
