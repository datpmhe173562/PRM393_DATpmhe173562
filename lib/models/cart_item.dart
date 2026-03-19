class CartItem {
  final int? id;
  final String name;
  final double price;
  final int quantity;
  final double discount;

  CartItem({
    this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.discount,
  });

  // Convert từ Map (SQLite) -> Object
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      discount: map['discount'],
    );
  }

  // Convert Object -> Map (để lưu SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'quantity': quantity,
      'discount': discount,
    };
  }

  // Tạo bản copy (rất quan trọng khi update state)
  CartItem copyWith({
    int? id,
    String? name,
    double? price,
    int? quantity,
    double? discount,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
    );
  }
}