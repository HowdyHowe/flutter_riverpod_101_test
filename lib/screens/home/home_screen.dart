import 'package:flutter/material.dart';
import 'package:learnriverpod/shared/cart_icon.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learnriverpod/providers/cart_provider.dart';
import 'package:learnriverpod/providers/product_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allProducts = ref.watch(productsProvider);
    final cartProducts = ref.watch(cartProvider);

    print(cartProducts.contains(allProducts[0]));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Garage Sale Products'),
        actions: const [CartIcon()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: allProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey.withValues(alpha: 0.05),
              child: Column(
                children: [
                  Image.asset(allProducts[index].image, width: 60, height: 60),
                  Text(allProducts[index].title),
                  Text('Rp. ${allProducts[index].price}k'),

                  cartProducts.contains(allProducts[index])
                      ? TextButton(
                          onPressed: () {
                            ref
                                .read(cartProvider.notifier)
                                .removeProduct(allProducts[index]);
                          },
                          child: Text("Remove"),
                        )
                      : TextButton(
                          onPressed: () {
                            ref
                                .read(cartProvider.notifier)
                                .addProduct(allProducts[index]);
                          },
                          child: Text("Add to cart"),
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
