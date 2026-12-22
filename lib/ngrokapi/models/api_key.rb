# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class APIKey
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :description,
        :metadata,
        :created_at,
        :token,
        :owner_id

      def initialize(client: nil, attrs: {})
        @client = client
        @attrs = attrs
        @id = @attrs['id']
        unless @attrs['uri'].nil?
          @uri = URI(@attrs['uri'])
        end
        @description = @attrs['description']
        @metadata = @attrs['metadata']
        @created_at = @attrs['created_at']
        @token = @attrs['token']
        @owner_id = @attrs['owner_id']
      end

      def ==(other)
        @attrs == other.attrs
      end

      def to_s
        @attrs.reject { |key, _| %w(token).include?(key.to_s) }.to_s
      end
      alias inspect to_s

      def to_h
        @attrs.to_h
      end

      ##
      # Delete an API key by ID
      #
      # https://ngrok.com/docs/api-reference/apikeys/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update attributes of an API key by ID.
      #
      # https://ngrok.com/docs/api-reference/apikeys/update
      def update(
        description: nil,
        metadata: nil
      )
        result = @client.update(
          id: @id,
          description: description,
          metadata: metadata
        )
        # Non-bang methods return error bodies without a resource ID.
        if result.id && result.id == @id
          # The API returns the token only on creation.
          initialize(client: @client, attrs: @attrs.slice('token').merge(result.attrs))
        end
        result
      end
    end
  end
end
