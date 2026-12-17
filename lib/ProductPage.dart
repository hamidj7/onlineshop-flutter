// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:onlineshop/BasketInfo.dart';
import 'package:onlineshop/home.dart';
import 'package:onlineshop/product.dart';

class ProductPage extends StatelessWidget {
  final Product _product;
  const ProductPage(this._product, {super.key});

  static const titleStyle = TextStyle(
    color: Colors.black,
    fontFamily: "Irs",
    fontSize: 20,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static const inputTitle = TextStyle(
    color: Colors.blueAccent,
    fontFamily: "Irs",
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );

  static const hintText = TextStyle(
    color: Colors.black45,
    fontFamily: "Irs",
    fontSize: 14,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "جزییات محصول ",
              style: titleStyle,
            ),
            centerTitle: true,
            leading: InkWell(
                onTap: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (context) => Home()));
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black45,
                )),
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          body: descriptionUI(context),
        );
      }),
    );
  }

  Widget descriptionUI(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Container(
            height: 170,
            width: MediaQuery.of(context).size.width / 2,
            margin: EdgeInsets.all(0),
            child: Image.asset(
              _product.image,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 80,
            width: double.infinity,
            margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 10,
              child: Center(
                child: Text(
                  _product.name,
                  style: inputTitle,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 45,
          ),
          Container(
            height: 200,
            width: double.infinity,
            margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 10,
              child: Center(
                child: Text(
                  _product.description,
                  style: titleStyle,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 45,
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: InkWell(
                  onTap: () {
                    BasketInfo.instance.addItem(_product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("به سبد خرید اضافه شد")),
                    );
                  },
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    width: MediaQuery.of(context).size.width,
                    child: Center(
                      child: Text(
                        "افرودن به سبد خرید",
                        style: TextStyle(
                            fontFamily: "Irs",
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
