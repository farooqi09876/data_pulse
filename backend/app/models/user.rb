class User < ApplicationRecord
  devise :database_authenticatable, :validatable,
    :jwt_authenticatable, jwt_revocation_strategy: JwtDenylist

  has_many :websites, dependent: :destroy
end
