class Client < ApplicationRecord
  belongs_to :user

  has_many :emails, dependent: :destroy
  has_many :phones, dependent: :destroy
  has_many :projects, dependent: :destroy

  accepts_nested_attributes_for :emails, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :phones, allow_destroy: true, reject_if: :all_blank

  validates :name, presence: true

  def fiverr_profile_url
    return nil if fiverr_username.blank?
    "https://www.fiverr.com/#{fiverr_username}"
  end
end
