require 'rails_helper'

RSpec.describe "Api::V1::Mes", type: :request do
  let(:user) { create(:user) }
  let(:account) { create(:account, user:) }
  let(:session_record) { create(:session, user:) }
  let(:headers) { { "Authorization" => "Bearer #{session_record.id}" } }

  describe "GET /api/v1/me" do
    it "returns the authenticated user's account" do
      account

      get api_v1_me_url, headers:, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "id" => account.id,
        "name" => "Example Account",
        "default_currency" => "USD"
      )
    end

    it "requires authentication" do
      get api_v1_me_url, as: :json

      expect(response).to have_http_status(:unauthorized)
      expect(response.parsed_body).to include(
        "error" => "Unauthorized",
        "message" => "Authentication required"
      )
    end
  end
end
