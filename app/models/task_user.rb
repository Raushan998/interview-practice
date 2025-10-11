class TaskUser < ApplicationRecord
    belongs_to :user
    belongs_to :task
    enum :task_role, {'creator': 0, 'member': 1}
end
