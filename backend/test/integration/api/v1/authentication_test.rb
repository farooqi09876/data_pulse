require "test_helper"

class AuthenticationTest < ActionDispatch::IntegrationTest
  test "registers a user" do
    post "/api/v1/auth/register", as: :json,
      params: { user: { email: "jane@example.com", password: "password123", password_confirmation: "password123" } }

    assert_response :created
    assert json["data"]["token"].present?
  end

  test "returns errors for an invalid registration" do
    post "/api/v1/auth/register", as: :json,
      params: { user: { email: "nope", password: "short", password_confirmation: "other" } }

    assert_response :unprocessable_content
    assert_equal %w[email password password_confirmation], json["error"]["details"].keys.sort
  end

  test "logs in and out" do
    create(:user, email: "jane@example.com", password: "password123")
    log_in("password123")
    assert_response :ok

    headers = { "Authorization" => "Bearer #{json["data"]["token"]}" }
    get "/api/v1/websites", headers: headers
    assert_response :ok

    post "/api/v1/auth/logout", headers: headers
    assert_response :no_content

    get "/api/v1/websites", headers: headers
    assert_response :unauthorized
  end

  test "rejects a wrong password" do
    create(:user, email: "jane@example.com", password: "password123")
    log_in("wrong-password")

    assert_response :unauthorized
    assert_equal "invalid", json["error"]["code"]
  end

  test "requires a token for protected endpoints" do
    get "/api/v1/websites"

    assert_response :unauthorized
    assert_equal "unauthenticated", json["error"]["code"]
  end

  private

  def log_in(password)
    post "/api/v1/auth/login", params: { user: { email: "jane@example.com", password: password } }, as: :json
  end
end
