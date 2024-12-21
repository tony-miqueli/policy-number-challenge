# frozen_string_literal: true

RSpec.describe Kin::PrdFile do
  let(:path) { 'test.prd' }
  let(:file_lines) { %w[line1 line2 line3 line4 line5 line6 line7 line8] }
  let(:blocks) { file_lines.each_slice(4).to_a }
  let(:file_block_class) { Kin::FileBlock }
  let(:file_entry_class) { Kin::FileEntry }
  let(:policy_number_class) { Kin::PolicyNumber }
  let(:file_block_instances) { blocks.map { |_block| instance_double(file_block_class) } }
  let(:file_entry_instances) do
    file_block_instances.map do |_block|
      instance_double(file_entry_class, digits: instance_double(Kin::Digits))
    end
  end
  let(:policy_numbers) { file_entry_instances.map { |_entry| instance_double(policy_number_class) } }

  subject { described_class.new(path) }

  before do
    allow(File).to receive(:readlines).with(path, chomp: true).and_return(file_lines)
    allow(file_block_class).to receive(:new).and_return(*file_block_instances)
    allow(file_entry_class).to receive(:new).and_return(*file_entry_instances)
    allow(policy_number_class).to receive(:new).and_return(*policy_numbers)
  end

  describe '#initialize' do
    it 'initializes with the provided path' do
      expect(subject.path).to eq(path)
    end
  end

  describe '#lines' do
    it 'reads lines from the file' do
      expect(subject.lines).to eq(file_lines)
    end

    it 'caches the result' do
      subject.lines
      subject.lines
      expect(File).to have_received(:readlines).once
    end
  end

  describe '#blocks' do
    it 'divides the lines into blocks and creates Kin::FileBlock objects' do
      expect(subject.blocks).to eq(file_block_instances)
      expect(file_block_class).to have_received(:new).exactly(blocks.size).times
    end
  end

  describe '#entries' do
    it 'creates Kin::FileEntry objects from the blocks' do
      expect(subject.entries).to eq(file_entry_instances)
      expect(file_entry_class).to have_received(:new).exactly(file_block_instances.size).times
    end
  end

  describe '#policy_numbers' do
    it 'extracts policy numbers from the entries' do
      expect(subject.policy_numbers).to eq(policy_numbers)
      expect(policy_number_class).to have_received(:new).exactly(file_entry_instances.size).times
    end
  end
end
