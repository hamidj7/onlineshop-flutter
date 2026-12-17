import 'package:flutter/material.dart';
import 'login.dart';
import 'signup.dart';

void main() {
  runApp(Selector());
}

class Selector extends StatefulWidget {
  const Selector({super.key});

  @override
  State<Selector> createState() => _SelectorState();
}

class _SelectorState extends State<Selector> {
  static const titleStyle = TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.blue,
      letterSpacing: 0.5,
      fontFamily: "Irs");
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            SizedBox(
              height: 10,
            ),
            Text(
              "خوش آمدید",
              style: titleStyle,
            ),
            SizedBox(
              height: 40,
            ),
            Image.asset(
              "assets/welcome.gif",
              height: 250,
              width: 250,
            ),
            SizedBox(
              height: 80,
            ),
            TextButton(
                onPressed: () {
                   Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Login()));
                },
                style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    fixedSize: Size(330, 60),
                    backgroundColor: Colors.blue,
                    elevation: 10,
                    textStyle: TextStyle(
                        fontSize: 22, fontFamily: "Irs", color: Colors.white)),
                child: Text("ورود")),
            SizedBox(
              height: 30,
            ),
            TextButton(
              onPressed: () {
               Navigator.push(context,
               MaterialPageRoute(builder: (context) => Signup()));
              },
              style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  fixedSize: Size(330, 60),
                  backgroundColor: Colors.white,
                  elevation: 10,
                  textStyle: TextStyle(
                      fontSize: 22, fontFamily: "Irs", color: Colors.blue)),
              child: Text("ثبت نام"),
            )
          ]),
        ),
      ),
    );
  }
}
