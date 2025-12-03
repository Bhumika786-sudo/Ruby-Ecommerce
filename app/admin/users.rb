ActiveAdmin.register User do
  permit_params :email, :address, :province_id, :password, :password_confirmation

  form do |f|
    f.inputs do
      f.input :email
      f.input :password
      f.input :password_confirmation
      f.input :address
      f.input :province
    end
    f.actions
  end

  show do
    attributes_table do
      row :email
      row :address
      row :province
      row :created_at
    end

    panel "Order History" do
      table_for user.orders do
        column :id
        column :status
        column :total_price
        column :created_at
        column "Actions" do |order|
          link_to "View Order", admin_order_path(order)
        end
      end
    end
  end
end
