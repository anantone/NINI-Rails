class CreateHaikus < ActiveRecord::Migration[8.1]
  def change
    create_table :haikus do |t|
      t.string :verse1
      t.string :verse2
      t.string :verse3

      t.timestamps
    end
  end
end
