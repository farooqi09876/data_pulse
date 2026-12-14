class Website < ApplicationRecord
  belongs_to :user
  has_many :daily_metrics, dependent: :delete_all

  before_validation :normalize_url

  validates :name, presence: true, length: { maximum: 100 }
  validates :url, presence: true, length: { maximum: 2048 }
  validates :description, length: { maximum: 1000 }
  validate :url_must_be_valid
  validate :url_must_be_unique_for_user

  private

  def normalize_url
    self.normalized_url = nil
    uri = Addressable::URI.heuristic_parse(url.to_s.strip, scheme: "https")&.normalize
    return unless uri && uri.scheme.in?(%w[http https]) && PublicSuffix.valid?(uri.host)

    self.url = uri.to_s
    self.normalized_url = "#{uri.authority}#{uri.path.chomp("/")}"
  rescue Addressable::URI::InvalidURIError
    nil
  end

  def url_must_be_valid
    errors.add(:url, "must be a valid http or https address") if url.present? && normalized_url.nil?
  end

  def url_must_be_unique_for_user
    return if normalized_url.nil?

    duplicate = Website.where(user_id: user_id, normalized_url: normalized_url).where.not(id: id)
    errors.add(:url, "is already registered") if duplicate.exists?
  end
end
