# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::Credential do
  before(:each) do
    @client = class_double("CredentialsClient")
    @credential = NgrokAPI::Models::Credential.new(client: @client, attrs: credential_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::Credential.new(client: @client, attrs: credential_result)
      expect(@credential == other).to eq true
    end
  end
  it "omits token from log output" do
    model = described_class.new(attrs: { "token" => "private-value" })
    expect(model.to_s).not_to include("private-value")
    expect(model.inspect).not_to include("private-value")
    expect(model.token).to eq("private-value")
    expect(model.to_h["token"]).to eq("private-value")
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@credential.client).to receive(:delete)
      @credential.delete
    end
  end
end
