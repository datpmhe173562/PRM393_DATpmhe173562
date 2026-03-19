import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/cart_viewmodel.dart';
import '../models/cart_item.dart';

final cartProvider =
    StateNotifierProvider<CartViewModel, List<CartItem>>(
  (ref) => CartViewModel(),
);