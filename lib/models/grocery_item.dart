class GroceryItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  int quantity;

  GroceryItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.quantity = 1,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
      'quantity': quantity,
    };
  }

  factory GroceryItem.fromMap(Map<String, dynamic> map) {
    return GroceryItem(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      price: map['price'].toDouble(),
      imageUrl: map['imageUrl'],
      description: map['description'],
      quantity: map['quantity'] ?? 1,
    );
  }
}