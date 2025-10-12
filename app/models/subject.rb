class Subject < ApplicationRecord
    has_many :standard_subjects
    has_many :standards, through: :standard_subjects
    has_many :subject_users
    has_many :users, through: :subject_users
end
