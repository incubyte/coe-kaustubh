require_relative "solution"

RSpec.describe HighScores do
  subject(:high_scores) { described_class.new([30, 50, 20, 70]) }

  it { expect(high_scores.scores).to eq([30, 50, 20, 70]) }
  it { expect(high_scores.latest).to eq(70) }
  it { expect(high_scores.personal_best).to eq(70) }
  it { expect(high_scores.personal_top_three).to eq([70, 50, 30]) }

  it "returns all scores sorted when fewer than three" do
    expect(described_class.new([40, 20]).personal_top_three).to eq([40, 20])
  end

  it "returns one when only a single score" do
    expect(described_class.new([55]).personal_top_three).to eq([55])
  end
end
