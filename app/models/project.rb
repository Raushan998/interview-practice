class Project < ApplicationRecord
    belongs_to :Organisation
    has_many :tasks, dependent: :destroy
    has_many :project_users, dependent: :destroy
    belongs_to :user
end
