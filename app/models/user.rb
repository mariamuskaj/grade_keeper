class User < ApplicationRecord
  has_secure_password validations: false
  normalizes :email, with: ->(e) { e.strip.downcase }

  validates :name, :surname, presence: true, length: { maximum: 30 }
  validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true,
            length: { minimum: 8, maximum: 72 },
            format: { with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d).*\z/,
                      message: "needs an uppercase letter, a lowercase letter and a number" },
            if: -> { password_digest.blank? || password.present? }
  validate :full_name_length

  def full_name = "#{name} #{surname}"

  private

  def full_name_length
    errors.add(:base, "Name and surname together must be 50 characters or less") if "#{name}#{surname}".length > 50
  end
end
