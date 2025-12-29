import 'package:flutter/material.dart';

class CategoriesList extends StatelessWidget {
  final String image;
  final String label;

  const CategoriesList({
    key,
    required this.image,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 100,
        height: 120,
        decoration: BoxDecoration(
          boxShadow: [
                  BoxShadow(
                      color: Colors.black,
                      spreadRadius: -2,
                      blurRadius: 6,
                      offset: Offset(0, 2))
                ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(90),
            topRight: Radius.circular(90),
            bottomRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ),
          color: Color(0xffFF88F3),
          
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                  color: Color(0xffff00c8),
                  borderRadius: BorderRadius.circular(900)),
              child: IconButton(
                  onPressed: () {},
                  icon: Image.asset(
                    image,
                    scale: 10,
                  )),
            ),
            SizedBox(
              height: 7,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(
                label,
                style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
            )
          ],
        ),
      ),
    );
  }
}
