class Api::V1::UserController < ApplicationController
    def create
        @user = User.new(create_params)
        if @user.save
            render json: {message: "data has been successfully created"}, status: :created
        else
            render json: {error: @user.errors.full_messages}, status: :unprocessable_entity
        end
    rescue StandardError => e
        render json: {error: "something went wrong"}, status: :internal_server_error
    end

    private
    def create_params
        params.require(:user).permit(
            :first_name,
            :last_name,
            :email,
            :phone_number,
            :country_code,
            :type
        )
    end
end
