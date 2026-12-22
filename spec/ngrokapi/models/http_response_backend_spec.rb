# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::HTTPResponseBackend do
  before(:each) do
    @client = class_double("HTTPResponseBackendsClient")
    @http_response_backend = NgrokAPI::Models::HTTPResponseBackend.new(client: @client, attrs: http_response_backend_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::HTTPResponseBackend.new(client: @client, attrs: http_response_backend_result)
      expect(@http_response_backend == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@http_response_backend.to_s).to eq http_response_backend_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@http_response_backend.client).to receive(:delete)
      @http_response_backend.delete
    end
  end
end
