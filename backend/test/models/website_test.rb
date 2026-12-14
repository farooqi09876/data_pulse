require "test_helper"

class WebsiteTest < ActiveSupport::TestCase
  test "requires a name and a valid URL" do
    website = build(:website, name: "", url: "ftp://example.com")

    assert_not website.valid?
    assert_equal %i[name url], website.errors.attribute_names.sort
  end

  test "does not allow the same website twice for one user" do
    website = create(:website, url: "https://example.com")

    assert_not build(:website, user: website.user, url: "http://EXAMPLE.com/").valid?
    assert build(:website, url: "https://example.com").valid?
  end
end
