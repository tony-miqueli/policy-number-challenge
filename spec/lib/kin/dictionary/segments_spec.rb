# frozen_string_literal: true

RSpec.describe Kin::Dictionary::Segments do
  describe 'constants' do
    it 'defines valid top segments' do
      expect(described_class::SEGMENTS_TOP).to contain_exactly(' _ ', '   ')
    end

    it 'defines valid middle segments' do
      expect(described_class::SEGMENTS_MIDDLE).to include('|_|', '  |', '|_ ')
    end

    it 'defines valid bottom segments' do
      expect(described_class::SEGMENTS_BOTTOM).to include('|_|', ' _|', '|_ ')
    end

    it 'defines all valid segments' do
      expect(described_class::VALID_SEGMENTS).to include(*described_class::SEGMENTS_TOP)
      expect(described_class::VALID_SEGMENTS).to include(*described_class::SEGMENTS_MIDDLE)
      expect(described_class::VALID_SEGMENTS).to include(*described_class::SEGMENTS_BOTTOM)
    end
  end

  describe 'ALTERNATES constant' do
    it 'defines alternates for a given segment' do
      alternates = described_class::ALTERNATES['  |']
      expect(alternates).to include('| |', '_ |', ' ||')
    end

    it 'includes expected alternates for complex segments' do
      alternates = described_class::ALTERNATES[' _ ']
      expect(alternates).to include('|_ ', '__ ', ' _|')
    end
  end

  describe '.alternates' do
    let(:segment) { instance_double('Kin::Segment', value: '  |') }

    it 'returns alternates for a valid segment' do
      result = described_class.alternates(segment)
      expect(result).to include('| |', '_ |', ' ||')
    end

    it 'returns an empty array for an unknown segment' do
      unknown_segment = instance_double('Kin::Segment', value: 'XXX')
      result = described_class.alternates(unknown_segment)
      expect(result).to eq([])
    end
  end
end
