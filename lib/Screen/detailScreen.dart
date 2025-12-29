// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/Card.dart';
import 'package:nana_gaming_store/componnents/appProductDetail.dart';
import 'package:nana_gaming_store/module/cartItem.dart';
import 'package:nana_gaming_store/module/cartService.dart';

class DetailScreen extends StatefulWidget {
  final String label;
  final double price;
  final String image;
  final String detial;

  const DetailScreen({
    required this.label,
    required this.price,
    required this.image,
    required this.detial,
  });

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

// class BuildStar {
//   Widget buildStar(BuildContext context, {double size = 35}) {
//     return Row(
//       children: [
//         Icon(Icons.star, color: Colors.yellow, size: size),
//         Icon(Icons.star, color: Colors.yellow, size: size),
//         Icon(Icons.star, color: Colors.yellow, size: size),
//         Icon(Icons.star_half, color: Colors.yellow, size: size),
//         Icon(Icons.star_border, color: Colors.yellow, size: size),
//       ],
//     );
//   }
// }

class _DetailScreenState extends State<DetailScreen> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      appBar: AppBar(
        title: Text(widget.label),
        backgroundColor: Color(0xffFF0099),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              color: Color(0xffFF0099),
              child: Image.asset(
                widget.image,
                height: 200,
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      BuildStar().buildStar(context, size: 30),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(widget.price.toStringAsFixed(2),
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.amberAccent,
                              )),
                          Text(
                            " / Weekly",
                            style: TextStyle(
                              fontSize: 24,
                              color: const Color.fromARGB(255, 255, 255, 255),
                            ),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                if (counter > 1) counter--;
                              });
                            },
                            icon: Icon(Icons.remove),
                            color: Colors.blueAccent,
                            iconSize: 28,
                          ),
                          SizedBox(width: 8),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey.shade300),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              child: Text(
                                "$counter",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                counter++;
                              });
                            },
                            icon: Icon(Icons.add),
                            color: Colors.blueAccent,
                            iconSize: 28,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Product Details",
                    style: TextStyle(
                        fontSize: 25,
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontWeight: FontWeight.w700),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text(
                      widget.detial,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ),
                  ),
                  SizedBox(height: 14),
                ],
              ),
            ),
            Column(
              children: [
                ALLProductDetial().buildPopulars(context),
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Total Price',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    widget.price.toStringAsFixed(2),
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // Add to cart
                  double? parsedPrice = double.tryParse(widget.price.toStringAsFixed(2));

                  CartService().addToCart(CartItem(
                    label: widget.label,
                    price: parsedPrice ?? 0.0,
                    quantity: counter,
                    image: widget.image,
                  ));

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartPage()),
                  );

                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(content: Text('Item added to cart!')),
                  // );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 0, 149),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  'Add To Cart',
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
      ),
    );
  }
}
