# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule
    class EdgeRouteCircuitBreakerModuleClient
      # The API path for the requests
      PATH = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # @param [string] edge_id
      # @param [string] id
      # @param [EndpointCircuitBreaker] a_module
      # @return [NgrokAPI::Models::EndpointCircuitBreaker] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/replace
      def replace(edge_id: "", id: "", a_module: nil)
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        data = a_module
        result = @client.put(path % replacements, data: data)
        NgrokAPI::Models::EndpointCircuitBreaker.new(client: self, attrs: result)
      end

      ##
      # @param [string] edge_id
      # @param [string] id
      # @param [EndpointCircuitBreaker] a_module
      # @return [NgrokAPI::Models::EndpointCircuitBreaker] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/replace
      def replace!(edge_id: "", id: "", a_module: nil)
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        data = a_module
        result = @client.put(path % replacements, data: data, danger: true)
        NgrokAPI::Models::EndpointCircuitBreaker.new(client: self, attrs: result)
      end

      ##
      # @param [string] edge_id unique identifier of this edge
      # @param [string] id unique identifier of this edge route
      # @return [NgrokAPI::Models::EndpointCircuitBreaker] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/get
      def get(edge_id: "", id: "")
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::EndpointCircuitBreaker.new(client: self, attrs: result)
      end

      ##
      # @param [string] edge_id unique identifier of this edge
      # @param [string] id unique identifier of this edge route
      # @return [NgrokAPI::Models::EndpointCircuitBreaker] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/get
      def get!(edge_id: "", id: "")
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::EndpointCircuitBreaker.new(client: self, attrs: result)
      end

      ##
      # @param [string] edge_id unique identifier of this edge
      # @param [string] id unique identifier of this edge route
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/delete
      def delete(edge_id: "", id: "")
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # @param [string] edge_id unique identifier of this edge
      # @param [string] id unique identifier of this edge route
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/edgeroutecircuitbreakermodule/delete
      def delete!(edge_id: "", id: "")
        path = '/edges/https/%{edge_id}/routes/%{id}/circuit_breaker'
        replacements = {
          edge_id: edge_id,
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end
    end
  end
end
