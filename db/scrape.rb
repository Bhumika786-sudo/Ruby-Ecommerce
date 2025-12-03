require 'mechanize'

agent = Mechanize.new
url = 'https://books.toscrape.com/'

puts "Scraping #{url}..."
page = agent.get(url)

# Create a category for scraped books
category = Category.find_or_create_by!(name: 'Scraped Books')

# Scrape the first 20 books
page.search('.product_pod').first(20).each do |product_pod|
  title = product_pod.search('h3 a').attr('title').text
  price_text = product_pod.search('.price_color').text
  price = price_text.gsub('£', '').to_f
  
  # Check availability
  availability = product_pod.search('.instock.availability').text.strip
  stock_quantity = availability == 'In stock' ? 10 : 0
  
  # Get relative image URL and convert to absolute
  image_url = product_pod.search('img').attr('src').text
  absolute_image_url = agent.resolve(image_url).to_s

  puts "Creating product: #{title} - $#{price}"
  
  product = Product.find_or_create_by!(title: title) do |p|
    p.description = "A scraped book titled #{title}."
    p.price = price
    p.stock_quantity = stock_quantity
    p.category = category
    p.is_on_sale = [true, false].sample
  end

  # Attach image if not already attached
  unless product.image.attached?
    begin
      downloaded_image = URI.open(absolute_image_url)
      product.image.attach(io: downloaded_image, filename: File.basename(absolute_image_url))
      puts "  Attached image."
    rescue => e
      puts "  Failed to attach image: #{e.message}"
    end
  end
end

puts "Scraping completed!"
