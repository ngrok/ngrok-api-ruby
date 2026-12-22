# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Models::IPPolicyRule do
  before(:each) do
    @client = class_double("IPPolicyRulesClient")
    @ip_policy_rule = NgrokAPI::Models::IPPolicyRule.new(client: @client, attrs: ip_policy_rule_result)
  end

  describe "#==" do
    it "is equal if the results are the same" do
      other = NgrokAPI::Models::IPPolicyRule.new(client: @client, attrs: ip_policy_rule_result)
      expect(@ip_policy_rule == other).to eq true
    end
  end
  describe "#to_s" do
    it "stringifies as result.to_s" do
      expect(@ip_policy_rule.to_s).to eq ip_policy_rule_result.to_s
    end
  end
  describe "#delete" do
    it "calls delete on the client" do
      expect(@ip_policy_rule.client).to receive(:delete)
      @ip_policy_rule.delete
    end
  end
end
