# frozen_string_literal: true

require_relative "../roman_numerals"

RSpec.describe RomanNumerals do
  describe ".convert" do
    it { expect(described_class.convert(1)).to eq("I") }
    it { expect(described_class.convert(3)).to eq("III") }
    it { expect(described_class.convert(4)).to eq("IV") }
    it { expect(described_class.convert(9)).to eq("IX") }
    it { expect(described_class.convert(1994)).to eq("MCMXCIV") }

    it "rejects numbers below the range" do
      expect { described_class.convert(0) }.to raise_error(ArgumentError, "out of range (1..3999)")
    end

    it "rejects numbers above the range" do
      expect { described_class.convert(4000) }.to raise_error(ArgumentError, "out of range (1..3999)")
    end
  end
end
