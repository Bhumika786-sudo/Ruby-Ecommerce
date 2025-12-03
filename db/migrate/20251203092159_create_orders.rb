class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.string :status
      t.decimal :total_price
      t.decimal :gst
      t.decimal :pst
      t.decimal :hst
      t.string :stripe_payment_id
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
