class Todo < ApplicationRecord
    validates :title, presence: true
    validates :description, presence: true
    validates :completed, inclusion: [true, false]
end