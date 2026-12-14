require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "requires a valid and unique email" do
    create(:user, email: "jane@example.com")

    assert_not build(:user, email: "not-an-email").valid?
    assert_not build(:user, email: "JANE@example.com").valid?
  end

  test "requires a password of at least 8 characters" do
    assert_not build(:user, password: "short").valid?
  end
end
