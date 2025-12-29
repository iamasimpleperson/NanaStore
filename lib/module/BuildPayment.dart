import 'package:flutter/material.dart';

class Buildpayment extends StatelessWidget {
  final String image;
  final String label;
  final String code;
  final IconData icon;

  const Buildpayment({
    Key? key,
    required this.image,
    required this.label,
    required this.code,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(top: 2, right: 25),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 5,
            spreadRadius: 2,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 110,
            decoration: BoxDecoration(
                color:Color(0xffFF00C8),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10))),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Image.asset(
                image,
                height: 80,
                width: 80,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            code,
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(255, 178, 178, 178),
            ),
          ),
          Icon(icon, size: 30, color: Colors.pink),
        ],
      ),
    );
  }
}
