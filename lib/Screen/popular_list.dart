import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/detailScreen.dart';
import 'package:nana_gaming_store/componnents/appProductDetail.dart';
class BuildPopular extends StatelessWidget {
  final String image;
  final String label;
  final double price; // Set price as double here
  final Widget icon;

  const BuildPopular({
    Key? key,
    required this.image,
    required this.label,
    required this.price,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xffFF00C8),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 35, 35, 35),
            spreadRadius: -2,
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 35, 35, 35),
                      spreadRadius: -2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ],
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xffFF0099)),
              width: double.infinity,
              height: 130,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              children: [
                BuildStar().buildStar(context),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "\$${price.toStringAsFixed(2)}", // Display price as formatted string
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
                Container(
                  height: 40,
                  width: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffFF0099),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(255, 35, 35, 35),
                        spreadRadius: -2,
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      )
                    ],
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.add,
                      size: 18,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            label: label,
                            price: price,
                            image: image,
                            detial: 'Your detail description here.',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
