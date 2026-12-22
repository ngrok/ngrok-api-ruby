# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class SSHCertificateAuthority
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :created_at,
        :description,
        :metadata,
        :public_key,
        :key_type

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
        @public_key = @attrs['public_key']
        @key_type = @attrs['key_type']
      end

      def ==(other)
        @attrs == other.attrs
      end

      def to_s
        @attrs.to_s
      end

      def to_h
        @attrs.to_h
      end

      ##
      # Delete an SSH Certificate Authority
      #
      # https://ngrok.com/docs/api-reference/sshcertificateauthorities/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update an SSH Certificate Authority
      #
      # https://ngrok.com/docs/api-reference/sshcertificateauthorities/update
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
          initialize(client: @client, attrs: result.attrs)
        end
        result
      end
    end
  end
end
