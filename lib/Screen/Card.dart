import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/CheckOut.dart';
import 'package:nana_gaming_store/componnents/deviderDashes.dart';
import 'package:nana_gaming_store/module/cartItem.dart';
import 'package:nana_gaming_store/module/cartService.dart';

class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartService cartService = CartService();

  double getGrandTotal() {
    return cartService.items.fold(0.0, (total, item) {
      double itemPrice = double.tryParse(item.price.toStringAsFixed(2)) ?? 0.0;
      return total + (itemPrice * item.quantity);
    });
  }

  void _showRemoveDialog(CartItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirm Removal"),
          content: Text(
              "Are you sure you want to remove ${item.label} from the cart?"),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  cartService.removeFromCart(item);
                });
                Navigator.of(context).pop();
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double grandTotal = getGrandTotal();
    double deliveryCharge = 0.10;
    double discount = (grandTotal > 100) ? grandTotal * 0.1 : 0.0;
    double finalTotal = grandTotal + deliveryCharge - discount;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Center(child: Text('Your Cart')),
        actions: [
          IconButton(
            icon:
                const Icon(Icons.notifications, color: Colors.white, size: 30),
            onPressed: () {},
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      ),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Column(
          children: [
            const SizedBox(height: 10),
            Expanded(
              child: cartService.items.isEmpty
                  ? const Center(
                      child:
                          Text("Cart is empty", style: TextStyle(fontSize: 18)))
                  : ListView.builder(
                      itemCount: cartService.items.length,
                      itemBuilder: (context, index) {
                        CartItem item = cartService.items[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 16),
                          elevation: 4,
                          child: ListTile(
                            leading: Container(
                              width: 60,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                item.image,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(
                              "${item.label} x${item.quantity}",
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Package",
                                    style: TextStyle(fontSize: 15)),
                                Row(
                                  children: [
                                    Text(
                                      "\$${item.price}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(255, 16, 168, 94),
                                      ),
                                    ),
                                    const Text("/Package",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _showRemoveDialog(item),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(20),
              child: _boxTotal(grandTotal),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _totalPrice(context, finalTotal),
    );
  }
}

Widget _totalPrice(BuildContext context, double finalTotal) {
  return Container(
    width: double.infinity,
    height: 130,
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 1),
          color: const Color.fromARGB(96, 255, 10, 206),
          blurRadius: 3,
        ),
        BoxShadow(
          offset: Offset(0, -1),
          color: Colors.black38,
          blurRadius: 8,
        )
      ],
      color: const Color.fromARGB(255, 255, 0, 195),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Total Price',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
              Text(
                '\$${finalTotal.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.amberAccent,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CheckOut()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 255, 0, 149),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 5,
            ),
            child: const Text(
              'Check-Out',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _boxTotal(double price) {
  double deliveryCharge = 0.1;
  double discount = (price > 100) ? price * 0.1 : 0.0;
  double finalTotal = price + deliveryCharge - discount;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          blurRadius: 10,
          spreadRadius: 2,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              // border: OutlineInputBorder(
              //   borderRadius: BorderRadius.circular(25), // Set rounded corners
              //   borderSide: BorderSide(color: Colors.blue),
              // ),
              labelText: 'Enter Promo Code',
              // onChanged: (value) {}, // Update the discount code when entered
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(
                  color: const Color.fromARGB(255, 235, 234, 234),
                ),
              ),
              suffixIcon: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 120,
                  height: 55,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    color: Colors.pink,
                    borderRadius: BorderRadius.only(
                      topRight:
                          Radius.circular(30), // Match rounded corners here
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Align(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Apply',
                          style: TextStyle(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              fontSize: 20,
                              fontWeight: FontWeight.w600),
                        ),
                      )),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          _buildTotalRow("Sub Total", "\$${price.toStringAsFixed(2)}"),
          SizedBox(
            height: 10,
          ),
          _buildTotalRow(
              "Delivery Charge", "\$${deliveryCharge.toStringAsFixed(2)}"),
          SizedBox(
            height: 10,
          ),
          _buildTotalRow("Discount", "-\$${discount.toStringAsFixed(2)}"),
          const SizedBox(height: 50),
          const DashedDivider(),
          const SizedBox(height: 15),
          _buildTotalRow("Final Total", "\$${finalTotal.toStringAsFixed(2)}",
              bold: true),
        ],
      ),
    ),
  );
}

Widget _buildTotalRow(String label, String value, {bool bold = false}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: TextStyle(
            fontSize: 18,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal),
      ),
      Text(
        value,
        style: TextStyle(
            fontSize: 18,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal),
      ),
    ],
  );
}
