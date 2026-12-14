require Rails.root.join("lib/json_failure_app")

Devise.setup do |config|
  require "devise/orm/active_record"

  config.case_insensitive_keys = [ :email ]
  config.strip_whitespace_keys = [ :email ]
  config.email_regexp = URI::MailTo::EMAIL_REGEXP
  config.password_length = 8..72
  config.stretches = Rails.env.test? ? 1 : 12
  config.paranoid = true
  config.skip_session_storage = [ :http_auth, :params_auth ]
  config.navigational_formats = []

  config.warden { |manager| manager.failure_app = JsonFailureApp }

  config.jwt do |jwt|
    jwt.secret = ENV["DEVISE_JWT_SECRET_KEY"].presence || Rails.application.secret_key_base
    jwt.expiration_time = 1.day.to_i
    jwt.dispatch_requests = [
      [ "POST", %r{\A/api/v1/auth/login\z} ],
      [ "POST", %r{\A/api/v1/auth/register\z} ]
    ]
    jwt.revocation_requests = [ [ "POST", %r{\A/api/v1/auth/logout\z} ] ]
  end
end
