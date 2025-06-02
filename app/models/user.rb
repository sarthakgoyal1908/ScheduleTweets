class User < ApplicationRecord
    has_many :tweets
    has_many :twitter_accounts
    has_secure_password # This method adds methods to set and authenticate against a BCrypt password.
    validates :email, presence: true, uniqueness: true, format: { with: /\A[^@\s]+@([^@\s]+\.)+[^@\s]+\z/, message: "must be a valid email address" }
end
