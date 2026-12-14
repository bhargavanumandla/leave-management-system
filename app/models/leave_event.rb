class LeaveEvent < ApplicationRecord
  validates :name, :presence => true
end
