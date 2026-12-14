module DateFiltering
  class InvalidDateRange < StandardError; end

  DATE_FORMAT = /\A\d{4}-\d{2}-\d{2}\z/

  private

  def metrics_in_range(website)
    start_date = parse_date(:start_date)
    end_date = parse_date(:end_date)
    raise InvalidDateRange, "End date can't be before the start date" if start_date && end_date && end_date < start_date

    website.daily_metrics.where(date: start_date..end_date)
  end

  def parse_date(name)
    value = params[name]
    return if value.blank?
    raise Date::Error unless value.to_s.match?(DATE_FORMAT)

    Date.iso8601(value)
  rescue Date::Error
    raise InvalidDateRange, "#{name.to_s.humanize} must be a valid date in YYYY-MM-DD format."
  end
end
