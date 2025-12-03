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
end
