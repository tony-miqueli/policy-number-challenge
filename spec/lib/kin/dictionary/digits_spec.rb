# frozen_string_literal: true

RSpec.describe Kin::Dictionary::Digits do
  describe '.for_digit' do
    let(:zero_segments) { [' _ ', '| |', '|_|'] }
    let(:unknown_segments) { [' X ', '| |', '| |'] }

    context 'when the digit segments match a known digit' do
      it 'returns the correct digit class' do
        result = described_class.for_digit(double(to_a: zero_segments))
        expect(result).to eq(Kin::Dictionary::Digits::Zero)
      end
    end

    context 'when the digit segments do not match any known digit' do
      it 'returns the Unknown digit class' do
        result = described_class.for_digit(double(to_a: unknown_segments))
        expect(result).to eq(Kin::Dictionary::Digits::Unknown)
      end
    end
  end

  describe 'DIGITS constant' do
    it 'maps each digit segment array to the correct digit class' do
      expect(described_class::DIGITS[Kin::Dictionary::Digits::Zero::SEGMENTS]).to eq(Kin::Dictionary::Digits::Zero)
      expect(described_class::DIGITS[Kin::Dictionary::Digits::One::SEGMENTS]).to eq(Kin::Dictionary::Digits::One)
    end
  end

  describe 'digit classes' do
    it 'defines the correct value for each digit class' do
      expect(Kin::Dictionary::Digits::Zero.value).to eq(0)
      expect(Kin::Dictionary::Digits::One.value).to eq(1)
      expect(Kin::Dictionary::Digits::Two.value).to eq(2)
      expect(Kin::Dictionary::Digits::Three.value).to eq(3)
      expect(Kin::Dictionary::Digits::Four.value).to eq(4)
      expect(Kin::Dictionary::Digits::Five.value).to eq(5)
      expect(Kin::Dictionary::Digits::Six.value).to eq(6)
      expect(Kin::Dictionary::Digits::Seven.value).to eq(7)
      expect(Kin::Dictionary::Digits::Eight.value).to eq(8)
      expect(Kin::Dictionary::Digits::Nine.value).to eq(9)
      expect(Kin::Dictionary::Digits::Unknown.value).to eq('?')
    end
  end
end
