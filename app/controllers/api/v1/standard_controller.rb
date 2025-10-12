class Api::V1::StandardController < ApplicationController
    def create
        @standard = Standard.new(create_params)
        if @standard.save
            render json: {message: "standard has been created successfully!"}, status: :created
        else
            render json: {error: @standard.errors.full_messages}, status: :unprocessable_entity
        end
    rescue StandardError => e
        render json: {error: "something went wrong"}, status: :internal_server_error 
    end

    private
    def create_params
        params.require(:standard).permit(
            :name,
            sections_attributes: [:name]
        )
    end
end
