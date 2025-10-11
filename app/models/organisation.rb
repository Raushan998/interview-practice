class Organisation < ApplicationRecord
    has_many :users, dependent: :destroy
    has_many :projects, dependent: :destroy
    has_many :organisation_users, dependent: :destroy
    accept_nested_attributes_for :organisation_users
end
