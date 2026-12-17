# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Advanced search', type: :request do
  describe 'GET /edit' do
    it 'permanently redirects to /advanced' do
      get '/edit'
      expect(response).to have_http_status(:moved_permanently)
      expect(response).to redirect_to('/advanced')
    end

    it 'keeps the query params' do
      get '/edit', params: { q_row: ['hobbit'], search_field_row: ['title'], f: { format: ['Book'] } }
      expect(response).to have_http_status(:moved_permanently)

      redirect_uri = URI.parse(response.location)
      expect(redirect_uri.path).to eq('/advanced')
      expect(Rack::Utils.parse_nested_query(redirect_uri.query)).to eq(
        'q_row' => ['hobbit'],
        'search_field_row' => ['title'],
        'f' => { 'format' => ['Book'] }
      )
    end
  end
end
