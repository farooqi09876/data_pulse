class CsvImporter
  class InvalidFile < StandardError; end

  REQUIRED_COLUMNS = %w[date impressions clicks average_position].freeze
  MAX_FILE_SIZE = 2.megabytes
  DATE_FORMAT = /\A\d{4}-\d{2}-\d{2}\z/

  def initialize(website, file)
    @website = website
    @file = file
    @metrics = {}
    @errors = []
  end

  def call
    read_rows.each.with_index(2) do |row, line|
      process_row(row, line) if row.fields.any?(&:present?)
    end

    updated = save_metrics
    { inserted: @metrics.size - updated, updated: updated, rejected: @errors.size, errors: @errors }
  end

  private

  def read_rows
    raise InvalidFile, "Pick a CSV file first" unless @file.respond_to?(:read)
    raise InvalidFile, "That file is too big, max is 2 MB." if @file.size > MAX_FILE_SIZE

    content = @file.read.force_encoding("UTF-8").delete_prefix("﻿")
    table = CSV.parse(content, headers: true, header_converters: ->(header) { header.to_s.strip.downcase })
    missing_columns = REQUIRED_COLUMNS - table.headers
    raise InvalidFile, "Missing required columns: #{missing_columns.join(", ")}." if missing_columns.any?
    raise InvalidFile, "This file has no rows in it." if table.empty?

    table
  rescue CSV::MalformedCSVError
    raise InvalidFile, "We couldn't read this file, is it a valid CSV ?"
  end

  def process_row(row, line)
    values = row.to_h.slice(*REQUIRED_COLUMNS).transform_values { |value| value&.strip }
    metric = DailyMetric.new(values.merge("website" => @website, "date" => parse_date(values["date"])))

    if metric.invalid?
      add_error(line, metric.errors.full_messages)
    elsif @metrics.key?(metric.date)
      add_error(line, [ "Date appears more than once in this file" ])
    else
      @metrics[metric.date] = metric.slice(:date, :impressions, :clicks, :average_position)
    end
  end

  def parse_date(value)
    Date.iso8601(value) if value&.match?(DATE_FORMAT)
  rescue Date::Error
    nil
  end

  def add_error(line, messages)
    @errors << { line: line, messages: messages }
  end

  def save_metrics
    return 0 if @metrics.empty?

    updated = @website.daily_metrics.where(date: @metrics.keys).count
    @website.daily_metrics.upsert_all(@metrics.values, unique_by: [ :website_id, :date ])
    updated
  end
end
