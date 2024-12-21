# frozen_string_literal: true

RSpec.describe Kin::PolicyNumber do
  let(:digit) { build(:digit_zero) }
  let(:digits) { build(:digits_valid) }
  let(:checksum) { instance_double(Kin::Checksum, call: true) }
  let(:valid_digit) { instance_double('Kin::Digit', digit: instance_double('Value', value: 1)) }

  before do
    allow(Kin::Checksum).to receive(:new).with(digits).and_return(checksum)
  end

  subject { described_class.new(digits) }

  describe '#initialize' do
    it 'raises an error if the input is not a Kin::Digits instance' do
      expect { described_class.new('invalid input') }
        .to raise_error(described_class::InputError)
    end

    it 'initializes successfully with valid digits' do
      expect(subject.c1).to eq('1')
      expect(subject.c9).to eq('9')
    end
  end

  describe '#valid?' do
    it 'returns true if the checksum is valid' do
      expect(subject.valid?).to be true
    end
  end

  describe '#checksum?' do
    it 'calls the checksum object' do
      expect(subject.checksum?).to be true
      expect(checksum).to have_received(:call)
    end
  end

  describe '#err?' do
    context 'when invalid but not ill-formed' do
      before { allow(subject).to receive(:checksum?).and_return(false) }
      it 'returns true' do
        expect(subject.err?).to be true
      end
    end

    context 'when valid' do
      it 'returns false' do
        expect(subject.err?).to be false
      end
    end
  end

  describe '#ill?' do
    context 'when containing a ?' do
      before { allow(subject).to receive(:to_s).and_return('123?56789') }
      it 'returns true' do
        expect(subject.ill?).to be true
      end
    end

    context 'when not containing a ?' do
      it 'returns false' do
        expect(subject.ill?).to be false
      end
    end
  end

  describe '#variants' do
    it 'returns variants of the policy number' do
      expect(subject.variants.size).to eq(1152)
    end
  end

  describe '#valid_variants' do
    it 'filters valid variants' do
      # expect(subject.valid_variants.size).to eq()
    end
  end

  describe '#to_status' do
    context 'when err?' do
      before { allow(subject).to receive(:err?).and_return(true) }
      it 'returns ERR' do
        expect(subject.to_status).to eq('ERR')
      end
    end

    context 'when ill?' do
      before { allow(subject).to receive(:ill?).and_return(true) }
      it 'returns ILL' do
        expect(subject.to_status).to eq('ILL')
      end
    end

    context 'when neither err? nor ill?' do
      it 'returns nil' do
        expect(subject.to_status).to be_nil
      end
    end
  end

  describe '#to_summary' do
    it 'returns a summary string' do
      expect(subject.to_summary).to eq('123456789 ')
    end
  end
end
