class CreateLeaveEvents < ActiveRecord::Migration[6.0]
  def change
    create_table :leave_events do |t|
      t.string :name
      t.string :description
      t.string :leave_type

      t.timestamps
    end
  end
end
