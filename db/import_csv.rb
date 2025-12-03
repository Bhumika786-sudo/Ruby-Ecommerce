require 'csv'
require 'open-uri'

csv_file = Rails.root.join('db', 'products.csv')

puts "Importing products from #{csv_file}..."

CSV.foreach(csv_file, headers: true) do |row|
  category_name = row['Category']
  category = Category.find_or_create_by!(name: category_name)

  product = Product.find_or_create_by!(title: row['Title']) do |p|
    p.description = row['Description']
    p.price = row['Price'].to_f
    p.stock_quantity = row['Stock Quantity'].to_i
    p.category = category
    p.is_on_sale = [true, false].sample
  end

  image_url = row['Image URL']
  if image_url.present? && !product.image.attached?
    begin
      downloaded_image = URI.open(image_url)
      product.image.attach(io: downloaded_image, filename: File.basename(image_url))
      puts "  Attached image for #{product.title}"
    rescue => e
      puts "  Failed to attach image for #{product.title}: #{e.message}"
    end
  end

  puts "Imported: #{product.title}"
end

puts "CSV Import completed!"
