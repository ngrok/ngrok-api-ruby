# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

require 'uri'

module NgrokAPI
  module Models
    class FailoverBackend
      attr_reader :client,
        :attrs,
        :id,
        :uri,
        :created_at,
        :description,
        :metadata,
        :backends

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
        @backends = @attrs['backends']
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
      # Delete a Failover backend by ID.
      #
      # https://ngrok.com/docs/api-reference/failoverbackends/delete
      def delete
        @client.delete(
          id: @id
        )
      end

      ##
      # Update Failover backend by ID
      #
      # https://ngrok.com/docs/api-reference/failoverbackends/update
      def update(
        description: nil,
        metadata: nil,
        backends: []
      )
        result = @client.update(
          id: @id,
          description: description,
          metadata: metadata,
          backends: backends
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
