require 'rails_helper'

RSpec.describe ListsController, type: :controller do
  let(:user) { create(:user) }
  before { user.create_api_key }

  describe "GET #index" do
    before { 5.times { create :list, user: user } }

    context 'when wrong token' do
      subject { get :index, access_token: "wrong_token", page: 1, per_page: 2, format: :json }

      it "should return not authorized" do
        subject
      expect(json).to eq({ "status" => 403, "message" => "You are not authorized to access this resource"})
      end
    end

    context 'when correct token' do
      subject { get :index, access_token: user.access_token, page: 1, per_page: 2, format: :json }

      it { expect(response.status).to eq 200 }

      it 'should return lists from first page' do
        list = user.lists.first
        subject
        expect(json['lists']).to be_present
        expect(json['lists'].length).to eq 2
        expect(json).to include("lists_count" => 5)
        expect(json['lists'][0]).to include(
          {
              "id" => list.id,
              "user_id" => list.user_id,
              "name" => list.name,
              "identifier" => list.identifier,
              "created_at" => list.created_at.strftime("%FT%T.%3NZ"),
              "updated_at" => list.updated_at.strftime("%FT%T.%3NZ")
          })
      end

      it 'should return lists from second page' do
        get :index, access_token: user.access_token, page: 2, per_page: 2, format: :json
        list = List.third
        expect(json['lists'].length).to eq 2
        expect(json).to include("lists_count" => 5)
        expect(json['lists'][0]).to include(
          {
              "id" => list.id,
              "user_id" => list.user_id,
              "name" => list.name,
              "identifier" => list.identifier,
              "created_at" => list.created_at.strftime("%FT%T.%3NZ"),
              "updated_at" => list.updated_at.strftime("%FT%T.%3NZ")
          })
      end
    end
  end

#   # describe "GET #show" do
#   #   let(:list) { user.lists.create(FactoryGirl.attributes_for(:list)) }

#   #   before do
#   #     get :show, access_token: user.api_key.access_token, format: :json, id: list.id
#   #   end

#   #   it { expect(response.status).to eq 200 }
#   #   it { expect(json["list"]["name"]).to eq(user.lists.first.name) }
#   # end

#   # describe "POST #create"do
#   #   context "with authorization" do
#   #     context "with valid attributes" do
#   #       it "creates a new list", pending: true  do
#   #         expect{
#   #           post :create, access_token: user.api_key.access_token, list: FactoryGirl.attributes_for(:list), format: :json
#   #         }.to change(List, :count).by(1)
#   #       end

#   #       before do
#   #         # post :create, access_token: user.api_key.access_token, list: FactoryGirl.attributes_for(:list), format: :json
#   #       end

#   #       it { expect(json["list"]["name"]).to eq(user.lists.first.name) }
#   #     end

#   #     context "with invalid attributes" do
#   #       it "does not save the new list" do
#   #         expect{
#   #           post :create, access_token: user.api_key.access_token, list: {anchor: 'anchor'}, format: :json
#   #         }.to_not change(List, :count)
#   #       end
#   #     end
#   #   end

#   #   context "without authorization" do
#   #     it "creates a new list" do
#   #       post :create, access_token: "wrong_token", list: FactoryGirl.attributes_for(:list), format: :json
#   #       expect(response.status).to eq 401
#   #     end
#   #   end
#   # end
end

