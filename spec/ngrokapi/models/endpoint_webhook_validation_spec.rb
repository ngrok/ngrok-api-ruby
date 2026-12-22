# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::EndpointWebhookValidation do
  before(:each) do
    @client = class_double("EndpointWebhookValidationsClient")
    @endpoint_webhook_validation = NgrokAPI::Models::EndpointWebhookValidation.new(client: @client, attrs: endpoint_webhook_validation_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::EndpointWebhookValidation.new(client: @client, attrs: endpoint_webhook_validation_result)
      expect(@endpoint_webhook_validation == other).to eq true
    end
  end
  it "omits secret from log output" do
    model = described_class.new(attrs: { "secret" => "private-value" })
    expect(model.to_s).not_to include("private-value")
    expect(model.inspect).not_to include("private-value")
    expect(model.secret).to eq("private-value")
    expect(model.to_h["secret"]).to eq("private-value")
  end
end
