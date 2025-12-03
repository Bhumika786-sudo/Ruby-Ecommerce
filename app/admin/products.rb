ActiveAdmin.register Product do
  permit_params :title, :description, :price, :stock_quantity, :is_on_sale, :category_id, :image, tag_ids: []

  form do |f|
    f.inputs do
      f.input :category
      f.input :title
      f.input :description
      f.input :price
      f.input :stock_quantity
      f.input :is_on_sale
      f.input :tags, as: :check_boxes
      f.input :image, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :title
      row :description
      row :price
      row :stock_quantity
      row :is_on_sale
      row :category
      row :tags
      row :image do |ad|
        image_tag url_for(ad.image) if ad.image.attached?
      end
    end
  end
end
