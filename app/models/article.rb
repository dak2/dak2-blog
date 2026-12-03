# Columns, associations and the Cybertrain::Model superclass come from
# gen/models/article.rb, generated from db/schema.rb by `spin run gen`.
class Article
  validates :title, presence: true
end
