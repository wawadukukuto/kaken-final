class CreateTeachers < ActiveRecord::Migration[8.0]
  def change
    create_table :teachers do |t|
      t.string :subject
      t.string :name
      t.string :barcode_number

      t.timestamps
    end
  end
end
