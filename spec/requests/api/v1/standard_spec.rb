require 'rails_helper'

RSpec.describe "Api::V1::Standards", type: :request do
  describe "POST /create" do
    context 'when success' do
      let(:params){
        {
          'standard': {
            'name': '1',
            'sections_attributes': [
              {
                'name': 'A'
              },
              {
                'name': 'B'
              }
            ]
          }
        }
      }

      it 'creates standard with section' do
        post '/api/v1/standard', params: params, headers: {content_type: 'application/json'}

        json_response = JSON.parse(response.body)
        standard = Standard.first
        expect(response).to have_http_status(:created)
        expect(json_response['message']).to eq('standard has been created successfully!')
        expect(standard.sections.count).to eql(2)
        expect(standard.sections.first.name).to eql('A')
        expect(standard.sections.second.name).to eql('B')
      end
    end
  end
end
