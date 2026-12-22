# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::AgentIngress do
  before(:each) do
    @client = class_double("AgentIngresssClient")
    @agent_ingress = NgrokAPI::Models::AgentIngress.new(client: @client, attrs: agent_ingress_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::AgentIngress.new(client: @client, attrs: agent_ingress_result)
      expect(@agent_ingress == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@agent_ingress.to_s).to eq agent_ingress_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@agent_ingress.client).to receive(:delete)
      @agent_ingress.delete
    end
  end
end
