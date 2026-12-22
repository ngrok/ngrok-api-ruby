# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::TLSEdge do
  before(:each) do
    @client = class_double("TLSEdgesClient")
    @tls_edge = NgrokAPI::Models::TLSEdge.new(client: @client, attrs: tls_edge_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::TLSEdge.new(client: @client, attrs: tls_edge_result)
      expect(@tls_edge == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@tls_edge.to_s).to eq tls_edge_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@tls_edge.client).to receive(:delete)
      @tls_edge.delete
    end
  end
end
