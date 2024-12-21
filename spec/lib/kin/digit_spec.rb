# frozen_string_literal: true

RSpec.describe Kin::Digit do
  let(:segment_class) { Kin::Segment }

  let(:top_segment) { build(:top_segment_zero) }
  let(:middle_segment) { build(:middle_segment_zero) }
  let(:bottom_segment) { build(:bottom_segment_zero) }

  let(:variant_top_segment) do
    [
      segment_class.new('|_ '),
      segment_class.new('__ '),
      segment_class.new('   '),
      segment_class.new(' _|'),
      segment_class.new(' __')
    ]
  end
  let(:variant_middle_segment) do
    [
      segment_class.new('  |'),
      segment_class.new('|||'),
      segment_class.new('|_|'),
      segment_class.new('|  ')
    ]
  end
  let(:variant_bottom_segment) do
    [
      segment_class.new(' _|'),
      segment_class.new('| |'),
      segment_class.new('|_ ')
    ]
  end

  let(:dictionary) { Kin::Dictionary::Digits }

  before do
    allow(dictionary).to receive(:for_digit).and_return(instance_double('DigitRepresentation', name: 'Known'))
  end

  subject { described_class.new(top_segment, middle_segment, bottom_segment) }

  describe '#initialize' do
    context 'with valid segments' do
      it 'initializes the digit with the correct segments' do
        expect(subject.top).to eq(top_segment)
        expect(subject.middle).to eq(middle_segment)
        expect(subject.bottom).to eq(bottom_segment)
      end

      it 'resolves the digit using the dictionary' do
        expect(dictionary).to have_received(:for_digit).with(subject)
      end
    end

    context 'with invalid segments' do
      it 'raises an Kin::Segment::InputError for invalid top segment' do
        expect { described_class.new('invalid', middle_segment, bottom_segment) }
          .to raise_error(Kin::Segment::InputError)
      end

      it 'raises an Kin::Segment::InputError for invalid middle segment' do
        expect { described_class.new(top_segment, 'invalid', bottom_segment) }
          .to raise_error(Kin::Segment::InputError)
      end

      it 'raises an Kin::Segment::InputError for invalid bottom segment' do
        expect { described_class.new(top_segment, middle_segment, 'invalid') }
          .to raise_error(Kin::Segment::InputError)
      end
    end
  end

  describe '#to_a' do
    it 'returns an array of the segment values' do
      expect(subject.to_a).to eq([' _ ', '| |', '|_|'])
    end
  end

  describe '#to_variant_segments' do
    it 'generates all possible segment combinations' do
      expect(subject.to_variant_segments.size).to eq(12)
    end
  end

  describe '#to_variant_digits' do
    it 'creates new Kin::Digit objects for all variant segments' do
      variants = subject.to_variant_digits
      expect(variants.size).to eq(12)
    end
  end

  describe '#to_known_variant_digits' do
    before do
      allow(dictionary).to receive(:for_digit).and_return(
        instance_double('DigitRepresentation', name: 'Unknown'),
        instance_double('DigitRepresentation', name: 'Known'),
        instance_double('DigitRepresentation', name: 'Known')
      )
    end

    it 'filters out digits with unknown representation' do
      known_variants = subject.to_known_variant_digits
      expect(known_variants.size).to eq(12)
    end
  end
end
