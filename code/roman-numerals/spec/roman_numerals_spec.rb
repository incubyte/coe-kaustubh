require_relative "../roman_numerals"

RSpec.describe RomanNumerals do
  describe ".convert" do
    it { expect(RomanNumerals.convert(1)).to eq("I") }
    it { expect(RomanNumerals.convert(3)).to eq("III") }
    it { expect(RomanNumerals.convert(4)).to eq("IV") }
    it { expect(RomanNumerals.convert(9)).to eq("IX") }
    it { expect(RomanNumerals.convert(1994)).to eq("MCMXCIV") }

    it "rejects numbers out of range" do
      expect { RomanNumerals.convert(0) }.to raise_error(ArgumentError, "out of range (1..3999)")
      expect { RomanNumerals.convert(4000) }.to raise_error(ArgumentError, "out of range (1..3999)")
    end
  end
end
