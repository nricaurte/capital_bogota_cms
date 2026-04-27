# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_27_232308) do
  create_table "categories", force: :cascade do |t|
    t.string "color"
    t.datetime "created_at", null: false
    t.string "label"
    t.integer "position"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "footer_columns", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "items"
    t.integer "position"
    t.integer "site_id", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["site_id"], name: "index_footer_columns_on_site_id"
  end

  create_table "map_labels", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "font_size"
    t.decimal "letter_spacing"
    t.integer "position"
    t.integer "rotation"
    t.integer "site_id", null: false
    t.string "text"
    t.datetime "updated_at", null: false
    t.integer "x"
    t.integer "y"
    t.index ["site_id"], name: "index_map_labels_on_site_id"
  end

  create_table "metrics", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label"
    t.integer "position"
    t.integer "site_id", null: false
    t.datetime "updated_at", null: false
    t.string "value"
    t.index ["site_id"], name: "index_metrics_on_site_id"
  end

  create_table "poi_images", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "poi_id", null: false
    t.integer "position"
    t.datetime "updated_at", null: false
    t.string "url"
    t.index ["poi_id"], name: "index_poi_images_on_poi_id"
  end

  create_table "pois", force: :cascade do |t|
    t.string "address"
    t.text "blurb"
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.text "fact"
    t.string "hours"
    t.text "how_to_arrive"
    t.string "name"
    t.string "neighborhood"
    t.integer "position"
    t.boolean "published"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.integer "x"
    t.integer "y"
    t.index ["category_id"], name: "index_pois_on_category_id"
    t.index ["slug"], name: "index_pois_on_slug", unique: true
  end

  create_table "sites", force: :cascade do |t|
    t.text "accent_palette"
    t.string "brand_accent"
    t.string "brand_name"
    t.datetime "created_at", null: false
    t.string "edition_label"
    t.string "footer_copyright"
    t.string "footer_edition"
    t.text "footer_tagline"
    t.text "grid_section_description"
    t.string "grid_section_eyebrow"
    t.string "grid_section_title_emphasis"
    t.string "grid_section_title_pre"
    t.string "hero_eyebrow"
    t.text "hero_subtitle"
    t.string "hero_title_emphasis"
    t.string "hero_title_line1"
    t.string "hero_title_line3"
    t.string "locale"
    t.text "map_section_description"
    t.string "map_section_eyebrow"
    t.string "map_section_title_emphasis"
    t.string "map_section_title_pre"
    t.string "map_theme"
    t.string "name"
    t.text "nav_links"
    t.text "route_empty_message"
    t.text "route_section_description"
    t.string "route_section_eyebrow"
    t.string "route_section_title_emphasis"
    t.string "route_section_title_pre"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "footer_columns", "sites"
  add_foreign_key "map_labels", "sites"
  add_foreign_key "metrics", "sites"
  add_foreign_key "poi_images", "pois"
  add_foreign_key "pois", "categories"
end
