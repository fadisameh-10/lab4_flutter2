
class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String size;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.size = 'M',
    this.isFavorite = false,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

List<CartItem> globalCartItems = [];

List<Product> dummyProducts = [
  Product(id: '1', name: 'Jacket Boucle', price: 72.59, image: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400'),
  Product(id: '2', name: 'Hoodie Casual', price: 65.00, image: 'https://tse4.mm.bing.net/th/id/OIP.2DbsdFIEbXFtYPt2Aq-LfQHaHZ?pid=Api&P=0&h=220?w=400'),
  Product(id: '3', name: 'Leather Jacket', price: 120.99, image: 'https://tse1.mm.bing.net/th/id/OIP.-TLGBZssOjI0jGqH0UQFjwHaJv?pid=Api&P=0&h=220?w=400'),
  Product(id: '4', name: 'Denim Coat', price: 89.99, image: 'https://images.unsplash.com/photo-1544923246-77307dd654cb?w=400'),
];

