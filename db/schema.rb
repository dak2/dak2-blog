Cybertrain::Schema.define(version: "20261203063201") do |s|
  s.create_table "articles" do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

end
