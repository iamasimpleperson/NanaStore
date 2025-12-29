import 'package:flutter/material.dart';
import 'dart:math';
import 'package:nana_gaming_store/module/listPayment.dart';
import 'package:nana_gaming_store/module/cartService.dart';
import 'package:lottie/lottie.dart';

class CheckOut extends StatefulWidget {
  @override
  _CheckOutState createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  final CartService cartService = CartService();
  bool isPaymentConfirmed = false; // Boolean to check payment status

  double getGrandTotal() {
    return cartService.items.fold(0.0, (total, item) {
      double itemPrice = double.tryParse(item.price.toStringAsFixed(2)) ?? 0.0;
      return total + (itemPrice * item.quantity);
    });
  }

  
  @override
  Widget build(BuildContext context) {
    double grandTotal = getGrandTotal();
    double deliveryCharge = 0.10;
    double discount = (grandTotal > 100) ? grandTotal * 0.1 : 0.0;
    double finalTotal = grandTotal + deliveryCharge - discount;

    return Scaffold(
      backgroundColor: Color(0xffFF00C8),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Center(
          child: Text('CHECKOUT', style: TextStyle(color: Colors.white)),
        ),
        actions: [
          IconButton(
            icon:
                const Icon(Icons.notifications, color: Colors.white, size: 30),
            onPressed: () {},
          ),
        ],
        backgroundColor: Color(0xffFF00C8),
      ),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Payment",
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              ListPaymment(),
             // Lottie.asset('assets/lottie/loadingPay.json'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _totalPrice(context, finalTotal),
    );
  }

  Widget _totalPrice(BuildContext context, double finalTotal) {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: Color(0xffFF00C8),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            color: Colors.pink.withOpacity(0.5),
            blurRadius: 3,
          ),
          BoxShadow(
            offset: Offset(0, -1),
            color: Colors.black38,
            blurRadius: 8,
          ),
        ],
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
                const Text(
                  'Total Price',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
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
                if (!isPaymentConfirmed) {
                  setState(() {
                    isPaymentConfirmed = true; // Set condition to true
                  });
                  _showPaymentDialog(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 0, 149),
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 5,
              ),
              child: const Text(
                'Payment',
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

  void _showPaymentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            "Payment Confirmation",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          content: const Text(
            "Are you sure you want to proceed with the payment?",
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                setState(() {
                  isPaymentConfirmed = false; // Reset the condition
                });
              },
              child: const Text(
                "Cancel",
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _showPaymentSuccess(context); // Call success function
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
              ),
              child: const Text(
                "Confirm",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showPaymentSuccess(BuildContext context) {
    final randomNumber = Random().nextInt(9000000) + 1000000;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Column(
            children: [
              Image.asset(
                'assets/images/successIcon.png',
                width: 200,
                height: 200,
              ),
              SizedBox(height: 20),
              Text(
                "Payment Successful",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
          content: Text(
            "Your order #$randomNumber is successfully placed.",
            textAlign: TextAlign.center,
          ),
          actions: [
            Column(
              children: [
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        isPaymentConfirmed = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                    ),
                    child: Text(
                      "Track My Order",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        isPaymentConfirmed = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      "Go Back",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
