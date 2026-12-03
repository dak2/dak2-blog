require "test_helper"

class ArticleTest < ActiveSupport::TestCase
  test "the fixture is valid" do
    assert articles(:one).valid?
  end
end
