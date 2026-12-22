# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # SSH Credentials are SSH public keys that can be used to start SSH tunnels
    #  via the ngrok SSH tunnel gateway.
    #
    # https://ngrok.com/docs/api-reference/sshcredentials
    class SSHCredentialsClient
      # The API path for the requests
      PATH = '/ssh_credentials'
      # The List Property from the resulting API for list calls
      LIST_PROPERTY = 'ssh_credentials'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # Create a new ssh_credential from an uploaded public SSH key. This ssh credential
      # can be used to start new tunnels via ngrok's SSH gateway.
      #
      # @param [string] description human-readable description of who or what will use the ssh credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this ssh credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @param [string] public_key the PEM-encoded public key of the SSH keypair that will be used to authenticate
      # @param [string] owner_id If supplied at credential creation, ownership will be assigned to the specified User or Bot. Only admins may specify an owner other than themselves. Defaults to the authenticated User or Bot.
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/create
      def create(description: "", metadata: "", acl: [], public_key:, owner_id: nil, owner_email: "", scim_user_id: "")
        path = '/ssh_credentials'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        data[:public_key] = public_key if public_key
        data[:owner_id] = owner_id if owner_id
        result = @client.post(path % replacements, data: data)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end

      ##
      # Create a new ssh_credential from an uploaded public SSH key. This ssh credential
      # can be used to start new tunnels via ngrok's SSH gateway.
      # Throws an exception if API error.
      #
      # @param [string] description human-readable description of who or what will use the ssh credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this ssh credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @param [string] public_key the PEM-encoded public key of the SSH keypair that will be used to authenticate
      # @param [string] owner_id If supplied at credential creation, ownership will be assigned to the specified User or Bot. Only admins may specify an owner other than themselves. Defaults to the authenticated User or Bot.
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/create
      def create!(description: "", metadata: "", acl: [], public_key:, owner_id: nil, owner_email: "", scim_user_id: "")
        path = '/ssh_credentials'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        data[:public_key] = public_key if public_key
        data[:owner_id] = owner_id if owner_id
        result = @client.post(path % replacements, data: data, danger: true)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end

      ##
      # Delete an ssh_credential by ID
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/delete
      def delete(id: "")
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # Delete an ssh_credential by ID
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/delete
      def delete!(id: "")
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end

      ##
      # Get detailed information about an ssh_credential
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/get
      def get(id: "")
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end

      ##
      # Get detailed information about an ssh_credential
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/get
      def get!(id: "")
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end

      ##
      # List all ssh credentials on this account
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/list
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
          klass: NgrokAPI::Models::SSHCredential
        )
      end

      ##
      # List all ssh credentials on this account
      # Throws an exception if API error.
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/list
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
          klass: NgrokAPI::Models::SSHCredential,
          danger: true
        )
      end

      ##
      # Update attributes of an ssh_credential by ID
      #
      # @param [string] id
      # @param [string] description human-readable description of who or what will use the ssh credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this ssh credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/update
      def update(id: "", description: nil, metadata: nil, acl: nil)
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end

      ##
      # Update attributes of an ssh_credential by ID
      # Throws an exception if API error.
      #
      # @param [string] id
      # @param [string] description human-readable description of who or what will use the ssh credential to authenticate. Optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this ssh credential. Optional, max 4096 bytes.
      # @param [List<string>] acl optional list of ACL rules. If unspecified, the credential will have no restrictions. ACL rules include the ``bind`` rule and the ``traffic_policy:deny`` rule. The ``bind`` rule allows the caller to restrict what domains, addresses, and labels the token is allowed to bind. For example, to allow the token to open a tunnel on example.ngrok.io your ACL would include the rule ``bind:example.ngrok.io``. Bind rules for domains may specify a leading wildcard to match multiple domains with a common suffix. For example, you may specify a rule of ``bind:*.example.com`` which will allow ``x.example.com``, ``y.example.com``, ``*.example.com``, etc. Bind rules for labels may specify a wildcard key and/or value to match multiple labels. For example, you may specify a rule of ``bind:*=example`` which will allow ``x=example``, ``y=example``, etc. The ``traffic_policy:deny`` rule stops the token from setting a Traffic Policy on its agent endpoints. Without it, an agent can use a Traffic Policy to forward traffic to any other endpoint in the account. This is true even when ``bind`` rules restrict the endpoints it can create. A rule of ``'*'`` permits all binds. It does not override ``traffic_policy:deny``.
      # @return [NgrokAPI::Models::SSHCredential] result from the API request
      #
      # https://ngrok.com/docs/api-reference/sshcredentials/update
      def update!(id: "", description: nil, metadata: nil, acl: nil)
        path = '/ssh_credentials/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:acl] = acl if acl
        result = @client.patch(path % replacements, data: data, danger: true)
        NgrokAPI::Models::SSHCredential.new(client: self, attrs: result)
      end
    end
  end
end
