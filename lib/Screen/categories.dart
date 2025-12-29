import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/popular_list.dart';
class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      appBar: _appBar(context),
      body: SingleChildScrollView(
        child: _buildBody(context),
      ),
    );
  }
}

class BuildStar {
  Widget buildStar({double size = 14.0}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        4,
        (index) => Icon(Icons.star, color: Colors.yellow, size: size),
      )..add(Icon(Icons.star_half, color: Colors.yellow, size: size)),
    );
  }
}

Widget _buildBody(BuildContext context) {
  return Column(
    children: [
      GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        padding: const EdgeInsets.all(10.0),
        childAspectRatio: 0.74,
        shrinkWrap: true,
        children: [
          BuildPopular(
            image: 'assets/images/weekly.png',
            label: "Weekly Pass",
            price: 1.40,
            icon: BuildStar().buildStar(size: 30.0), // Corrected
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "86 Diamonds",
            price: 1.25,
            icon: BuildStar().buildStar(size: 20.0), // Corrected
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "172 Diamonds",
            price: 2.35,
            icon: BuildStar().buildStar(size: 10.0),
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "257 Diamonds",
            price: 3.35,
            icon: BuildStar().buildStar(size: 10.0),
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "343 Diamonds",
            price: 4.40,
            icon: BuildStar().buildStar(size: 10.0),
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "429 Diamonds",
            price: 5.55,
            icon: BuildStar().buildStar(size: 10.0),
          ),
           BuildPopular(
            image: 'assets/images/daimond.png',
            label: "343 Diamonds",
            price: 4.40,
            icon: BuildStar().buildStar(size: 10.0),
          ),
          BuildPopular(
            image: 'assets/images/daimond.png',
            label: "429 Diamonds",
            price: 5.55,
            icon: BuildStar().buildStar(size: 10.0),
          ),
        ],
      ),
    ],
  );
}

AppBar _appBar(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: const Color.fromARGB(255, 255, 0, 195),
    title: const Text(
      'Categories',
      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
    ),
    actions: [
      IconButton(
        icon: const Icon(
          Icons.notifications,
          color: Colors.white,
          size: 40,
        ),
        onPressed: () {},
      ),
    ],
  );
}
