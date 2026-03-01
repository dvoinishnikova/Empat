import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:logger/logger.dart';
import '../models/cart_model.dart';
import 'package:go_router/go_router.dart';
import '../app_routes.dart';

final logger = Logger();

class ProductCard extends StatefulWidget {
  final String title;
  final String price;
  final String image;

  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.image,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isLoading = false;

  Future<void> _buy({required bool useAwait}) async {
    setState(() => _isLoading = true);

    Future<int> delayed = Future.delayed(const Duration(seconds: 2), () => 12);

    if (useAwait) {
      try {
        int value = await delayed;
        logger.i('Await result: $value');
      } catch (e) {
        logger.e('Error with await', e);
      }
    } else {
      delayed
          .then((value) {
            logger.i('Then result: $value');
          })
          .catchError((e) {
            logger.e('Error with then', e);
          });
    }

    if (!mounted) return;

    Provider.of<CartModel>(context, listen: false).addItem();

    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Товар додано (${useAwait ? 'await' : 'then'})")),
    );
  }

  Future<void> _openDetails() async {
    final result = await context.push(
      AppRoute.product.path,
      extra: {
        'title': widget.title,
        'price': widget.price,
        'image': widget.image,
      },
    );
    if (!mounted) return;

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [Colors.purple.shade50, Colors.white]),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade100,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
            child: SizedBox(
              width: 150,
              height: 180,
              child: Image.asset(widget.image, fit: BoxFit.cover),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.price,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),

                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => _buy(useAwait: true),
                              icon: const Icon(Icons.flash_on),
                              label: const Text("Купити (await)"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                foregroundColor: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),

                            OutlinedButton.icon(
                              onPressed: () => _buy(useAwait: false),
                              icon: const Icon(Icons.schedule),
                              label: const Text("Купити (then)"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.deepPurple,
                                side: const BorderSide(color: Colors.deepPurple),
                              ),
                            ),
                            const SizedBox(height: 6),

                            ElevatedButton.icon(
                              onPressed: _openDetails,
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text("Перейти на деталі"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple.shade200,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}