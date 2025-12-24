class Event < ApplicationRecord
  has_many :invitations, dependent: :destroy
  belongs_to :host, class_name: "User"
  has_many :users,
  through: :invitations
end
