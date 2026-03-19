import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../services/database_helper.dart';

class CartViewModel extends StateNotifier<List<CartItem>> {
  CartViewModel() : super([]) {
    loadItems();
  }

  final db = DatabaseHelper.instance;

  // Load từ SQLite
  Future<void> loadItems() async {
  final items = await db.getAllItems();

  // Nếu DB rỗng → thêm data mẫu
  if (items.isEmpty) {
    await db.insertItem(
      CartItem(name: 'Product 1', price: 100, quantity: 1, discount: 10),
    );
    await db.insertItem(
      CartItem(name: 'Product 2', price: 200, quantity: 2, discount: 20),
    );
    await db.insertItem(
      CartItem(name: 'Product 3', price: 150, quantity: 1, discount: 5),
    );
  }

  // Load lại dữ liệu
  final newItems = await db.getAllItems();
  state = newItems;
}

  // Tăng số lượng
  Future<void> increaseQuantity(CartItem item) async {
    final updatedItem = item.copyWith(quantity: item.quantity + 1);

    await db.updateItem(updatedItem);

    state = [
      for (final i in state)
        if (i.id == item.id) updatedItem else i
    ];
  }

  // Giảm số lượng
  Future<void> decreaseQuantity(CartItem item) async {
    if (item.quantity <= 1) return;

    final updatedItem = item.copyWith(quantity: item.quantity - 1);

    await db.updateItem(updatedItem);

    state = [
      for (final i in state)
        if (i.id == item.id) updatedItem else i
    ];
  }

  // Xoá item
  Future<void> removeItem(int id) async {
    await db.deleteItem(id);

    state = state.where((item) => item.id != id).toList();
  }

  // ---------------- TÍNH TOÁN ----------------

  double get subtotal {
    return state.fold(0, (sum, item) => sum + item.price * item.quantity);
  }

  double get discount {
    return state.fold(0, (sum, item) => sum + item.discount);
  }

  double get total {
    return subtotal - discount;
  }
}