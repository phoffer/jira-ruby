# frozen_string_literal: true

module JIRA
  module Inflector
    def self.pluralize(str)
      inflector.pluralize(str)
    end

    def self.classify(str)
      inflector.classify(str)
    end

    def self.constantize(str)
      inflector.constantize(str)
    end

    def self.inflector
      @inflector ||= detect_inflector
    end

    def self.detect_inflector
      if defined?(Dry::Inflector)
        dry_inflector
      elsif defined?(ActiveSupport::Inflector)
        activesupport_inflector
      else
        begin
          require 'dry-inflector'
          dry_inflector
        rescue LoadError
          begin
            require 'active_support/inflector'
            activesupport_inflector
          rescue LoadError
            raise 'No inflector library found. Please install either `activesupport or dry-inflector gem.'
          end
        end
      end
    end

    def self.dry_inflector
      Dry::Inflector.new do |inflector|
        inflector.singular(/status$/, 'status')
      end
    end

    def self.activesupport_inflector
      ActiveSupport::Inflector.inflections do |inflector|
        inflector.singular(/status$/, 'status')
      end
      ActiveSupport::Inflector
    end
  end
end
