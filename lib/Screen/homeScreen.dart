import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/Card.dart';
import 'package:nana_gaming_store/Widget/Screen/categories_list.dart';
import 'package:nana_gaming_store/componnents/appProductDetail.dart';

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(context),
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      body: _buildBody(context),
    );
  }
}

Widget _buildBody(BuildContext context) {
  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/images/fast_server.png'),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 10),
          child: Text(
            'Categories',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 20,
              letterSpacing: 0.6,
            ),
          ),
        ),
        _buildCategories(context),
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 10),
          child: Text(
            'Populars',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 20,
              letterSpacing: 0.6,
            ),
          ),
        ),
        ALLProductDetial().buildPopulars(context),
      ],
    ),
  );
}

AppBar _appBar(BuildContext context) {
  return AppBar(
    backgroundColor: const Color.fromARGB(255, 255, 0, 195),
    title: Text(
      'Home Screen',
      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
    ),
    automaticallyImplyLeading: false,
    actions: [
      IconButton(
        icon: Icon(
          Icons.shopping_cart,
          color: Colors.white,
          size: 30,),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>CartPage(),),);
          },
        ),
      IconButton(
        icon: Icon(
          Icons.notifications,
          color: Colors.white,
          size: 34,
        ),
        onPressed: () {},
      ),
    ],
  );
}

Widget _buildCategories(BuildContext context) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 2),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/weekly.png', label: "Weekly Pass"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/daimond.png', label: "86 Diamonds"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/daimond.png', label: "257 Diamonds"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/daimond.png', label: "242 Diamonds"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/daimond.png', label: "706 Diamonds"),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: CategoriesList(
                    image: 'assets/images/daimond.png', label: "868 Diamonds"),
              ),
            ],
          ),
        )
      ],
    ),
  );
}
