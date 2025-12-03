ActiveAdmin.register Order do
  permit_params :status, :total_price, :gst, :pst, :hst, :stripe_payment_id, :user_id

  index do
    selectable_column
    id_column
    column :user
    column :status
    column :total_price
    column :created_at
    actions
  end

  form do |f|
    f.inputs do
      f.input :status, as: :select, collection: ["new", "paid", "shipped"]
    end
    f.actions
  end

  show do
    attributes_table do
      row :id
      row :user
      row :status
      row :total_price
      row :gst
      row :pst
      row :hst
      row :stripe_payment_id
      row :created_at
    end

    panel "Order Items" do
      table_for order.order_items do
        column :product
        column :quantity
        column :price
      end
    end
  end
end
