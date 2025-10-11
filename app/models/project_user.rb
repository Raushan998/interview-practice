class ProjectUser < ApplicationRecord
    belongs_to :project
    belongs_to :user
    enum :project_role, {'creator': 0, 'member': 1}
end
