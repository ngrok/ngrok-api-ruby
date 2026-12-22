# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class IPPolicyRule
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :created_at,
        :description,
        :metadata,
        :cidr,
        :ip_policy,
        :action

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
        @cidr = @attrs['cidr']
        @ip_policy = @attrs['ip_policy']
        @action = @attrs['action']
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
      # Delete an IP policy rule.
      #
      # https://ngrok.com/docs/api-reference/ippolicyrules/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update attributes of an IP policy rule by ID
      #
      # https://ngrok.com/docs/api-reference/ippolicyrules/update
      def update(
        description: nil,
        metadata: nil,
        cidr: nil
      )
        result = @client.update(
          id: @id,
          description: description,
          metadata: metadata,
          cidr: cidr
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
