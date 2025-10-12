require 'rails_helper'

RSpec.describe "Api::V1::Users", type: :request do
  describe "POST /create" do
    let(:params) {
        {
          'user': {
            'first_name': 'Raushan',
            'last_name': 'Raman',
            'email': 'raushan.raman@mail.com',
            'phone_number': '3443903409',
            'country_code': '+91',
            'type': 'Student'
          }
        }
    }
    context 'when success' do
      it 'creates student' do
        post '/api/v1/user', params: params, headers: {content_type: 'application/json'}
        json_response = JSON.parse(response.body)
        expect(response).to have_http_status(:created)
        expect(json_response['message']).to eq('data has been successfully created')
        expect(User.where(email: 'raushan.raman@mail.com').count).to eql(1)
      end
    end

    context 'when failure' do
      before do
        User.create!(
          first_name: 'Raushan',
          last_name: 'Raman',
          email: 'raushan.raman@mail.com',
          phone_number: '3443903409',
          country_code: '+91',
          type: 'Student'
        )
      end      
      it 'should raise duplicate email' do
        post '/api/v1/user', params: params, headers: {content_type: 'application/json'}

        json_response = JSON.parse(response.body)
        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq([
          'Email has already been taken',
          'Phone number has already been taken'
        ])
      end
    end
  end
end
