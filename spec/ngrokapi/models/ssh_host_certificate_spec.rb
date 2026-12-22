# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::SSHHostCertificate do
  before(:each) do
    @client = class_double("SSHHostCertificatesClient")
    @ssh_host_certificate = NgrokAPI::Models::SSHHostCertificate.new(client: @client, attrs: ssh_host_certificate_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::SSHHostCertificate.new(client: @client, attrs: ssh_host_certificate_result)
      expect(@ssh_host_certificate == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@ssh_host_certificate.to_s).to eq ssh_host_certificate_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@ssh_host_certificate.client).to receive(:delete)
      @ssh_host_certificate.delete
    end
  end
end
