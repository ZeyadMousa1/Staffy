class User < ApplicationRecord
  include Tokenable

  attr_accessor :activation_token

  has_secure_password

  belongs_to :company, optional: true
  accepts_nested_attributes_for :company

  has_many :device_tokens, dependent: :destroy
  has_many :vacations, dependent: :destroy

  before_validation :normalize_phone_number
  before_create ->{generate_token(:activation)}

  validates :name, presence: true, length: {minimum: 4, maximum: 20}
  validates :email, presence: true,
            uniqueness: {scope: :activated, case_sensitive: false},
            format: {with: URI::MailTo::EMAIL_REGEXP}
  validates :title, presence: true, length: {minimum: 2, maximum: 50}
  validates :password, length: {minimum: 8, maximum: 20}, allow_blank: true, on: :update
  validates :password_confirmation, length: {minimum: 8, maximum: 20}, allow_blank: true, on: :update

  def activate
    update!(activated: true, activated_at: Time.zone.now)
  end

  private
  def normalize_phone_number
    self.phone_number = Phonelib.parse(phone_number).full_e164.presence
  end
end
