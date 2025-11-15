# frozen_string_literal: true

require 'forwardable'

module JIRA
  class HTTPError < StandardError
    extend Forwardable

    def_instance_delegators :@response, :code
    attr_reader :response, :message

    def initialize(response)
      @response = response
      @message = parse_message(response)
    end

    def parse_message(response)
      if response.respond_to?(:message) && !response.message.empty?
        response.message
      elsif response.respond_to?(:body)
        response.body
      end
    end
  end
end
