require "test_helper"

class WebsitesTest < ActionDispatch::IntegrationTest
  setup do
    @website = create(:website, name: "Shop")
    @headers = auth_headers(@website.user)
  end

  test "lists only the user's websites" do
    create(:website)
    get "/api/v1/websites", headers: @headers

    assert_response :ok
    assert_equal [ @website.id ], json["data"].pluck("id")
  end

  test "shows a website" do
    get "/api/v1/websites/#{@website.id}", headers: @headers

    assert_response :ok
    assert_equal "Shop", json["data"]["name"]
  end

  test "creates a website" do
    post "/api/v1/websites", headers: @headers, as: :json,
      params: { website: { name: "Blog", url: "https://blog.example.com" } }

    assert_response :created
    assert_equal 2, @website.user.websites.count
  end

  test "returns validation errors" do
    post "/api/v1/websites", headers: @headers, as: :json, params: { website: { name: "", url: @website.url } }

    assert_response :unprocessable_content
    assert_equal %w[name url], json["error"]["details"].keys.sort
  end

  test "returns bad request when parameters are missing" do
    post "/api/v1/websites", headers: @headers, as: :json, params: {}

    assert_response :bad_request
  end

  test "updates a website" do
    patch "/api/v1/websites/#{@website.id}", headers: @headers, as: :json, params: { website: { name: "New name" } }

    assert_response :ok
    assert_equal "New name", @website.reload.name
  end

  test "deletes a website and its metrics" do
    create(:daily_metric, website: @website)
    delete "/api/v1/websites/#{@website.id}", headers: @headers

    assert_response :no_content
    assert_equal 0, DailyMetric.count
  end

  test "does not allow access to another user's website" do
    path = "/api/v1/websites/#{create(:website).id}"

    get path, headers: @headers
    assert_response :not_found

    delete path, headers: @headers
    assert_response :not_found

    get "#{path}/analytics", headers: @headers
    assert_response :not_found

    post "#{path}/imports", headers: @headers, params: { file: csv_file("2026-11-01,10,1,2") }
    assert_response :not_found
  end
end
