class CreateBaseTables < ActiveRecord::Migration[7.2]
  create_table "users" do |t|
    t.string :name
    t.timestamps
  end
  
  create_table "orders" do |t|
    t.references :user, foreign_key: true
    t.date :date
    t.timestamps
  end
  
  create_table "products" do |t|
    t.timestamps
  end
  
  create_table "order_products" do |t|
    t.references :order, foreign_key: true
    t.references :product, foreign_key: true
    t.float :value
  end
end
