# frozen_string_literal: true

RSpec.describe Kin::FileBlock do
  describe '#initialize' do
    let(:valid_lines) { %w[line1 line2 line3 line4] }

    context 'with valid input' do
      it 'initializes successfully with the correct top, middle, and bottom lines' do
        block = described_class.new(valid_lines, 0)

        expect(block.top).to eq('line1')
        expect(block.middle).to eq('line2')
        expect(block.bottom).to eq('line3')
      end
    end

    context 'with invalid input' do
      it 'raises an error if lines is not an array' do
        expect { described_class.new('not an array', 0) }
          .to raise_error(described_class::InputLinesTypeError)
      end

      it 'raises an error if index is not an integer' do
        expect { described_class.new(valid_lines, 'not an integer') }
          .to raise_error(described_class::InputIndexTypeError)
      end

      it 'raises an error if there are fewer than LINES_SIZE elements starting from index' do
        invalid_lines = %w[line1 line2]
        expect { described_class.new(invalid_lines, 0) }
          .to raise_error(described_class::InputLinesSizeError)
      end
    end

    context 'with a valid index that is not 0' do
      it 'extracts the block from the correct starting index' do
        lines = %w[line0 line1 line2 line3 line4]
        block = described_class.new(lines, 1)

        expect(block.top).to eq('line1')
        expect(block.middle).to eq('line2')
        expect(block.bottom).to eq('line3')
      end
    end
  end
end
