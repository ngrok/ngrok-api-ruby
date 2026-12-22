# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class Credential
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :created_at,
        :description,
        :metadata,
        :token,
        :acl,
        :owner_id

      def initialize(client: nil, attrs: {})
        @client = client
        @attrs = attrs
        @id = @attrs['id']
        unless @attrs['uri'].nil?
          @uri = URI(@attrs['uri'])
        end
        @created_at = @attrs['created_at']
        @description = @attrs['description']
        @metadata = @attrs['metadata']
        @token = @attrs['token']
        @acl = @attrs['acl']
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
      # Delete a tunnel authtoken credential by ID
      #
      # https://ngrok.com/docs/api-reference/credentials/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update attributes of an tunnel authtoken credential by ID
      #
      # https://ngrok.com/docs/api-reference/credentials/update
      def update(
        description: nil,
        metadata: nil,
        acl: nil
      )
        @description = description if description
        @metadata = metadata if metadata
        @acl = acl if acl
        @client.update(
          id: @id,
          description: description,
          metadata: metadata,
          acl: acl
        )
      end
    end
  end
end
