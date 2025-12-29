import 'package:flutter/material.dart';

class Input extends StatelessWidget {
  final TextEditingController controller; // For handling input
  final String hintText; // Custom hint text
  
  Input({required this.controller, this.hintText = 'UserName'});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16.0, 
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.white, 
        contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
        
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.blueAccent, 
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey.withOpacity(0.5), // Subtle border color
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0), // Rounded edges
        ),
        
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red, 
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }
}
