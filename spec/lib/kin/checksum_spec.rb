# frozen_string_literal: true

RSpec.describe Kin::Checksum do

  let(:digits) { build(:digits_valid) }

  subject { described_class.new(digits) }

  describe '#initialize' do
    context 'with invalid digits' do
      it 'raises an Kin::PolicyNumber::InputError for invalid digits' do
        expect { described_class.new('invalid') }
          .to raise_error(Kin::PolicyNumber::InputError)
      end
    end
    it 'correctly assigns the digit values in reverse order' do
      expect(subject.d1).to eq(9)
      expect(subject.d2).to eq(8)
      expect(subject.d3).to eq(7)
      expect(subject.d4).to eq(6)
      expect(subject.d5).to eq(5)
      expect(subject.d6).to eq(4)
      expect(subject.d7).to eq(3)
      expect(subject.d8).to eq(2)
      expect(subject.d9).to eq(1)
    end
  end

  describe '#calculate' do
    it 'returns the correct checksum value' do
      # Calculation: (9 + (2*8) + (3*7) + (4*6) + (5*5) + (6*4) + (7*3) + (8*2) + (9*1)) % 11
      # => 165 % 11 = 0
      expect(subject.calculate).to eq(0)
    end
  end

  describe '#call' do
    context 'when the checksum is valid' do
      it 'returns true' do
        expect(subject.call).to be true
      end
    end

    context 'when an error occurs during calculation' do
      before do
        allow(subject).to receive(:calculate).and_raise(StandardError)
      end

      it 'returns false' do
        expect(subject.call).to be false
      end
    end

    context 'when the checksum is not valid' do
      let(:digits) { build(:digits_invalid_ones) }

      it 'returns false' do
        expect(subject.call).to be false
      end
    end
  end
end
