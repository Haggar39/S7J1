class User < ApplicationRecord

  has_many :attendances
  has_many :events, through: :attendances

  has_many :administered_events,
           foreign_key: 'admin_id',
           class_name: 'Event'

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :description, presence: true

end
after_create :welcome_send

def welcome_send
  UserMailer.welcome_email(self).deliver_now
end