# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::TunnelGroupBackend do
  before(:each) do
    @client = class_double("TunnelGroupBackendsClient")
    @tunnel_group_backend = NgrokAPI::Models::TunnelGroupBackend.new(client: @client, attrs: tunnel_group_backend_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::TunnelGroupBackend.new(client: @client, attrs: tunnel_group_backend_result)
      expect(@tunnel_group_backend == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@tunnel_group_backend.to_s).to eq tunnel_group_backend_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@tunnel_group_backend.client).to receive(:delete)
      @tunnel_group_backend.delete
    end
  end
end
