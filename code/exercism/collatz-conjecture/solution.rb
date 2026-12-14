# frozen_string_literal: true

# CollatzConjecture
class CollatzConjecture
  def self.steps(number)
    raise ArgumentError, "must be a positive integer" unless number.is_a?(Integer) && number.positive?

    count = 0
    while number != 1
      number = number.even? ? number / 2 : (3 * number) + 1
      count += 1
    end
    count
  end
end
