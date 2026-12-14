require_relative "solution"

RSpec.describe TwoFer do
  it { expect(TwoFer.two_fer).to eq("One for you, one for me.") }
  it { expect(TwoFer.two_fer("Alice")).to eq("One for Alice, one for me.") }
  it { expect(TwoFer.two_fer("Bob")).to eq("One for Bob, one for me.") }
end
