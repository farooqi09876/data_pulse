class DailyMetric < ApplicationRecord
  belongs_to :website

  validates :date, presence: { message: "must be a valid date (YYYY-MM-DD)" }
  validates :impressions, :clicks,
    numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 1_000_000_000_000 }
  validates :average_position, numericality: { greater_than_or_equal_to: 1, less_than: 10_000 }
  validate :clicks_must_not_exceed_impressions

  def self.calculate_ctr(clicks, impressions)
    return nil if impressions.zero?

    (clicks.to_d / impressions * 100).round(2).to_f
  end

  def ctr
    DailyMetric.calculate_ctr(clicks, impressions)
  end

  private

  def clicks_must_not_exceed_impressions
    return if errors.any?

    errors.add(:clicks, "must not exceed impressions") if clicks > impressions
  end
end
