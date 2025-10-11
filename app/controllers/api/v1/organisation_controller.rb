module Api
    module V1
        class OrganisationController < ApplicationController
            def create
                @organisation = Organisation.new(create_params)
                if @organisation.save
                    render json: {message: 'organisation has been created successfully'}, status: :ok
                else
                    render json: {error: @organisation.errors.full_messages}, status: :unprocessable_entity
                end
            end

            private
            def create_params
                params.require(:organisation).permit(
                    :name, 
                    :description,
                    organisation_user_attributes: [:user_id]
                )
            end
        end
    end
end