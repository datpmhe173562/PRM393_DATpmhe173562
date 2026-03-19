import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final viewModel = ref.read(cartProvider.notifier);

    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Home'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ProductDetail'),
          ),
        ],
      ),
      body: Column(
        children: [
          // DANH SÁCH SẢN PHẨM
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: cartItems.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isPortrait ? 1 : 2,
                childAspectRatio: 3,
              ),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return CartItemWidget(item: item, viewModel: viewModel);
              },
            ),
          ),

          // PHẦN TỔNG TIỀN
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide()),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Subtotal: ${viewModel.subtotal}'),
                Text('Discount: ${viewModel.discount}'),
                Text(
                  'Total: ${viewModel.total}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Checkout'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final dynamic viewModel;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          // ẢNH (placeholder)
          Container(
            width: 80,
            height: 80,
            color: Colors.grey[300],
            child: const Icon(Icons.image),
          ),

          const SizedBox(width: 10),

          // THÔNG TIN
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.name),
                Text('Price: ${item.price}'),
                Text('Qty: ${item.quantity}'),
              ],
            ),
          ),

          // NÚT + -
          Column(
            children: [
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => viewModel.increaseQuantity(item),
              ),
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () => viewModel.decreaseQuantity(item),
              ),
            ],
          ),

          // XOÁ
          IconButton(
  icon: const Icon(Icons.close),
  onPressed: () {
    if (item.id != null) {
      viewModel.removeItem(item.id!);
    }
  },
),
        ],
      ),
    );
  }
}