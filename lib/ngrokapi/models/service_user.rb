# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class ServiceUser
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :name,
        :active,
        :created_at,
        :roles

      def initialize(client: nil, attrs: {})
        @client = client
        @attrs = attrs
        @id = @attrs['id']
        unless @attrs['uri'].nil?
          @uri = URI(@attrs['uri'])
        end
        @name = @attrs['name']
        @active = @attrs['active']
        @created_at = @attrs['created_at']
        @roles = @attrs['roles']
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
      # Delete a service user by ID
      #
      # https://ngrok.com/docs/api-reference/serviceusers/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update attributes of a service user by ID.
      #
      # https://ngrok.com/docs/api-reference/serviceusers/update
      def update(
        name: nil,
        active: nil,
        roles: nil
      )
        result = @client.update(
          id: @id,
          name: name,
          active: active,
          roles: roles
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
