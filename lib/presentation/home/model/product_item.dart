
class ProductItem {
  final String name;
  final String price;
  final String emoji;
  final double stars;
  final int sold;
  final String tag;

  ProductItem({
    required this.name,
    required this.price,
    required this.emoji,
    required this.stars,
    required this.sold,
    this.tag = '',
  });
}

// TODO: move this to a separate file once we hook up the real api
final dummyData = {
  'Product X': [
    ProductItem(name: 'Wireless Headphones', price: '\$49.99', emoji: '🎧', stars: 4.5, sold: 1200, tag: 'Best Seller'),
    ProductItem(name: 'Mechanical Keyboard', price: '\$79.99', emoji: '⌨️', stars: 4.8, sold: 3400),
    ProductItem(name: 'Gaming Mouse', price: '\$44.99', emoji: '🖱️', stars: 4.5, sold: 2100, tag: 'Hot'),
    ProductItem(name: 'HD Webcam', price: '\$69.99', emoji: '📷', stars: 4.3, sold: 876),
    ProductItem(name: 'Desk Lamp', price: '\$22.99', emoji: '💡', stars: 4.2, sold: 654),
    ProductItem(name: 'Wireless Charger', price: '\$18.99', emoji: '⚡', stars: 4.0, sold: 1230, tag: 'Sale'),
    ProductItem(name: 'USB Hub 7-in-1', price: '\$24.99', emoji: '🔌', stars: 4.1, sold: 760),
    ProductItem(name: 'Power Bank 20k', price: '\$39.99', emoji: '🔋', stars: 4.5, sold: 2300, tag: 'Top Pick'),
  ],
  'Product Y': [
    ProductItem(name: 'Slim Fit Chinos', price: '\$34.99', emoji: '👖', stars: 4.1, sold: 765),
    ProductItem(name: 'Summer Dress', price: '\$27.99', emoji: '👗', stars: 4.5, sold: 2300, tag: 'Trending'),
    ProductItem(name: 'Leather Wallet', price: '\$19.99', emoji: '👜', stars: 4.3, sold: 1100),
    ProductItem(name: 'Baseball Cap', price: '\$11.99', emoji: '🧢', stars: 4.0, sold: 876),
    ProductItem(name: 'Sports Hoodie', price: '\$39.99', emoji: '🧥', stars: 4.4, sold: 1540, tag: 'Hot'),
    ProductItem(name: 'Ankle Boots', price: '\$54.99', emoji: '👢', stars: 4.2, sold: 987),
    ProductItem(name: 'UV Sunglasses', price: '\$15.99', emoji: '🕶️', stars: 3.9, sold: 430),
    ProductItem(name: 'Running Shoes', price: '\$29.99', emoji: '👟', stars: 4.2, sold: 876),
  ],
  'Product Z': [
    ProductItem(name: 'Bamboo Board', price: '\$16.99', emoji: '🪵', stars: 4.6, sold: 2100),
    ProductItem(name: 'Fleece Blanket', price: '\$24.99', emoji: '🛋️', stars: 4.7, sold: 3200, tag: 'Best Seller'),
    ProductItem(name: 'Candle Set x3', price: '\$21.99', emoji: '🕯️', stars: 4.5, sold: 1870),
    ProductItem(name: 'Ceramic Pot', price: '\$13.99', emoji: '🪴', stars: 4.3, sold: 654),
    ProductItem(name: 'Wall Clock', price: '\$29.99', emoji: '🕐', stars: 4.1, sold: 430, tag: 'New'),
    ProductItem(name: 'Aroma Diffuser', price: '\$32.99', emoji: '💨', stars: 4.4, sold: 1230),
    ProductItem(name: 'King Bed Sheet', price: '\$44.99', emoji: '🛏️', stars: 4.6, sold: 980, tag: 'Sale'),
    ProductItem(name: 'Knife Set 5pcs', price: '\$49.99', emoji: '🔪', stars: 4.5, sold: 2300),
  ],
};

const tabLabels = ['Product X', 'Product Y', 'Product Z'];