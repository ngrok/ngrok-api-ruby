# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::TCPEdge do
  before(:each) do
    @client = class_double("TCPEdgesClient")
    @tcp_edge = NgrokAPI::Models::TCPEdge.new(client: @client, attrs: tcp_edge_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::TCPEdge.new(client: @client, attrs: tcp_edge_result)
      expect(@tcp_edge == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@tcp_edge.to_s).to eq tcp_edge_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@tcp_edge.client).to receive(:delete)
      @tcp_edge.delete
    end
  end
end
