// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:onlineshop/BasketInfo.dart';
import 'package:onlineshop/home.dart';
import 'ListviewItems.dart';

class Shoppingbasket extends StatefulWidget {
  const Shoppingbasket({super.key});

  @override
  State<Shoppingbasket> createState() => _ShoppingbasketState();
}

class _ShoppingbasketState extends State<Shoppingbasket> {
  static const titleStyle = TextStyle(
    color: Colors.black,
    fontFamily: "Irs",
    fontSize: 20,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );
  int total = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "سبد خرید شما",
              style: titleStyle,
            ),
            centerTitle: true,
            leading: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                MaterialPageRoute(builder: (context) => Home()));
              },
              child: Icon(
                Icons.arrow_back_ios,
                color: Colors.black45,
              ),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          body: ShoppingbasketUI(context),
        );
      }),
    );
  }

  // ignore: non_constant_identifier_names
  Widget ShoppingbasketUI(context) {
    // int total = BasketInfo.instance.items
    // .fold(0, (sum, item) => sum + int.parse(item.price));

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 60),
          child: ListView.builder(
              itemCount: BasketInfo.instance.items.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
                    child: Listviewitems(

                        BasketInfo.instance.items[index],
                        (int i) => setState(() => BasketInfo.instance.removeItemAtIndex(i)),
                        index),
                  ),
                );
              }),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Material(
          color: Colors.red,
          child: InkWell(
            onTap: () {
                
            },
            // ignore: sized_box_for_whitespace
            child: Container(
              height: 60,
              width: MediaQuery.of(context).size.width,
              child: Center(
                child: Text("پرداخت",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),),
                
              ),
            ),
          ),
          ),
        )
      ],
    );
  }
}
