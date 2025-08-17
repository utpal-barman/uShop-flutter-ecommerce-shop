import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:u_shop/providers/cart.dart';
import 'package:u_shop/providers/orders.dart';

class PlaceOrderScreen extends StatelessWidget {
  static const routeName = '/place-order';
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Place Order"),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(4.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      "Total",
                      style:
                          TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10),
                    Chip(
                      label: Text("\$${cart.totalAmount.toStringAsFixed(2)}"),
                    )
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: FittedBox(
                          child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                            "\$${cart.items.values.toList()[index].price}"),
                      )),
                    ),
                    title: Text("${cart.items.values.toList()[index].title}"),
                    subtitle: Text(
                        "Total: \$${(cart.items.values.toList()[index].price * cart.items.values.toList()[index].quantity).toStringAsFixed(2)}"),
                    trailing:
                        Text("${cart.items.values.toList()[index].quantity} x"),
                  ),
                );
              },
              itemCount: cart.itemCount,
            ),
          ),
          Container(
            padding: EdgeInsets.all(8.0),
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                "PLACE ORDER",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Provider.of<Orders>(context, listen: false).addOrder(
                  cart.items.values.toList(),
                  cart.totalAmount,
                );
                cart.clear();
                Navigator.of(context).pop(); // Go back to the previous screen
              },
            ),
          ),
        ],
      ),
    );
  }
}
