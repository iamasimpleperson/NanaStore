import 'package:flutter/material.dart';
import 'package:nana_gaming_store/componnents/loadingText.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      body: _buildBody(),
      // bottomNavigationBar: _buildButton(context),
    );
  }

  
  Widget _buildBody() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Image.asset('assets/images/logo.PNG', scale: 2),
              SizedBox(height: 10),
              LoadingTextScreen()
            ],
          ),
        ],
      ),
    );
  }

  // Widget _buildButton(BuildContext context) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 70),
  //     child: GestureDetector(
  //       onTap: () {
  //         Navigator.push(
  //             context, MaterialPageRoute(builder: (context) => ScreenRoute()));
  //       },
  //       child: Container(
  //         width: 130,
  //         height: 60,
  //         decoration: BoxDecoration(
  //             boxShadow: [
  //               BoxShadow(
  //                   color: Colors.black,
  //                   spreadRadius: 0,
  //                   blurRadius: 5,
  //                   offset: Offset(0, 4))
  //             ],
  //             borderRadius: BorderRadius.circular(15),
  //             color: const Color.fromARGB(255, 255, 0, 162)),
  //         child: Center(
  //             child: Text(
  //           "Get Start",
  //           style: TextStyle(color: Colors.white, fontSize: 20),
  //         )),
  //       ),
  //     ),
  //   );
  // }
}
