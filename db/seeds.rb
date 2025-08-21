# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Tag.create([
  { name: '恋愛' },
  { name: 'ファンタジー' },
  { name: 'ミステリー' },
  { name: '時代小説' },
  { name: '児童文学' },
  { name: 'ホラー'},
  { name: 'ノンジャンル'},
  { name: '映画化'},
  { name: 'ドラマ化'},
  { name: '漫画化'},
  { name: '2025発売'},
  { name: '2024発売'},
  { name: '2023発売'}

])