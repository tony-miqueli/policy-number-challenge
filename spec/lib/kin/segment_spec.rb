# frozen_string_literal: true

RSpec.describe Kin::Segment do
  let(:valid_value) { 'ABC' }
  let(:invalid_value) { 'XYZ' }
  let(:alternates) { %w[DEF GHI] }
  let(:segment_class) { described_class }

  before do
    stub_const('Kin::Dictionary::Segments::SEGMENTS', %w[ABC DEF GHI])
    allow(Kin::Dictionary::Segments).to receive(:alternates).with(instance_of(segment_class)).and_return(alternates)
  end

  describe '#initialize' do
    context 'with a valid segment value' do
      it 'initializes successfully and stores the value' do
        segment = segment_class.new(valid_value)
        expect(segment.value).to eq(valid_value)
      end
    end

    context 'with an invalid segment value' do
      it 'raises an Kin::Segment::InputError' do
        expect { segment_class.new(invalid_value) }
          .to raise_error(Kin::Segment::InputError, /Invalid segment/)
      end
    end
  end

  describe '#to_variants' do
    let(:segment) { segment_class.new(valid_value) }

    it 'returns an array of variant Segment objects' do
      variants = segment.to_variants
      expect(variants.size).to eq(alternates.size)
      expect(variants.map(&:value)).to eq(alternates)
    end
  end

  describe '#to_alternates' do
    let(:segment) { segment_class.new(valid_value) }

    it 'retrieves alternate values for the segment' do
      expect(segment.to_alternates).to eq(alternates)
      expect(Kin::Dictionary::Segments).to have_received(:alternates).with(segment)
    end
  end
end
