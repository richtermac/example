class Email < ApplicationRecord
  belongs_to :client

  validates :address, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
