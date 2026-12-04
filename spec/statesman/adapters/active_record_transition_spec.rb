require "spec_helper"
require "json"

describe Statesman::Adapters::ActiveRecordTransition do
  let(:transition_class) { Class.new { def self.serialize(*_args); end } }

  describe "including behaviour" do
    if ::ActiveRecord.respond_to?(:gem_version) &&
       ::ActiveRecord.gem_version >= Gem::Version.new('7.1.0.a')
      it "calls Class.serialize with a Hash type and the YAML coder" do
        expect(transition_class).to receive(:serialize).
          with(:metadata, type: Hash, coder: YAML).once
        transition_class.send(:include, described_class)
      end
    else
      it "calls Class.serialize with Hash" do
        expect(transition_class).to receive(:serialize).
          with(:metadata, Hash).once
        transition_class.send(:include, described_class)
      end
    end
  end
end
