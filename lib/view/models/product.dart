class Product {
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String description;

  const Product({
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.name,
    required this.price,
    this.isFavorite = false,
    this.oldPrice,
  });
}

//
final List<Product> products = [
  const Product(
    name: 'Shoes',
    category: 'Footwear',
    price: 4500.00,
    oldPrice: 5000.00,
    imageUrl: 'assets/images/shoe.jpg',
    description: 'The best stylish shoes you can find in the market',
  ),
  const Product(
    name: 'Laptop',
    category: 'Electronics',
    price: 25000.00,
    oldPrice: 30000.00,
    isFavorite: true,
    imageUrl: 'assets/images/laptop.jpg',
    description: 'Modern and effient latest laptop',
  ),
  const Product(
    name: 'Jordan Shoes',
    category: 'Footwear',
    price: 5500.00,
    oldPrice: 6000.00,
    imageUrl: 'assets/images/shoe2.jpg',
    description: 'Dress with us in a fashonable and modern way',
  ),
  const Product(
    name: 'Puma',
    category: 'Footwear',
    price: 6700.00,
    oldPrice: 7000.00,
    isFavorite: true,
    imageUrl: 'assets/images/shoe.jpg',
    description: 'Long lasting and high quality Puma',
  ),
];
