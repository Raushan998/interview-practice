class User < ApplicationRecord
    has_many :projects, dependent: :destroy
    has_many :project_users, dependent: :destroy
    has_many :task_users, dependent: :destroy
    has_many :organisation_users, dependent: :destroy
    # enum :role, {Admin: 0, Employee: 1, Manager: 2}
end
