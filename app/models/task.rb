class Task < ApplicationRecord
    has_many :task_users, dependent: :destroy 
    belongs_to :project
    has_many :attachments, as: :attachemtable
    accept_nested_attributes_for :task_users
    accept_nested_attributes :attachments
    after_create :update_task_role

    def update_task_role
        self.task_users.update_columns(task_role: 'creator')
    end
end
