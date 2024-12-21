# frozen_string_literal: true

RSpec.describe Kin::FileEntry do
  let(:block) { build(:block_zeroes) }
  let(:digits_class) { Kin::Digits }

  subject { described_class.new(block) }

  describe '#initialize' do
    context 'with a valid block' do
      it 'initializes successfully and processes the block into lines and digits' do
        expect(subject.top.value).to    eq(' _  _  _  _  _  _  _  _  _ ')
        expect(subject.middle.value).to eq('| || || || || || || || || |')
        expect(subject.bottom.value).to eq('|_||_||_||_||_||_||_||_||_|')

        expect(subject.digits).to be_an_instance_of(digits_class)
      end
    end

    context 'with an invalid block' do
      it 'raises an InputError if the block is not a Kin::FileBlock' do
        expect { described_class.new('not a block') }
          .to raise_error(described_class::InputError)
      end
    end
  end

  describe 'delegated methods' do
    it 'delegates d1 to d9 to the digits object' do
      digits_instance = subject.digits
      expect(subject.d1).to eq(digits_instance.d1)
      expect(subject.d9).to eq(digits_instance.d9)
    end
  end
end
