# roman_numerals.rb
class RomanNumerals
  PAIRS = [[5, "V"], [1, "I"]].freeze

  def self.convert(number)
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

