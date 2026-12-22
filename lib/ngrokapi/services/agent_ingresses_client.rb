# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # https://ngrok.com/docs/api-reference/agentingresses
    class AgentIngressesClient
      # The API path for the requests
      PATH = '/agent_ingresses'
      # The List Property from the resulting API for list calls
      LIST_PROPERTY = 'ingresses'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # Create a new Agent Ingress. The ngrok agent can be configured to connect to
      # ngrok via the new set of addresses on the returned Agent Ingress.
      #
      # @param [string] description human-readable description of the use of this Agent Ingress. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this Agent Ingress. optional, max 4096 bytes
      # @param [string] domain the domain that you own to be used as the base domain name to generate regional agent ingress domains.
      # @param [AgentIngressCertPolicy] certificate_management_policy configuration for automatic management of TLS certificates for this domain, or null if automatic management is disabled. Optional.
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/create
      def create(description: "", metadata: "", domain:, certificate_management_policy: nil)
        path = '/agent_ingresses'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:domain] = domain if domain
        data[:certificate_management_policy] = certificate_management_policy if certificate_management_policy
        result = @client.post(path % replacements, data: data)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end

      ##
      # Create a new Agent Ingress. The ngrok agent can be configured to connect to
      # ngrok via the new set of addresses on the returned Agent Ingress.
      # Throws an exception if API error.
      #
      # @param [string] description human-readable description of the use of this Agent Ingress. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this Agent Ingress. optional, max 4096 bytes
      # @param [string] domain the domain that you own to be used as the base domain name to generate regional agent ingress domains.
      # @param [AgentIngressCertPolicy] certificate_management_policy configuration for automatic management of TLS certificates for this domain, or null if automatic management is disabled. Optional.
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/create
      def create!(description: "", metadata: "", domain:, certificate_management_policy: nil)
        path = '/agent_ingresses'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:domain] = domain if domain
        data[:certificate_management_policy] = certificate_management_policy if certificate_management_policy
        result = @client.post(path % replacements, data: data, danger: true)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end

      ##
      # Delete an Agent Ingress by ID
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/delete
      def delete(id: "")
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # Delete an Agent Ingress by ID
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/delete
      def delete!(id: "")
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end

      ##
      # Get the details of an Agent Ingress by ID.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/get
      def get(id: "")
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end

      ##
      # Get the details of an Agent Ingress by ID.
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/get
      def get!(id: "")
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end

      ##
      # List all Agent Ingresses owned by this account
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/list
      def list(
        before_id: nil,
        limit: nil,
        filter: nil,
        url: nil
      )
        result = @client.list(
          before_id: before_id,
          limit: limit,
          filter: filter,
          url: url,
          path: PATH
        )

        NgrokAPI::Models::Listable.new(
          client: self,
          attrs: result,
          list_property: LIST_PROPERTY,
          klass: NgrokAPI::Models::AgentIngress
        )
      end

      ##
      # List all Agent Ingresses owned by this account
      # Throws an exception if API error.
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/list
      def list!(
        before_id: nil,
        limit: nil,
        filter: nil,
        url: nil
      )
        result = @client.list(
          before_id: before_id,
          limit: limit,
          filter: filter,
          danger: true,
          url: url,
          path: PATH
        )

        NgrokAPI::Models::Listable.new(
          client: self,
          attrs: result,
          list_property: LIST_PROPERTY,
          klass: NgrokAPI::Models::AgentIngress,
          danger: true
        )
      end

      ##
      # Update attributes of an Agent Ingress by ID.
      #
      # @param [string] id
      # @param [string] description human-readable description of the use of this Agent Ingress. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this Agent Ingress. optional, max 4096 bytes
      # @param [AgentIngressCertPolicy] certificate_management_policy configuration for automatic management of TLS certificates for this domain, or null if automatic management is disabled. Optional.
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/update
      def update(id: "", description: nil, metadata: nil, certificate_management_policy: nil)
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:certificate_management_policy] = certificate_management_policy if certificate_management_policy
        result = @client.patch(path % replacements, data: data)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end

      ##
      # Update attributes of an Agent Ingress by ID.
      # Throws an exception if API error.
      #
      # @param [string] id
      # @param [string] description human-readable description of the use of this Agent Ingress. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this Agent Ingress. optional, max 4096 bytes
      # @param [AgentIngressCertPolicy] certificate_management_policy configuration for automatic management of TLS certificates for this domain, or null if automatic management is disabled. Optional.
      # @return [NgrokAPI::Models::AgentIngress] result from the API request
      #
      # https://ngrok.com/docs/api-reference/agentingresses/update
      def update!(id: "", description: nil, metadata: nil, certificate_management_policy: nil)
        path = '/agent_ingresses/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:certificate_management_policy] = certificate_management_policy if certificate_management_policy
        result = @client.patch(path % replacements, data: data, danger: true)
        NgrokAPI::Models::AgentIngress.new(client: self, attrs: result)
      end
    end
  end
end
