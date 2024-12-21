# frozen_string_literal: true

RSpec.describe Kin::Digits do
  let(:digit_class) { Kin::Digit }
  let(:digits_array) { Array.new(9) { build(:digit_zero) } }

  subject { described_class.new(digits_array) }

  describe '#initialize' do
    context 'with valid input' do
      it 'initializes successfully with exactly 9 Kin::Digit objects' do
        expect(subject.digits).to eq(digits_array)
      end
    end

    context 'with invalid input' do
      it 'raises an error if the input is not an array' do
        expect { described_class.new('not an array') }
          .to raise_error(described_class::InputError)
      end

      it 'raises an error if the array size is not 9' do
        expect { described_class.new(Array.new(8)) }
          .to raise_error(described_class::InputError)
      end

      it 'raises an error if any element is not a Kin::Digit' do
        invalid_array = Array.new(9, 'not a digit')
        expect { described_class.new(invalid_array) }
          .to raise_error(described_class::InputError)
      end
    end
  end

  describe 'digit accessors' do
    it 'provides convenience methods for accessing each digit' do
      expect(subject.d1).to eq(digits_array[0])
      expect(subject.d2).to eq(digits_array[1])
      expect(subject.d3).to eq(digits_array[2])
      expect(subject.d4).to eq(digits_array[3])
      expect(subject.d5).to eq(digits_array[4])
      expect(subject.d6).to eq(digits_array[5])
      expect(subject.d7).to eq(digits_array[6])
      expect(subject.d8).to eq(digits_array[7])
      expect(subject.d9).to eq(digits_array[8])
    end
  end

  describe '#variants' do
    it 'generates all possible permutations of digit variants' do
      variants = subject.variants
      expect(variants.size).to eq(512)
    end
  end
end
