class CreateTweetsNewPaths < ActiveRecord::Migration[7.1]
  def change
    create_table :tweets_new_paths do |t|
      t.string :title
      t.string :author
      t.integer :price
      t.text :story
      t.date :day

      t.timestamps
    end
  end
end
