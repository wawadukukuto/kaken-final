class AddRoleAndSchoolFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :role, :integer, null: false, default: 0
    add_reference :users, :teacher, null: true, foreign_key: true
    add_column :users, :admission_year, :integer
    add_column :users, :first_year_class_no, :integer
    add_column :users, :first_year_number_in_class, :integer
  end
end

