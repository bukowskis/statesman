require "json"

module Statesman
  module Adapters
    module ActiveRecordTransition
      def self.included(base)
        if ::ActiveRecord.respond_to?(:gem_version) &&
           ::ActiveRecord.gem_version >= Gem::Version.new('7.1.0.a')
          base.send(:serialize, :metadata, type: Hash, coder: YAML)
        else
          base.send(:serialize, :metadata, Hash)
        end
      end
    end
  end
end
