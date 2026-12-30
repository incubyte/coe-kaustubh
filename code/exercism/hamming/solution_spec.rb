require_relative "solution"

RSpec.describe Hamming do
  describe ".compute" do
    context "when strands are empty" do
      it "returns 0" do
        expect(described_class.compute("", "")).to eq(0)
      end
    end

    context "when strands are identical" do
      it "returns 0 for single-character strands" do
        expect(described_class.compute("A", "A")).to eq(0)
      end

      it "returns 0 for multi-character strands" do
        expect(described_class.compute("GGACTGA", "GGACTGA")).to eq(0)
      end
    end

    context "when strands have differences" do
      it "returns 1 for single-character strands that differ" do
        expect(described_class.compute("A", "G")).to eq(1)
      end

      it "returns the exact count of differing positions" do
        expect(described_class.compute("GGACGGATTCTG", "AGGACGGATTCT")).to eq(9)
      end

      it "counts differences accurately when all characters differ" do
        expect(described_class.compute("AG", "CT")).to eq(2)
      end
    end

    context "when strands have different lengths" do
      it "raises ArgumentError if the first strand is longer" do
        expect { described_class.compute("AATG", "AAA") }.to raise_error(ArgumentError)
      end

      it "raises ArgumentError if the second strand is longer" do
        expect { described_class.compute("ATA", "AGTG") }.to raise_error(ArgumentError)
      end

      it "raises ArgumentError if only one strand is empty" do
        expect { described_class.compute("", "G") }.to raise_error(ArgumentError)
        expect { described_class.compute("G", "") }.to raise_error(ArgumentError)
      end
    end
  end
end
