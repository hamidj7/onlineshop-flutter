// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:onlineshop/product.dart';

// ignore: prefer_generic_function_type_aliases
typedef RemoveItem(int index);

// ignore: must_be_immutable
class Listviewitems extends StatefulWidget {
  final Product _product;

  // int _count = 0;
final RemoveItem _removeItem;

  final int _index;
  const Listviewitems(this._product,this._removeItem, this._index, {super.key});
  @override
  State<Listviewitems> createState() => _ListviewitemsState();
}

class _ListviewitemsState extends State<Listviewitems> {
  static const titleStyle = TextStyle(
    color: Colors.black,
    fontFamily: "Irs",
    fontSize: 16,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static const priceStyle = TextStyle(
    color: Colors.black,
    fontFamily: "Irs",
    fontSize: 14,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static const tomanStyle = TextStyle(
    color: Colors.black,
    fontFamily: "Irs",
    fontSize: 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );



  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
      elevation: 10,
      child: Container(
        margin: EdgeInsets.all(0),
        height: 180,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(padding: EdgeInsets.all(20),
            child: Container(
        margin: EdgeInsets.all(0),
              height: 130,
              width: 130,
              child: Image.asset(widget._product.image,width: 100,height: 100,fit: BoxFit.fill,),
            ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(padding: EdgeInsets.all(20),
                child: Container(
        margin: EdgeInsets.all(0),
                  height: 60,
                  width: 180,
                  child: Text(widget._product.name,style: titleStyle,textAlign: TextAlign.end,),
                ),
                ),
                Padding(padding: EdgeInsets.fromLTRB(0, 30, 0, 0),
                  child: Container(
        margin: EdgeInsets.all(0),
                    height: 20,
                    width: 180,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: (){
                            widget._removeItem(widget._index);
                          },
                          child: Icon(Icons.delete,color: Colors.red,),
                          ),
                          Row(
                            children: [
                              Text("تومان",style: tomanStyle,),
                              Text(widget._product.price,style: priceStyle,),
                            ],
                          )
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
