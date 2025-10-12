class Standard < ApplicationRecord
    has_many :sections, dependent: :destroy
    has_many :standard_subjects
    has_many :subjects, through: :standard_subjects
    accepts_nested_attributes_for :sections
end
