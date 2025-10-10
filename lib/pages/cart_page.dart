import 'package:flutter/material.dart';
import 'package:food_app/components/cart/my_cart_title.dart';
import 'package:food_app/components/my_button.dart';
import 'package:food_app/model/restaurant.dart';
import 'package:food_app/pages/add_note_page.dart';
import 'package:food_app/pages/payment_page.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double totalPrices = 0;

  void initState() {
    super.initState();
  }

  void _showAddNoteDialog(BuildContext context) async {
    final note = await showDialog<String>(
      context: context,
      builder: (_) => const AddNotePage(),
    );
    if (note != null && note.isNotEmpty) {
      print("Ghi chú được nhập: $note");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Restaurant>(
      builder: (context, restaurant, child) {
        final userCart = restaurant.cart;

        return Scaffold(
          appBar: AppBar(
            title: Text("Cart"),
            backgroundColor: Colors.transparent,
            foregroundColor: Theme.of(context).colorScheme.inversePrimary,
            actions: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Are you sure you want to clear the carts"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            restaurant.clearCart();
                            totalPrices = 0;
                          },
                          child: Text("Yes"),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icon(Icons.delete),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    userCart.isEmpty
                        ? Expanded(child: Center(child: Text("Cart is empty")))
                        : Expanded(
                            child: ListView.builder(
                              itemCount: userCart.length,
                              itemBuilder: (context, index) {
                                final cartItem = userCart[index];
                                print("Cart page: ${cartItem}");
                                return MyCartTitle(cartItem: cartItem);
                              },
                            ),
                          ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                child: ElevatedButton(
                  onPressed: () => _showAddNoteDialog(context),
                  child: Text("Thêm ghi chú"),
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Text(
                      "Total Price:",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$${restaurant.getTotalPrice().toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // button to pay
              MyButton(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentPage()),
                ),
                text: "Payment",
              ),

              const SizedBox(height: 25),
            ],
          ),
        );
      },
    );
  }
}
