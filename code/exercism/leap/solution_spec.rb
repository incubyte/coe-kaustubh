require_relative "solution"

RSpec.describe Year do
  it { expect(Year.leap?(2015)).to be false }   # not divisible by 4
  it { expect(Year.leap?(1996)).to be true  }   # divisible by 4
  it { expect(Year.leap?(1900)).to be false }   # century, not by 400
  it { expect(Year.leap?(2000)).to be true  }   # divisible by 400
end
