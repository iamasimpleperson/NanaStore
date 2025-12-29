import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/signIn.dart';
import 'package:nana_gaming_store/Widget/input.dart';
import 'package:nana_gaming_store/route.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 0, 195),
        body: _buildBody(context),
      ),
    );
  }
}

Widget _buildBody(BuildContext context) {
  return Center(
    child: SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 140,
          ),
          Text(
            "Sign Up",
            style: TextStyle(
                color: Colors.white,
                fontSize: 45,
                fontWeight: FontWeight.w600,
                letterSpacing: 2),
          ),
          Center(
            child: Text(
              "To get more advantages sign up your account\nby filling in some informational",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
            child: Container(
              width: double.infinity,
              height: 560,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Usa Name",
                          style: TextStyle(fontSize: 17),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Input(
                          controller: TextEditingController(),
                          hintText: 'Enter your username',
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email Address",
                          style: TextStyle(fontSize: 17),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Input(
                          controller: TextEditingController(),
                          hintText: 'Email or Phone Number',
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Create a Password",
                          style: TextStyle(fontSize: 17),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Input(
                          controller: TextEditingController(),
                          hintText: 'Password',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  _buildIconButton(context),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUp(),
                          ),
                        );
                      },
                      child: Text('Already have account to go Sign in')),
                  SizedBox(
                    height: 55,
                  ),
                  _buildBox
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildIconButton(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>ScreenRoute(),),);
    },
    child: Padding(
      padding: const EdgeInsets.only(left: 17, right: 17, top: 5),
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Color.fromARGB(255, 255, 0, 162)),
        child: Center(
            child: Text(
          'Sign Up',
          style: TextStyle(color: Colors.white, fontSize: 20),
        )),
      ),
    ),
  );
}

Widget get _buildBox {
  return Column(
    children: [
      Text(
        'Other sign in options',
        style: TextStyle(color: Colors.grey),
      ),
      SizedBox(
        height: 7,
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.grey,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 7),
              child: Image.asset(
                'assets/images/facebook.png',
                scale: 7,
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.grey,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 7),
              child: Image.asset(
                'assets/images/google.webp',
                scale: 65,
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.grey,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 7),
              child: Image.asset(
                'assets/images/apple.png',
                scale: 16,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
