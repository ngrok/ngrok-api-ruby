# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # Access tokens are scoped bearer credentials for the ngrok agent, the ngrok
    #  API, and the ngrok MCP server. A token acts as its owner, a user or a
    #  service user, and can use only its scopes, and only while the owner's
    #  current role still grants them. The token value is returned only when it
    #  is created; store it securely.
    #
    # https://ngrok.com/docs/api-reference/personalaccesstokens
    class PersonalAccessTokensClient
      # The API path for the requests
      PATH = '/access_tokens'
      # The List Property from the resulting API for list calls
      LIST_PROPERTY = 'tokens'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # Create a new access token. The token value is returned only in this response and
      # can't be retrieved later. If you lose it, create a new token.
      #
      # @param [string] description human-readable description of this token. Optional, max 255 bytes.
      # @param [datetime (RFC3339 string)] expires_at optional expiration time for this token. If unset the token does not expire.
      # @param [List<string>] scopes scopes this token can use, for example ``["endpoints:read"]``. Each must be a scope you can grant.
      # @param [List<string>] acl optional rules that limit what this token can reach. ``bind:`` rules limit the endpoints its agent can start. ``connect:`` rules limit the private endpoints it can dial, for example ``connect:*.staging.internal``. ``traffic_policy:deny`` stops its agent from setting a Traffic Policy. The acl doesn't limit the API calls the token's scopes allow.
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/create
      def create(description: "", expires_at: nil, scopes: [], acl: [])
        path = '/access_tokens'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:expires_at] = expires_at if expires_at
        data[:scopes] = scopes if scopes
        data[:acl] = acl if acl
        result = @client.post(path % replacements, data: data)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end

      ##
      # Create a new access token. The token value is returned only in this response and
      # can't be retrieved later. If you lose it, create a new token.
      # Throws an exception if API error.
      #
      # @param [string] description human-readable description of this token. Optional, max 255 bytes.
      # @param [datetime (RFC3339 string)] expires_at optional expiration time for this token. If unset the token does not expire.
      # @param [List<string>] scopes scopes this token can use, for example ``["endpoints:read"]``. Each must be a scope you can grant.
      # @param [List<string>] acl optional rules that limit what this token can reach. ``bind:`` rules limit the endpoints its agent can start. ``connect:`` rules limit the private endpoints it can dial, for example ``connect:*.staging.internal``. ``traffic_policy:deny`` stops its agent from setting a Traffic Policy. The acl doesn't limit the API calls the token's scopes allow.
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/create
      def create!(description: "", expires_at: nil, scopes: [], acl: [])
        path = '/access_tokens'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:expires_at] = expires_at if expires_at
        data[:scopes] = scopes if scopes
        data[:acl] = acl if acl
        result = @client.post(path % replacements, data: data, danger: true)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end

      ##
      # Delete an access token by ID. The token stops working within about two minutes
      # and disappears from Get/List, but is not permanently removed -- it may be
      # restored by an ngrok operator as part of a support request. Agents that
      # connected with the token disconnect when it stops working, and they cannot
      # reconnect with it.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/delete
      def delete(id: "")
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # Delete an access token by ID. The token stops working within about two minutes
      # and disappears from Get/List, but is not permanently removed -- it may be
      # restored by an ngrok operator as part of a support request. Agents that
      # connected with the token disconnect when it stops working, and they cannot
      # reconnect with it.
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/delete
      def delete!(id: "")
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end

      ##
      # Revoke an access token by ID. The token stops working within about two minutes.
      # Unlike Delete, a revoked token remains visible in Get/List responses. Agents
      # that connected with the token disconnect when it stops working, and they cannot
      # reconnect with it.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/revoke
      def revoke(id: "")
        path = '/access_tokens/%{id}/revoke'
        replacements = {
          id: id,
        }
        @client.post(path % replacements)
      end

      ##
      # Revoke an access token by ID. The token stops working within about two minutes.
      # Unlike Delete, a revoked token remains visible in Get/List responses. Agents
      # that connected with the token disconnect when it stops working, and they cannot
      # reconnect with it.
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/revoke
      def revoke!(id: "")
        path = '/access_tokens/%{id}/revoke'
        replacements = {
          id: id,
        }
        @client.post(path % replacements, danger: true)
      end

      ##
      # Get an access token by ID.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/get
      def get(id: "")
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end

      ##
      # Get an access token by ID.
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/get
      def get!(id: "")
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end

      ##
      # List all access tokens for this account
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/list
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
          klass: NgrokAPI::Models::PersonalAccessToken
        )
      end

      ##
      # List all access tokens for this account
      # Throws an exception if API error.
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/list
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
          klass: NgrokAPI::Models::PersonalAccessToken,
          danger: true
        )
      end

      ##
      # Update the description, scopes, or acl of an access token by ID.
      #
      # @param [string] id unique identifier of the access token to update
      # @param [string] description human-readable description of this token. Optional, max 255 bytes.
      # @param [List<string>] scopes replaces the token's scopes. Omit to keep them.
      # @param [List<string>] acl replaces the token's acl rules. Omit to keep them. An empty list removes the acl.
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/update
      def update(id: "", description: nil, scopes: nil, acl: nil)
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:scopes] = scopes if scopes
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end

      ##
      # Update the description, scopes, or acl of an access token by ID.
      # Throws an exception if API error.
      #
      # @param [string] id unique identifier of the access token to update
      # @param [string] description human-readable description of this token. Optional, max 255 bytes.
      # @param [List<string>] scopes replaces the token's scopes. Omit to keep them.
      # @param [List<string>] acl replaces the token's acl rules. Omit to keep them. An empty list removes the acl.
      # @return [NgrokAPI::Models::PersonalAccessToken] result from the API request
      #
      # https://ngrok.com/docs/api-reference/personalaccesstokens/update
      def update!(id: "", description: nil, scopes: nil, acl: nil)
        path = '/access_tokens/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:scopes] = scopes if scopes
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data, danger: true)
        NgrokAPI::Models::PersonalAccessToken.new(client: self, attrs: result)
      end
    end
  end
end
