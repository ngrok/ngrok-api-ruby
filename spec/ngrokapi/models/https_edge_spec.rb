# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::HTTPSEdge do
  before(:each) do
    @client = class_double("HTTPSEdgesClient")
    @https_edge = NgrokAPI::Models::HTTPSEdge.new(client: @client, attrs: https_edge_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::HTTPSEdge.new(client: @client, attrs: https_edge_result)
      expect(@https_edge == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@https_edge.to_s).to eq https_edge_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@https_edge.client).to receive(:delete)
      @https_edge.delete
    end
  end
end
