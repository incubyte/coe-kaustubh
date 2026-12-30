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

  describe "#+" do
    it "adds minutes within the same hour" do
      clock = described_class.new(hour: 10, minute: 0) + described_class.new(minute: 3)
      expect(clock.to_s).to eq("10:03")
    end

    it "adds minutes across hour and day boundaries" do
      clock1 = described_class.new(hour: 0, minute: 45) + described_class.new(minute: 40)
      clock2 = described_class.new(hour: 23, minute: 59) + described_class.new(minute: 2)

      expect(clock1.to_s).to eq("01:25")
      expect(clock2.to_s).to eq("00:01")
    end
  end

  describe "#-" do
    it "subtracts minutes within the same hour" do
      clock = described_class.new(hour: 10, minute: 3) - described_class.new(minute: 3)
      expect(clock.to_s).to eq("10:00")
    end

    it "subtracts minutes across midnight and multiple days" do
      clock1 = described_class.new(hour: 0, minute: 3) - described_class.new(minute: 4)
      clock2 = described_class.new(hour: 5, minute: 32) - described_class.new(minute: 1500)

      expect(clock1.to_s).to eq("23:59")
      expect(clock2.to_s).to eq("04:32")
    end
  end

  describe "#==" do
    it "treats clocks with the same normalized time as equal" do
      clock1 = described_class.new(hour: 15, minute: 37)
      clock2 = described_class.new(hour: 15, minute: 37)
      clock3 = described_class.new(hour: 39, minute: 37)
      clock4 = described_class.new(hour: -9, minute: 37)

      expect(clock1).to eq(clock2)
      expect(clock1).to eq(clock3)
      expect(clock1).to eq(clock4)
    end

    it "returns false when times differ or compared to another object type" do
      clock1 = described_class.new(hour: 15, minute: 36)
      clock2 = described_class.new(hour: 15, minute: 37)

      expect(clock1).not_to eq(clock2)
      expect(clock1).not_to eq("15:36")
    end
  end
end
