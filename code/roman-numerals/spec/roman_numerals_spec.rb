require_relative "../roman_numerals"

RSpec.describe RomanNumerals do
  it "converts 1 to I" do
    expect(RomanNumerals.convert(1)).to eq("I")
  end

  it "converts 3 to III" do
    expect(RomanNumerals.convert(3)).to eq("III")
  end

    it "converts 5 to V" do
    expect(RomanNumerals.convert(5)).to eq("V")
  end
end
