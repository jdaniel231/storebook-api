class CreateJwtDenylist < ActiveRecord::Migration[8.0]
  def change
    create_table :jwt_denylists do |t|
      t.string :token, null: false
      t.timestamps
    end
    add_index :jwt_denylists, :token, unique: true
  end
end
