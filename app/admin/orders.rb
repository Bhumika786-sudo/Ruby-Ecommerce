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
end
