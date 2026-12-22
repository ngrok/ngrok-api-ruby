# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::SSHCredential do
  before(:each) do
    @client = class_double("SSHCredentialsClient")
    @ssh_credential = NgrokAPI::Models::SSHCredential.new(client: @client, attrs: ssh_credential_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::SSHCredential.new(client: @client, attrs: ssh_credential_result)
      expect(@ssh_credential == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@ssh_credential.to_s).to eq ssh_credential_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@ssh_credential.client).to receive(:delete)
      @ssh_credential.delete
    end
  end
end
