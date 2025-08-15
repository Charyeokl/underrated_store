class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.decimal :current_price
      t.string :sku
      t.integer :stock_quantity
      t.boolean :active
      t.integer :product_type

      t.timestamps
    end
  end
end
