class User < ApplicationRecord
  has_secure_password

  before_create :generate_verification_token

  validates :email_address, presence: true, uniqueness: true,
                            format: { with: /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i, message: "must be a valid email address" }

  has_many :sessions, dependent: :destroy
  has_many :events, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  def verify!
    update(verified: true, verification_token: nil)
  end

  def verified?
    verified
  end

  private

  def generate_verification_token
    self.verification_token = SecureRandom.urlsafe_base64
  end
end

