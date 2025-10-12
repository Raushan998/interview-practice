class User < ApplicationRecord
    validates :email, presence: true, uniqueness: { case_sensitive: false },
                  format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :phone_number, presence: true, uniqueness: true
    has_many :subject_users
    has_many :subjects, through: :subject_users
end
