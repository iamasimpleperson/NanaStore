import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nana_gaming_store/route.dart';

class LoadingTextScreen extends StatefulWidget {
  @override
  _LoadingTextScreenState createState() => _LoadingTextScreenState();
}

class _LoadingTextScreenState extends State<LoadingTextScreen> {
  final List<String> words = ["NanaGaming Store"];
  String displayedText = "";
  int currentIndex = 0;
  bool isLoading = true;
  int wordIndex = 0;

  @override
  void initState() {
    super.initState();
    startNextWordAnimation();
  }

  void startNextWordAnimation() {
    if (wordIndex >= words.length) {
      setState(() {
        isLoading = false;
      });
      /// for link to another pages

      Future.delayed(Duration(milliseconds: 500), () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ScreenRoute(),
          ),
        );
      });
      return;
    }

    final String word = words[wordIndex];
    displayedText = word.substring(0, 1);
    currentIndex = 1;

    Future.delayed(Duration(milliseconds: 2500), () {
      Timer.periodic(Duration(milliseconds: 60), (timer) {
        setState(() {
          if (currentIndex < word.length) {
            displayedText += word[currentIndex];
            currentIndex++;
          } else {
            timer.cancel();
            Future.delayed(Duration(milliseconds: 800), () {
              wordIndex++;
              startNextWordAnimation();
            });
          }
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: [Colors.blue, Colors.purple],
        ).createShader(bounds),
        child: Text(
          displayedText,
          style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 2),
        ),
      );
  }
}
