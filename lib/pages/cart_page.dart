import 'package:delivery_app/models/resturant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/my_button.dart';
import '../components/my_cart_tile.dart';
import 'payment_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Resturant>(builder:(context,Resturant, child){
      // cart
      final userCart = Resturant.cart;

      // sacffold UI
      return Scaffold(
        appBar:AppBar(
          title: const Text("Cart"),
          backgroundColor:  Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.inversePrimary,
          actions: [
            // clear cart button
            IconButton(
              onPressed: (){
                showDialog(
                  context: context, 
                  builder: (context) => AlertDialog(
                    title: Text("Are you sure you want to clear the cart?"),
                    actions: [
                      // cancel button
                      TextButton(
                        onPressed: () =>Navigator.pop(context),
                        child: Text("Cancel")
                      ),
                      // yes button
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Resturant.clearCart();
                        },
                        child: Text("Yes")
                      )
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.delete_outline),
            )
          ],
        ),
        // ✅ إصلاح: إزالة الـ Column المضمّن عشان ما يصير تعارض ارتفاع
        body: Column(
          children: [
            // List of cart items
            Expanded(
              child: userCart.isEmpty
                  ? Center(
                    child: Text('Cart is empty')
                  )
                  : ListView.builder(
                      itemCount: userCart.length,
                      itemBuilder: (context,index) {
                        final cartItem = userCart[index];
                        return MyCartTile(cartItem: cartItem);  
                      },
                    ),
            ),

            // button to pay
            MyButton(
              onTap: userCart.isEmpty ? null : () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PaymentPage(),
                )
              ),
              text: "Go to checkout",
            ),
            const SizedBox(height: 25),
          ],
        ),
      );
    });
  }
}