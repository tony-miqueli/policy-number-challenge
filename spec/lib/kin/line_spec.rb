# frozen_string_literal: true

RSpec.describe Kin::Line do
  let(:valid_input) { 'a' * 27 }
  let(:segment_class) { Kin::Segment }

  subject { described_class.new(valid_input) }

  describe '#initialize' do
    context 'with valid input' do
      it 'initializes successfully and stores the value' do
        expect(subject.value).to eq(valid_input)
      end
    end

    context 'with invalid input' do
      it 'raises an error if the input is not a String' do
        expect { described_class.new(123) }
          .to raise_error(Kin::Line::InputError, /Input must be a String/)
      end

      it 'raises an error if the input length is not 27' do
        expect { described_class.new('short input') }
          .to raise_error(Kin::Line::InputError, /Input must be a String of exactly 27 characters/)
      end
    end
  end

  describe '#segments' do
    let(:segment_length) { 3 }
    let(:chunked_input) { %w[aaa bbb ccc ddd eee fff ggg hhh iii] }

    before do
      stub_const('Kin::Segment::LENGTH', segment_length)
      allow(valid_input).to receive(:scan).and_return(chunked_input)
      allow(segment_class).to receive(:new).and_return(*chunked_input.map do |chunk|
        instance_double(segment_class, value: chunk)
      end)
    end

    it 'splits the line into chunks and creates Kin::Segment objects' do
      expect(subject.segments.size).to eq(chunked_input.size)
      expect(subject.segments.map(&:value)).to eq(chunked_input)
    end

    it 'caches the segments after the first call' do
      subject.segments # First call
      subject.segments # Second call
      expect(segment_class).to have_received(:new).exactly(chunked_input.size).times
    end
  end
end
