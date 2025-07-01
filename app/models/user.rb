class User < ApplicationRecord
  # User model with only id field
  # Authentication and user management is out of scope for this payment service
  
  has_one :subscription, dependent: :destroy
end 