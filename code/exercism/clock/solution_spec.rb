require_relative "solution"

RSpec.describe Clock do
  describe "#to_s" do
    context "when creating a clock" do
      it "formats single-digit hours and minutes with leading zeros" do
        expect(described_class.new(hour: 8).to_s).to eq("08:00")
        expect(described_class.new(hour: 9, minute: 3).to_s).to eq("09:03")
      end

      it "handles midnight and standard times" do
        expect(described_class.new(hour: 0, minute: 0).to_s).to eq("00:00")
        expect(described_class.new(hour: 11, minute: 9).to_s).to eq("11:09")
      end

      it "rolls over hours past 24" do
        expect(described_class.new(hour: 24).to_s).to eq("00:00")
        expect(described_class.new(hour: 25, minute: 0).to_s).to eq("01:00")
        expect(described_class.new(hour: 100, minute: 0).to_s).to eq("04:00")
      end

      it "rolls over minutes past 60" do
        expect(described_class.new(hour: 1, minute: 60).to_s).to eq("02:00")
        expect(described_class.new(hour: 0, minute: 160).to_s).to eq("02:40")
        expect(described_class.new(hour: 25, minute: 160).to_s).to eq("03:40")
      end

      it "handles negative hours and minutes" do
        expect(described_class.new(hour: -1, minute: 15).to_s).to eq("23:15")
        expect(described_class.new(hour: 1, minute: -40).to_s).to eq("00:20")
        expect(described_class.new(hour: -25, minute: -160).to_s).to eq("20:20")
      end
    end
  end
end
