require_relative "solution"

RSpec.describe CollatzConjecture do
  it { expect(described_class.steps(1)).to eq(0) }
  it { expect(described_class.steps(16)).to eq(4) }  # 16->8->4->2->1
  it { expect(described_class.steps(12)).to eq(9) }
  it { expect(described_class.steps(1000000)).to eq(152) }

  it "rejects zero and negatives" do
    expect { described_class.steps(0) }.to raise_error(ArgumentError)
    expect { described_class.steps(-5) }.to raise_error(ArgumentError)
  end
end
