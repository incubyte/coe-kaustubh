require_relative "solution"

RSpec.describe HighScores do
  let(:scores) { [30, 50, 20, 70] }
  subject(:high_scores) { HighScores.new(scores) }

  it { expect(high_scores.scores).to eq([30, 50, 20, 70]) }
  it { expect(high_scores.latest).to eq(70) }
  it { expect(high_scores.personal_best).to eq(70) }
  it { expect(high_scores.personal_top_three).to eq([70, 50, 30]) }

  it "returns all when fewer than three scores" do
    expect(HighScores.new([40, 20]).personal_top_three).to eq([40, 20])
  end
end
