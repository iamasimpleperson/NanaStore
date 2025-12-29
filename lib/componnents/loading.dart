import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PaymentProcessingScreen extends StatefulWidget {
  @override
  _PaymentProcessingScreenState createState() => _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen> {
  bool _isLottieFinished = false;

  @override
  void initState() {
    super.initState();
    
    Future.delayed(Duration(seconds: 5), () {
      setState(() {
        _isLottieFinished = true;
      });
      _showPaymentSuccess(context);
    });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/lottie/loadingPay.json',
          onLoaded: (composition) {
            Future.delayed(composition.duration, () {
              if (mounted) {
                setState(() {
                  _isLottieFinished = true;
                });
                _showPaymentSuccess(context);
              }
            });
          },
        ),
      ),
    );
  }
}
