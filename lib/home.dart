import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:http/http.dart';
import 'package:onlineshop/ProductPage.dart';
import 'package:onlineshop/product.dart';
import 'package:onlineshop/shoppingBasket.dart';

void main() {
  runApp(Home());
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  static const titleStyle = TextStyle(
      color: Colors.teal,
      fontFamily: "Irs",
      fontSize: 24,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.5);
  static const inputTitle = TextStyle(
    color: Colors.blueAccent,
    fontFamily: "Irs",
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );
//   static const hintText = TextStyle(
//  color: Colors.black45,
//     fontFamily: "Irs",
//     fontSize: 14,
//   );
  int _selectedIndexNavigationBar = 1;
  final List<Product> _items = [];
  @override
  void initState() {
    fetchProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //! appBar
        appBar: AppBar(
          title: Text(
            "فروشگاه من ",
            style: titleStyle,
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 10,
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Shoppingbasket()));
                },
                icon: Icon(
                  Icons.shopping_basket,
                  color: Colors.teal,
                  size: 30,
                ))
          ],
        ),
        //! body

        body: Builder(builder: (context) {
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                ImageSlideshow(
                  height: 220,
                  width: double.infinity,
                  initialPage: 0,
                  indicatorColor: Colors.teal,
                  indicatorBackgroundColor: Colors.grey,
                  isLoop: true,
                  autoPlayInterval: 3000,
                  children: [
                    Image.asset(
                      "assets/slider1.jpg",
                      fit: BoxFit.fill,
                    ),
                    Image.asset(
                      "assets/slider2.jpg",
                      fit: BoxFit.fill,
                    ),
                    Image.asset(
                      "assets/slider3.jpg",
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 60,
                    margin: EdgeInsets.fromLTRB(20, 10, 30, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: 30,
                        ),
                        Text(
                          "پرفروش ترین محصولات",
                          style: titleStyle,
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 330,
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: GridView.count(
                      scrollDirection: Axis.horizontal,
                      crossAxisCount: 1,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 15,
                      children: List.generate(_items.length, (int position) {
                        return generateItem(_items[position], context);
                      }),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 120,
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 10,
                    child: Image.asset(
                      "assets/hairdryer.webp",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 120,
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          height: 120,
                          margin: EdgeInsets.fromLTRB(1, 0, 1, 0),
                          width: (MediaQuery.of(context).size.width - 20) / 2,
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            elevation: 10,
                            child: Image.asset(
                              "assets/usbflash.jpg",
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 120,
                          margin: EdgeInsets.fromLTRB(5, 0, 5, 0),
                          width: (MediaQuery.of(context).size.width - 20) / 2,
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            elevation: 10,
                            child: Image.asset(
                              "assets/airpods.webp",
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 120,
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 10,
                    child: Image.asset(
                      "assets/powerbank.webp",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: 5,
                )
              ],
            ),
          );
        }),

        //! bottomNavigationBar: BottomNavigationBar
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 20,
          selectedFontSize: 16,
          selectedItemColor: Colors.teal,
          selectedIconTheme: IconThemeData(color: Colors.teal, size: 30),
          selectedLabelStyle: inputTitle,
          unselectedIconTheme: IconThemeData(size: 24),
          unselectedLabelStyle:
              TextStyle(fontFamily: "Irs", fontWeight: FontWeight.bold),
          unselectedFontSize: 14,
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.settings), label: "تنظیمات"),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "خانه"),
            BottomNavigationBarItem(
                icon: InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Shoppingbasket()));
                    },
                    child: Icon(Icons.shopping_basket)),
                label: "سبد خرید"),
          ],
          currentIndex: _selectedIndexNavigationBar,
          onTap: (int index) {
            setState(() {
              _selectedIndexNavigationBar = index;
            });
          },
        ),
      ),
    );
  }

  void fetchProduct() async {
    try {
      Response response = await get(Uri.parse(
          "http://localhost/all_projects/flutter/onlineshop/api/getProduct.php"));
      if (response.statusCode == 200) {
        setState(() {
          var data = jsonDecode(utf8.decode(response.bodyBytes));
          _items.clear();
          for (var item in data) {
            var myitem = Product(item['id'], item['name'], item['price'],
                item['image'], item['description']);
            _items.add(myitem);
          }
        });
      } else {
        // ignore: avoid_print
        print("server error: ${response.statusCode}");
      }
    } catch (e) {
      // ignore: avoid_print
      print("Error $e");
    }
  }

  Widget generateItem(Product product, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 10,
      child: InkWell(
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ProductPage(product)));
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 170,
                width: 190,
                child: Image.asset(product.image, fit: BoxFit.fill),
              ),
              SizedBox(
                height: 5,
              ),
              SizedBox(
                width: 220,
                height: 50,
                child: Text(
                  product.name,
                  style: TextStyle(
                      fontSize: 18, color: Colors.black, fontFamily: "Irs"),
                  textAlign: TextAlign.right,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Divider(
                height: 1,
                thickness: 1.5,
                endIndent: 15,
                indent: 15,
                color: Colors.grey[700],
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "تومان",
                      style: TextStyle(
                        fontFamily: "Irs",
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      product.price,
                      style: TextStyle(
                        fontFamily: "Irs",
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
