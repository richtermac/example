class Project < ApplicationRecord
  belongs_to :client

  has_many :screenshots, dependent: :destroy

  accepts_nested_attributes_for :screenshots, allow_destroy: true, reject_if: :all_blank

  validates :name, presence: true
  validates :review_score, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true

  default_scope { order(position: :asc) }
  scope :by_date_started, -> { reorder(date_started: :desc) }
  scope :by_date_finished, -> { reorder(date_finished: :desc) }
  scope :by_price, -> { reorder(price: :desc) }
  scope :by_review_score, -> { reorder(review_score: :desc) }
  scope :in_progress, -> { where(date_finished: nil) }
  scope :completed, -> { where.not(date_finished: nil) }

  before_create :set_position

  def domain_url
    return nil if domain.blank?
    domain.start_with?('http') ? domain : "https://#{domain}"
  end

  private

  def set_position
    self.position ||= (client.projects.maximum(:position) || 0) + 1
  end
end
