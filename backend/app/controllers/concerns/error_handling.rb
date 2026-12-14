module ErrorHandling
  extend ActiveSupport::Concern

  included do
    rescue_from StandardError, with: :render_internal_error

    rescue_from ActiveRecord::RecordNotFound do
      render_error(:not_found, "not_found", "We couldn't find that.")
    end

    rescue_from ActiveRecord::RecordInvalid do |error|
      render_error(:unprocessable_content, "validation_failed", "Some fields need fixing",
        details: error.record.errors.to_hash)
    end

    rescue_from ActionController::ParameterMissing, ActionDispatch::Http::Parameters::ParseError do
      render_error(:bad_request, "bad_request", "The request is missing required parameters or is malformed.")
    end

    rescue_from ActionController::TooManyRequests do
      render_error(:too_many_requests, "too_many_requests", "Too many attempts, wait a few minutes and try again")
    end

    rescue_from DateFiltering::InvalidDateRange do |error|
      render_error(:unprocessable_content, "invalid_date_range", error.message)
    end

    rescue_from CsvImporter::InvalidFile do |error|
      render_error(:unprocessable_content, "invalid_file", error.message)
    end
  end

  private

  def render_error(status, code, message, details: {})
    render json: { error: { code: code, message: message, details: details } }, status: status
  end

  def render_internal_error(error)
    Rails.logger.error(error.full_message(highlight: false))
    render_error(:internal_server_error, "internal_error", "Oops, something broke on our side. Try again?")
  end
end
