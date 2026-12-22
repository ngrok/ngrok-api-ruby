# frozen_string_literal: true

# Code generated for API Clients. DO NOT EDIT.

module NgrokAPI
  module Services
    ##
    # TLS Certificates are pairs of x509 certificates and their matching private
    #  key that can be used to terminate TLS traffic. TLS certificates are unused
    #  until they are attached to a Domain. TLS Certificates may also be
    #  provisioned by ngrok automatically for domains on which you have enabled
    #  automated certificate provisioning.
    #
    # https://ngrok.com/docs/api-reference/tlscertificates
    class TLSCertificatesClient
      # The API path for the requests
      PATH = '/tls_certificates'
      # The List Property from the resulting API for list calls
      LIST_PROPERTY = 'tls_certificates'

      attr_reader :client

      def initialize(client:)
        @client = client
      end

      ##
      # Upload a new TLS certificate
      #
      # @param [string] description human-readable description of this TLS certificate. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this TLS certificate. optional, max 4096 bytes.
      # @param [string] certificate_pem chain of PEM-encoded certificates, leaf first. See `Certificate Bundles <https://ngrok.com/docs/cloud-edge/endpoints#certificate-chains>`_.
      # @param [string] private_key_pem private key for the TLS certificate, PEM-encoded. See `Private Keys <https://ngrok.com/docs/cloud-edge/endpoints#private-keys>`_.
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/create
      def create(description: "", metadata: "", certificate_pem:, private_key_pem:)
        path = '/tls_certificates'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:certificate_pem] = certificate_pem if certificate_pem
        data[:private_key_pem] = private_key_pem if private_key_pem
        result = @client.post(path % replacements, data: data)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end

      ##
      # Upload a new TLS certificate
      # Throws an exception if API error.
      #
      # @param [string] description human-readable description of this TLS certificate. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this TLS certificate. optional, max 4096 bytes.
      # @param [string] certificate_pem chain of PEM-encoded certificates, leaf first. See `Certificate Bundles <https://ngrok.com/docs/cloud-edge/endpoints#certificate-chains>`_.
      # @param [string] private_key_pem private key for the TLS certificate, PEM-encoded. See `Private Keys <https://ngrok.com/docs/cloud-edge/endpoints#private-keys>`_.
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/create
      def create!(description: "", metadata: "", certificate_pem:, private_key_pem:)
        path = '/tls_certificates'
        replacements = {
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        data[:certificate_pem] = certificate_pem if certificate_pem
        data[:private_key_pem] = private_key_pem if private_key_pem
        result = @client.post(path % replacements, data: data, danger: true)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end

      ##
      # Delete a TLS certificate
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/delete
      def delete(id: "")
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements)
      end

      ##
      # Delete a TLS certificate
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::Empty] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/delete
      def delete!(id: "")
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        @client.delete(path % replacements, danger: true)
      end

      ##
      # Get detailed information about a TLS certificate
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/get
      def get(id: "")
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end

      ##
      # Get detailed information about a TLS certificate
      # Throws an exception if API error.
      #
      # @param [string] id a resource identifier
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/get
      def get!(id: "")
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        result = @client.get(path % replacements, data: data, danger: true)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end

      ##
      # List all TLS certificates on this account
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/list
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
          klass: NgrokAPI::Models::TLSCertificate
        )
      end

      ##
      # List all TLS certificates on this account
      # Throws an exception if API error.
      #
      # @param [string] before_id Expects a resource ID as its input. Returns earlier entries in the result set, sorted by ID.
      # @param [string] limit Constrains the number of results in the dataset. See the `API Overview <https://ngrok.com/docs/api/index#pagination>`_ for details.
      # @param [string] filter A CEL expression to filter the list results. Supports logical and comparison operators to match on fields such as ``id``, ``metadata``, ``created_at``, and more. See ngrok API Filtering for syntax and field details: `https://ngrok.com/docs/api/api-filtering <https://ngrok.com/docs/api/api-filtering>`_.
      # @param [string] url optional and mutually exclusive from before_id and limit
      # @return [NgrokAPI::Models::Listable] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/list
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
          klass: NgrokAPI::Models::TLSCertificate,
          danger: true
        )
      end

      ##
      # Update attributes of a TLS Certificate by ID
      #
      # @param [string] id
      # @param [string] description human-readable description of this TLS certificate. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this TLS certificate. optional, max 4096 bytes.
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/update
      def update(id: "", description: nil, metadata: nil)
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        result = @client.patch(path % replacements, data: data)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end

      ##
      # Update attributes of a TLS Certificate by ID
      # Throws an exception if API error.
      #
      # @param [string] id
      # @param [string] description human-readable description of this TLS certificate. optional, max 255 bytes.
      # @param [string] metadata arbitrary user-defined machine-readable data of this TLS certificate. optional, max 4096 bytes.
      # @return [NgrokAPI::Models::TLSCertificate] result from the API request
      #
      # https://ngrok.com/docs/api-reference/tlscertificates/update
      def update!(id: "", description: nil, metadata: nil)
        path = '/tls_certificates/%{id}'
        replacements = {
          id: id,
        }
        data = {}
        data[:description] = description if description
        data[:metadata] = metadata if metadata
        result = @client.patch(path % replacements, data: data, danger: true)
        NgrokAPI::Models::TLSCertificate.new(client: self, attrs: result)
      end
    end
  end
end
