# gen/test/data.rb, written by `spin run gen` from db/schema.rb and
# test/fixtures/*.yml. Do not edit: the tables `cybertrain test` clears
# before each test, the fixtures it then inserts, and their accessors.
require "cybertrain/test/test_case"
require "cybertrain/test/database"

module Gen
  module TestData
    TABLES = [
      "articles"
    ].freeze
    FIXTURE_SQL = [
      "INSERT INTO \"articles\" (\"id\", \"title\", \"body\", \"created_at\", \"updated_at\") VALUES (980190962, 'MyString', 'MyText', ?, ?)",
      "INSERT INTO \"articles\" (\"id\", \"title\", \"body\", \"created_at\", \"updated_at\") VALUES (298486374, 'MyString', 'MyText', ?, ?)"
    ].freeze
    FIXTURE_TIMESTAMPS = [2, 2].freeze
    LABELS_articles = ["one", "two"].freeze
    IDS_articles = [980190962, 298486374].freeze
  end

  # One accessor per fixture file: posts(:one) is Post.find(one's id).
  module TestFixtures
    def self.articles(label) = Article.find(Cybertrain::Test.fixture_id("articles", label, TestData::LABELS_articles, TestData::IDS_articles))
  end
end

# The accessors in a class-form test.
class ActiveSupport::TestCase
  def articles(label) = Gen::TestFixtures.articles(label)
end

# The accessors in a top-level-form test.
def articles(label) = Gen::TestFixtures.articles(label)
