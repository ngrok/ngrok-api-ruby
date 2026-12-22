# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::SSHUserCertificate do
  before(:each) do
    @client = class_double("SSHUserCertificatesClient")
    @ssh_user_certificate = NgrokAPI::Models::SSHUserCertificate.new(client: @client, attrs: ssh_user_certificate_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::SSHUserCertificate.new(client: @client, attrs: ssh_user_certificate_result)
      expect(@ssh_user_certificate == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@ssh_user_certificate.to_s).to eq ssh_user_certificate_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@ssh_user_certificate.client).to receive(:delete)
      @ssh_user_certificate.delete
    end
  end
end
