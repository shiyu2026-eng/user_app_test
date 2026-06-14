require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "パスワードと確認パスワードが一致する" do
    user = User.new(password: "password", password_confirmation: "password")
    assert user.password_confirmation
  end

  test "パスワードと確認パスワードが一致しない" do
    user = User.new(password: "password", password_confirmation: "different_password")
    assert_not user.password_confirmation
  end

  test "パスワードと確認パスワードが大文字小文字の違いのみの場合は一致しないとみなす" do
    user = User.new(password: "password", password_confirmation: "PASSWORD")
    assert_not user.password_confirmation
  end

end
