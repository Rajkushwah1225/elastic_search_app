# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Product.create(name: "iPhone 13", description: "Apple mobile", price: 70000, category: "mobile")
Product.create(name: "iPhone 14", description: "Latest Apple mobile", price: 80000, category: "mobile")
Product.create(name: "Samsung Galaxy", description: "Android phone", price: 50000, category: "mobile")
