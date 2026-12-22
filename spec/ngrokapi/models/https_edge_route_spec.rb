# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::HTTPSEdgeRoute do
  before(:each) do
    @client = class_double("HTTPSEdgeRoutesClient")
    @https_edge_route = NgrokAPI::Models::HTTPSEdgeRoute.new(client: @client, attrs: https_edge_route_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::HTTPSEdgeRoute.new(client: @client, attrs: https_edge_route_result)
      expect(@https_edge_route == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@https_edge_route.to_s).to eq https_edge_route_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@https_edge_route.client).to receive(:delete)
      @https_edge_route.delete
    end
  end
end
