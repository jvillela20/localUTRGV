class Event < ApplicationRecord
    belongs_to :user
    
    validates :title, :description, :start_time, :end_time, :location, presence: true

end
