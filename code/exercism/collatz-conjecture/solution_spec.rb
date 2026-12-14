require_relative "solution"

RSpec.describe CollatzConjecture do
  it { expect(CollatzConjecture.steps(1)).to eq(0) }
  it { expect(CollatzConjecture.steps(16)).to eq(4) }   # 16->8->4->2->1
  it { expect(CollatzConjecture.steps(12)).to eq(9) }

  it "rejects non-positive numbers" do
    expect { CollatzConjecture.steps(0) }.to raise_error(ArgumentError)
    expect { CollatzConjecture.steps(-5) }.to raise_error(ArgumentError)
  end
end
