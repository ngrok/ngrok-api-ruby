# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Models
    class EndpointWebhookValidation
      attr_reader :client,
        :attrs,
        :enabled,
        :provider,
        :secret

      def initialize(client: nil, attrs: {})
        @client = client
        @attrs = attrs
        @enabled = @attrs['enabled']
        @provider = @attrs['provider']
        @secret = @attrs['secret']
      end

      def ==(other)
        @attrs == other.attrs
      end

      def to_s
        @attrs.reject { |key, _| %w(secret).include?(key.to_s) }.to_s
      end
      alias inspect to_s

      def to_h
        @attrs.to_h
      end
    end
  end
end
