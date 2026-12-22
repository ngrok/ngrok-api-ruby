# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::EndpointOAuthAmazon do
  before(:each) do
    @client = class_double("EndpointOAuthAmazonsClient")
    @endpoint_o_auth_amazon = NgrokAPI::Models::EndpointOAuthAmazon.new(client: @client, attrs: endpoint_o_auth_amazon_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::EndpointOAuthAmazon.new(client: @client, attrs: endpoint_o_auth_amazon_result)
      expect(@endpoint_o_auth_amazon == other).to eq true
    end
  end
  it "omits client_secret from log output" do
    model = described_class.new(attrs: { "client_secret" => "private-value" })
    expect(model.to_s).not_to include("private-value")
    expect(model.inspect).not_to include("private-value")
    expect(model.client_secret).to eq("private-value")
    expect(model.to_h["client_secret"]).to eq("private-value")
  end
end
