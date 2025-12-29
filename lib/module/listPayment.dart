import 'package:flutter/material.dart';
import 'package:nana_gaming_store/module/BuildPayment.dart';

class ListPaymment extends StatefulWidget {
  @override
  _ListPaymmentState createState() => _ListPaymmentState();
}

class _ListPaymmentState extends State<ListPaymment> {
  String? selectedPayment; // Store the selected payment method

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              buildPaymentOption('Master Card', '0998 7654 3457', 'assets/images/masterCard.png'),
              buildPaymentOption('Visa Card', '2342 2342 5534', 'assets/images/visaCard.png'),
              buildPaymentOption('KHQR', '', 'assets/images/kgqr.png'),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildPaymentOption(String label, String cardNumber, String imagePath) {
    bool isSelected = selectedPayment == cardNumber;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = cardNumber;
        });
      },
      child: Buildpayment(
        image: imagePath, 
        label: label,
        code: maskNumber(cardNumber),
        icon: isSelected ? Icons.brightness_7_rounded : Icons.radio_button_unchecked,
      ),
    );
  }

  String maskNumber(String code) {
    if (code.length > 4) {
      return '**** **** ${code.substring(code.length - 4)}';
    }
    return code; 
  }
}
