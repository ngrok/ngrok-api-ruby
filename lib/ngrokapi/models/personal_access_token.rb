# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class PersonalAccessToken
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :description,
        :token,
        :created_at,
        :expires_at,
        :revoked_at,
        :scopes,
        :acl

      def initialize(client: nil, attrs: {})
        @client = client
        @attrs = attrs
        @id = @attrs['id']
        unless @attrs['uri'].nil?
          @uri = URI(@attrs['uri'])
        end
        @description = @attrs['description']
        @token = @attrs['token']
        @created_at = @attrs['created_at']
        @expires_at = @attrs['expires_at']
        @revoked_at = @attrs['revoked_at']
        @scopes = @attrs['scopes']
        @acl = @attrs['acl']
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
      # Delete an access token by ID. The token stops working within about two minutes
      # and disappears from Get/List, but is not permanently removed -- it may be
      # restored by an ngrok operator as part of a support request. Agents that
      # connected with the token disconnect when it stops working, and they cannot
      # reconnect with it.
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update the description, scopes, or acl of an access token by ID.
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/update
      def update(
        description: nil,
        scopes: nil,
        acl: nil
      )
        result = @client.update(
          id: @id,
          description: description,
          scopes: scopes,
          acl: acl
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
