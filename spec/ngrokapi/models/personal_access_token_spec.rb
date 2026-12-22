# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::PersonalAccessToken do
  before(:each) do
    @client = class_double("PersonalAccessTokensClient")
    @personal_access_token = NgrokAPI::Models::PersonalAccessToken.new(client: @client, attrs: personal_access_token_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::PersonalAccessToken.new(client: @client, attrs: personal_access_token_result)
      expect(@personal_access_token == other).to eq true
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
      expect(@personal_access_token.client).to receive(:delete)
      @personal_access_token.delete
    end
  end

  describe "#update" do
    it "calls update on the client" do
      new_description = 'New description'
      new_scopes = 'New scopes'
      new_acl = 'New acl'
      expect(@personal_access_token.client).to receive(:update)
      @personal_access_token.update(
        description: new_description,
        scopes: new_scopes,
        acl: new_acl
      )
      expect(@personal_access_token.description).to eq new_description
      expect(@personal_access_token.scopes).to eq new_scopes
      expect(@personal_access_token.acl).to eq new_acl
    end
  end
end
