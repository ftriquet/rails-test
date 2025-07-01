class Subscription < ApplicationRecord
  belongs_to :user

  enum :status, { pending: "pending", active: "active", cancelled: "cancelled" }
  enum :level, { lite: "lite", premium: "premium" }

  validates :status, presence: true, inclusion: { in: Subscription.statuses.keys }
  validates :level, presence: true, inclusion: { in: Subscription.levels.keys }
  validates :external_id, presence: true, uniqueness: true

  scope :active, -> { where(status: "active") }
  scope :cancelled, -> { where(status: "cancelled") }
  scope :pending, -> { where(status: "pending") }
  scope :premium, -> { where(level: "premium") }
  scope :lite, -> { where(level: "lite") }
end
