import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/popular_list.dart';

class BuildStar {
  Widget buildStar(BuildContext context, {double size = 18.0}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: Colors.yellow, size: size),
        Icon(Icons.star, color: Colors.yellow, size: size),
        Icon(Icons.star, color: Colors.yellow, size: size),
        Icon(Icons.star_half, color: Colors.yellow, size: size),
        Icon(Icons.star_half, color: Colors.yellow, size: size),
      ],
    );
  }
}


class ALLProductDetial {
  Widget buildPopulars(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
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
              icon: BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "86 Daimonds",
              price: 1.25,
              icon: BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "172 Daimonds",
              price: 2.35,
              icon: BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "257 Daimonds",
              price: 3.35,
              icon: BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "343 Daimonds",
              price: 4.40,
              icon:BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "429 Daimonds",
              price: 5.55,
              icon: BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "514 Daimonds",
              price: 6.55,
              icon: BuildStar().buildStar(context),
            ),
           BuildPopular(
              image: 'assets/images/daimond.png',
              label: "343 Daimonds",
              price: 4.40,
              icon:BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "343 Daimonds",
              price: 4.40,
              icon:BuildStar().buildStar(context),
            ),
            BuildPopular(
              image: 'assets/images/daimond.png',
              label: "343 Daimonds",
              price: 4.40,
              icon:BuildStar().buildStar(context),
            ),
      ]
      
        ),
      ],
    );
  }
}
