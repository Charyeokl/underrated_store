ActiveAdmin.register Product do
  permit_params :name, :description, :current_price, :sku, :stock_quantity, :active, :product_type, category_ids: [], images: []

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :current_price
      f.input :sku
      f.input :stock_quantity
      f.input :active
      f.input :product_type
      f.input :categories, as: :check_boxes
      f.input :images, as: :file, input_html: { multiple: true }
    end
    f.actions
  end

  index do
    selectable_column
    id_column
    column :name
    column :current_price
    column :stock_quantity
    column :active
    column :created_at
    actions
  end
end
