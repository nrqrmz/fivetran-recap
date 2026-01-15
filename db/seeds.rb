# Clear existing products (optional, for reseeding)
puts "Cleaning database..."
Product.destroy_all

puts "Creating products..."

products = [
  # Electronics
  { name: "MacBook Pro Laptop", category: "Electronics", price_cents: 129999, image_url: "https://images.unsplash.com/photo-1511385348-a52b4a160dc2?w=800" },
  { name: "Wireless Gaming Mouse", category: "Electronics", price_cents: 7999, image_url: "https://images.unsplash.com/photo-1618424181497-157f25b6ddd5?w=800" },
  { name: "Bluetooth Headphones", category: "Electronics", price_cents: 14999, image_url: "https://images.unsplash.com/photo-1577375729152-4c8b5fcda381?w=800" },
  { name: "USB-C Hub Adapter", category: "Electronics", price_cents: 4999, image_url: "https://images.unsplash.com/photo-1498049860654-af1a5c566876?w=800" },

  # Clothing
  { name: "Classic Denim Jacket", category: "Clothing", price_cents: 8999, image_url: "https://images.unsplash.com/photo-1558769132-cb1aea458c5e?w=800" },
  { name: "Cotton T-Shirt Pack", category: "Clothing", price_cents: 3499, image_url: "https://plus.unsplash.com/premium_photo-1664202526047-405824c633e7?w=800" },
  { name: "Slim Fit Chinos", category: "Clothing", price_cents: 5999, image_url: "https://images.unsplash.com/photo-1685883785864-431b0dc72e77?w=800" },
  { name: "Wool Winter Sweater", category: "Clothing", price_cents: 7999, image_url: "https://images.unsplash.com/photo-1685883785843-049df7767ce1?w=800" },

  # Home
  { name: "Minimalist Table Lamp", category: "Home", price_cents: 6999, image_url: "https://images.unsplash.com/photo-1616046229478-9901c5536a45?w=800" },
  { name: "Indoor Plant Pot Set", category: "Home", price_cents: 2999, image_url: "https://images.unsplash.com/photo-1618220179428-22790b461013?w=800" },
  { name: "Ceramic Vase Collection", category: "Home", price_cents: 4599, image_url: "https://images.unsplash.com/photo-1572048572872-2394404cf1f3?w=800" },
  { name: "Velvet Throw Pillows", category: "Home", price_cents: 3999, image_url: "https://plus.unsplash.com/premium_photo-1670360414946-e33a828d1d52?w=800" },

  # Sports
  { name: "Professional Tennis Racket", category: "Sports", price_cents: 12999, image_url: "https://images.unsplash.com/photo-1602211844066-d3bb556e983b?w=800" },
  { name: "Leather Baseball Glove", category: "Sports", price_cents: 8999, image_url: "https://images.unsplash.com/photo-1653681498612-37ec55093e29?w=800" },
  { name: "Adjustable Dumbbell Set", category: "Sports", price_cents: 19999, image_url: "https://images.unsplash.com/photo-1562771242-a02d9090c90c?w=800" },
  { name: "Yoga Mat Premium", category: "Sports", price_cents: 4499, image_url: "https://images.unsplash.com/photo-1592709823125-a191f07a2a5e?w=800" },

  # Books
  { name: "Bestseller Fiction Novel", category: "Books", price_cents: 2499, image_url: "https://images.unsplash.com/photo-1677230986567-806de95c3d05?w=800" },
  { name: "Self-Help Masterclass", category: "Books", price_cents: 1999, image_url: "https://images.unsplash.com/photo-1506880018603-83d5b814b5a6?w=800" },
  { name: "Photography Art Book", category: "Books", price_cents: 4999, image_url: "https://images.unsplash.com/photo-1519791883288-dc8bd696e667?w=800" },
  { name: "Cooking Recipe Collection", category: "Books", price_cents: 3499, image_url: "https://images.unsplash.com/photo-1522008342704-6b265b549c37?w=800" }
]

products.each do |product_attrs|
  Product.create!(product_attrs)
end

puts "Created #{Product.count} products!"
