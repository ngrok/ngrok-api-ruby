# Code generated for API Clients. DO NOT EDIT.

require 'spec_helper'

RSpec.describe NgrokAPI::Services::PersonalAccessTokensClient do
  let(:base_url) { 'https://api.ngrok.com' }
  let(:path) { '/access_tokens' }
  let(:not_found) do
    NgrokAPI::Errors::NotFoundError.new(response: personal_access_token_result)
  end

  before(:each) do
    @client = instance_double(NgrokAPI::HttpClient)
    @personal_access_tokens_client = NgrokAPI::Services::PersonalAccessTokensClient.new(client: @client)
  end

  describe "#create" do
    it "will make a post request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens'
      replacements = {
      }
      data = {}
      data[:description] = "New description"
      data[:expires_at] = "New expires_at"
      data[:scopes] = "New scopes"
      data[:acl] = "New acl"
      expect(@client).to receive(:post).with(path % replacements, data: data).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.create(
        description: "New description",
        expires_at: "New expires_at",
        scopes: "New scopes",
        acl: "New acl"
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
    end
  end

  describe "#create!" do
    it "will make a post request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens'
      replacements = {
      }
      data = {}
      data[:description] = "New description"
      data[:expires_at] = "New expires_at"
      data[:scopes] = "New scopes"
      data[:acl] = "New acl"
      expect(@client).to receive(:post).with(path % replacements, data: data, danger: true).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.create!(
        description: "New description",
        expires_at: "New expires_at",
        scopes: "New scopes",
        acl: "New acl"
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
      # expect(result.id).to eq(personal_access_token_result["id"])
    end
  end

  describe "#delete" do
    it "will make a delete request" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: api_key_result["id"],
      }
      expect(@client).to receive(:delete).with(path % replacements).and_return(nil)
      @personal_access_tokens_client.delete(
        id: api_key_result["id"]
      )
    end
  end

  describe "#delete!" do
    it "will make a delete request" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: api_key_result["id"],
      }
      expect(@client).to receive(:delete).with(path % replacements, danger: true).and_return(nil)
      @personal_access_tokens_client.delete!(
        id: api_key_result["id"]
      )
    end

    it "will make a delete request and return NotFoundError if 404" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: api_key_result["id"],
      }
      expect do
        expect(@client).to receive(:delete).with(path % replacements, danger: true).
          and_raise(NgrokAPI::Errors::NotFoundError)
        result = @personal_access_tokens_client.delete!(
          id: api_key_result["id"]
        )
        expect(result).to be nil
      end.to raise_error(NgrokAPI::Errors::NotFoundError)
    end
  end

  describe "#revoke" do
    it "will make a post request" do
      path = '/access_tokens/%{id}/revoke'
      replacements = {
        id: api_key_result["id"],
      }
      expect(@client).to receive(:post).with(path % replacements).and_return(nil)
      @personal_access_tokens_client.revoke(
        id: api_key_result["id"]
      )
    end
  end

  describe "#revoke!" do
    it "will make a post request" do
      path = '/access_tokens/%{id}/revoke'
      replacements = {
        id: api_key_result["id"],
      }
      expect(@client).to receive(:post).with(path % replacements, danger: true).and_return(nil)
      @personal_access_tokens_client.revoke!(
        id: api_key_result["id"]
      )
    end

    it "will make a post request and return NotFoundError if 404" do
      path = '/access_tokens/%{id}/revoke'
      replacements = {
        id: api_key_result["id"],
      }
      expect do
        expect(@client).to receive(:post).with(path % replacements, danger: true).
          and_raise(NgrokAPI::Errors::NotFoundError)
        result = @personal_access_tokens_client.revoke!(
          id: api_key_result["id"]
        )
        expect(result).to be nil
      end.to raise_error(NgrokAPI::Errors::NotFoundError)
    end
  end

  describe "#get" do
    it "will make a get request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: personal_access_token_result["id"],
      }
      data = {}
      expect(@client).to receive(:get).with(path % replacements, data: data).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.get(
        id: personal_access_token_result["id"]
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
    end
  end

  describe "#get!" do
    it "will make a get request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: personal_access_token_result["id"],
      }
      data = {}
      expect(@client).to receive(:get).with(path % replacements, data: data, danger: true).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.get!(
        id: personal_access_token_result["id"]
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
      # expect(result.id).to eq(personal_access_token_result["id"])
    end
  end

  describe "#list" do
    it "will make a call to list (a GET request) and return a NgrokAPI::Models::Listable" do
      expect(@client).to receive(:list).
        and_return(personal_access_token_results)
      url = base_url + path + "?before_id=" + api_key_result["id"] + "&limit=1"
      result = @personal_access_tokens_client.list(url: url)
      expect(result.class).to eq(NgrokAPI::Models::Listable)
    end
  end

  describe "#update" do
    it "will make a patch request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: personal_access_token_result["id"],
      }
      data = {}
      data[:description] = "New description"
      data[:scopes] = "New scopes"
      data[:acl] = "New acl"
      expect(@client).to receive(:patch).with(path % replacements, data: data).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.update(
        id: personal_access_token_result["id"],
        description: "New description",
        scopes: "New scopes",
        acl: "New acl"
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
    end
  end

  describe "#update!" do
    it "will make a patch request and return an instance of NgrokAPI::Models::PersonalAccessToken" do
      path = '/access_tokens/%{id}'
      replacements = {
        id: personal_access_token_result["id"],
      }
      data = {}
      data[:description] = "New description"
      data[:scopes] = "New scopes"
      data[:acl] = "New acl"
      expect(@client).to receive(:patch).with(path % replacements, data: data, danger: true).
        and_return(personal_access_token_result)
      result = @personal_access_tokens_client.update!(
        id: personal_access_token_result["id"],
        description: "New description",
        scopes: "New scopes",
        acl: "New acl"
      )
      expect(result.class).to eq(NgrokAPI::Models::PersonalAccessToken)
      # expect(result.id).to eq(personal_access_token_result["id"])
    end
  end
end
