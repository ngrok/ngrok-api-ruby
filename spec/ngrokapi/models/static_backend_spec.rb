# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::StaticBackend do
  before(:each) do
    @client = class_double("StaticBackendsClient")
    @static_backend = NgrokAPI::Models::StaticBackend.new(client: @client, attrs: static_backend_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::StaticBackend.new(client: @client, attrs: static_backend_result)
      expect(@static_backend == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@static_backend.to_s).to eq static_backend_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@static_backend.client).to receive(:delete)
      @static_backend.delete
    end
  end
end
