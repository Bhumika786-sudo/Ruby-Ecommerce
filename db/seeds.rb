

# Provinces
provinces = [
  { name: 'Alberta', gst_rate: 0.05, pst_rate: 0.00, hst_rate: 0.00 },
  { name: 'British Columbia', gst_rate: 0.05, pst_rate: 0.07, hst_rate: 0.00 },
  { name: 'Manitoba', gst_rate: 0.05, pst_rate: 0.07, hst_rate: 0.00 },
  { name: 'New Brunswick', gst_rate: 0.00, pst_rate: 0.00, hst_rate: 0.15 },
  { name: 'Newfoundland and Labrador', gst_rate: 0.00, pst_rate: 0.00, hst_rate: 0.15 },
  { name: 'Northwest Territories', gst_rate: 0.05, pst_rate: 0.00, hst_rate: 0.00 },
  { name: 'Nova Scotia', gst_rate: 0.00, pst_rate: 0.00, hst_rate: 0.15 },
  { name: 'Nunavut', gst_rate: 0.05, pst_rate: 0.00, hst_rate: 0.00 },
  { name: 'Ontario', gst_rate: 0.00, pst_rate: 0.00, hst_rate: 0.13 },
  { name: 'Prince Edward Island', gst_rate: 0.00, pst_rate: 0.00, hst_rate: 0.15 },
  { name: 'Quebec', gst_rate: 0.05, pst_rate: 0.09975, hst_rate: 0.00 },
  { name: 'Saskatchewan', gst_rate: 0.05, pst_rate: 0.06, hst_rate: 0.00 },
  { name: 'Yukon', gst_rate: 0.05, pst_rate: 0.00, hst_rate: 0.00 }
]

provinces.each do |province_attrs|
  Province.find_or_create_by!(name: province_attrs[:name]) do |province|
    province.assign_attributes(province_attrs)
  end
end

User.find_or_create_by!(email: 'admin@example.com') do |user|
  user.password = 'password'
  user.password_confirmation = 'password'
  user.address = '123 Admin St'
  user.province = Province.first
  user.admin = true
end

# Categories
categories = ['Electronics', 'Books', 'Clothing', 'Home & Garden']
categories.each do |name|
  Category.find_or_create_by!(name: name)
end

# Tags
tags = ['Best Seller', 'New Arrival', 'Eco-friendly', 'Limited Edition']
tags.each do |name|
  Tag.find_or_create_by!(name: name)
end

# Products
100.times do
  product = Product.create!(
    title: Faker::Commerce.product_name,
    description: Faker::Lorem.paragraph,
    price: Faker::Commerce.price(range: 10..1000.0),
    stock_quantity: Faker::Number.between(from: 0, to: 100),
    category: Category.all.sample,
    is_on_sale: [true, false].sample
  )
  
  # Assign random tags
  product.tags << Tag.all.sample(rand(0..2))
end

# Pages
Page.find_or_create_by!(permalink: 'about') do |page|
  page.title = 'About Us'
  page.content = 'Welcome to RubyStore! We are the best.'
end

Page.find_or_create_by!(permalink: 'contact') do |page|
  page.title = 'Contact Us'
  page.content = 'Contact us at support@rubystore.com'
end

puts "Seeding completed!"