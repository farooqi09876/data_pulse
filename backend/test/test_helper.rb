ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    include FactoryBot::Syntax::Methods

    def csv_file(*rows, header: "date,impressions,clicks,average_position")
      Rack::Test::UploadedFile.new(StringIO.new([ header, *rows ].join("\n")), "text/csv", original_filename: "metrics.csv")
    end
  end
end

module ActionDispatch
  class IntegrationTest
    def json
      response.parsed_body
    end

    def auth_headers(user)
      token, = Warden::JWTAuth::UserEncoder.new.call(user, :user, nil)
      { "Authorization" => "Bearer #{token}" }
    end
  end
end
