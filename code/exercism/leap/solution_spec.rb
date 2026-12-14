require_relative "solution"

RSpec.describe Year do
  it { expect(described_class.leap?(2015)).to be false } # not divisible by 4
  it { expect(described_class.leap?(1996)).to be true  } # divisible by 4
  it { expect(described_class.leap?(1900)).to be false } # century, not by 400
  it { expect(described_class.leap?(2000)).to be true  } # divisible by 400
  it { expect(described_class.leap?(2024)).to be true  }
end
