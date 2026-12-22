# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class SSHCredential
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :created_at,
        :description,
        :metadata,
        :public_key,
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
        @public_key = @attrs['public_key']
        @acl = @attrs['acl']
        @owner_id = @attrs['owner_id']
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
      # Delete an ssh_credential by ID
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update attributes of an ssh_credential by ID
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/update
      def update(
        description: nil,
        metadata: nil,
        acl: nil
      )
        result = @client.update(
          id: @id,
          description: description,
          metadata: metadata,
          acl: acl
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
