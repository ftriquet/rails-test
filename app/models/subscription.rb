class Subscription < ApplicationRecord
  belongs_to :user

  enum status: { active: 'active', cancelled: 'cancelled' }
  enum level: { lite: 'lite', premium: 'premium' }

  validates :status, presence: true, inclusion: { in: statuses.keys }
  validates :level, presence: true, inclusion: { in: levels.keys }

  scope :active, -> { where(status: 'active') }
  scope :cancelled, -> { where(status: 'cancelled') }
  scope :premium, -> { where(level: 'premium') }
  scope :lite, -> { where(level: 'lite') }
end
