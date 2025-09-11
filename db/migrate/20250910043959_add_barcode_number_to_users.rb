class AddBarcodeNumberToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :barcode_number, :string
  end
end
