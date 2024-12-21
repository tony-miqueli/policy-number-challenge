# frozen_string_literal: true

RSpec.describe Kin::Service do
  let(:prd_file_class) { Kin::PrdFile }
  let(:policy_number_class) { Kin::PolicyNumber }
  let(:file_instance) { instance_double(prd_file_class) }
  let(:policy_numbers) do
    Array.new(3) do
      instance_double(policy_number_class, to_summary_and_resolved: 'Policy Summary')
    end
  end

  before do
    allow(prd_file_class).to receive(:new).and_return(file_instance)
    allow(file_instance).to receive(:policy_numbers).and_return(policy_numbers)
  end

  subject { described_class.new }

  describe '#initialize' do
    it 'loads the input file using Kin::PrdFile' do
      expect(subject.file).to eq(file_instance)
    end

    it 'raises an error if the file does not exist' do
      allow(prd_file_class).to receive(:new).and_raise(Errno::ENOENT)
      expect { described_class.new }.to raise_error(Errno::ENOENT)
    end
  end

  describe '#call' do
    it 'outputs the summaries and resolutions of all policy numbers' do
      expect { subject.call }.to output(/Policy Summary/).to_stdout
      policy_numbers.each do |pn|
        expect(pn).to have_received(:to_summary_and_resolved).at_least(:once)
      end
    end

    it 'returns nil' do
      expect(subject.call).to be_nil
    end
  end

  describe 'private #policy_numbers' do
    it 'retrieves and caches policy numbers from the file' do
      expect(subject.send(:policy_numbers)).to eq(policy_numbers)
      expect(file_instance).to have_received(:policy_numbers).once
    end
  end
end
