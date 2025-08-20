class AddColumnsToTweets < ActiveRecord::Migration[7.1]
  def change
    add_column :tweets, :title, :string
    add_column :tweets, :author, :string
    add_column :tweets, :price, :integer
    add_column :tweets, :story, :text
  end
end
