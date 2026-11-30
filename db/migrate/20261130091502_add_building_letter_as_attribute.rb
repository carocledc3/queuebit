class AddBuildingLetterAsAttribute < ActiveRecord::Migration[8.1]
  def change
    add_column :buildings, :letter, :char
  end
end
