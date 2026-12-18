# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # Tunnel Credentials are ngrok agent authtokens. They authorize the ngrok
    #  agent to connect the ngrok service as your account. They are installed with
    #  the `ngrok config add-authtoken` command or by specifying it in the `ngrok.yml`
    #  configuration file with the `authtoken` property.
    #
    # https://ngrok.com/docs/api-reference/credentials
    class CredentialsClient
      # The API path for the requests
      PATH = '/credentials'
      # The List Property from the resulting API for list calls
      LIST_PROPERTY = 'credentials'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # Create a new tunnel authtoken credential. This authtoken credential can be used
      # to start a new tunnel session. The response to this API call is the only time
      # the generated token is available. If you need it for future use, you must save
      # it securely yourself.
      #
      # @param [string] description human-readable description of who or what will use the credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @param [string] owner_id If supplied at credential creation, ownership will be assigned to the specified User or Service User. Only admins may specify an owner other than themselves. Defaults to the authenticated User or Service User. Accepts one of: User ID, User email, or SCIM User ID.
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/create
      def create(description: "", metadata: "", acl: [], owner_id: nil, owner_email: "", precomputed_token: nil, scim_user_id: "")
        path = '/credentials'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        data[:owner_id] = owner_id if owner_id
        result = @client.post(path % replacements, data: data)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end

      ##
      # Create a new tunnel authtoken credential. This authtoken credential can be used
      # to start a new tunnel session. The response to this API call is the only time
      # the generated token is available. If you need it for future use, you must save
      # it securely yourself.
      # Throws an exception if API error.
      #
      # @param [string] description human-readable description of who or what will use the credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @param [string] owner_id If supplied at credential creation, ownership will be assigned to the specified User or Service User. Only admins may specify an owner other than themselves. Defaults to the authenticated User or Service User. Accepts one of: User ID, User email, or SCIM User ID.
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/create
      def create!(description: "", metadata: "", acl: [], owner_id: nil, owner_email: "", precomputed_token: nil, scim_user_id: "")
        path = '/credentials'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        data[:owner_id] = owner_id if owner_id
        result = @client.post(path % replacements, data: data, danger: true)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end

      ##
      # Delete a tunnel authtoken credential by ID
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/delete
      def delete(id: "")
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # Delete a tunnel authtoken credential by ID
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/delete
      def delete!(id: "")
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end

      ##
      # Get detailed information about a tunnel authtoken credential
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/get
      def get(id: "")
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end

      ##
      # Get detailed information about a tunnel authtoken credential
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/get
      def get!(id: "")
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end

      ##
      # List all tunnel authtoken credentials on this account
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/list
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
          klass: NgrokAPI::Models::Credential
        )
      end

      ##
      # List all tunnel authtoken credentials on this account
      # Throws an exception if API error.
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/list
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
          klass: NgrokAPI::Models::Credential,
          danger: true
        )
      end

      ##
      # Update attributes of an tunnel authtoken credential by ID
      #
      # @param [string] id
      # @param [string] description human-readable description of who or what will use the credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/update
      def update(id: "", description: nil, metadata: nil, acl: nil)
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end

      ##
      # Update attributes of an tunnel authtoken credential by ID
      # Throws an exception if API error.
      #
      # @param [string] id
      # @param [string] description human-readable description of who or what will use the credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @return [NgrokAPI::Models::Credential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/credentials/update
      def update!(id: "", description: nil, metadata: nil, acl: nil)
        path = '/credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data, danger: true)
        NgrokAPI::Models::Credential.new(client: self, attrs: result)
      end
    end
  end
end
