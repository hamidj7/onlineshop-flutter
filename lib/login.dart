import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:onlineshop/home.dart';
import 'selector.dart';
import 'signup.dart';
// import 'package:http/http.dart' as http;

void main() {
  runApp(Login());
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

late String username, password;
var _usernameController = TextEditingController();
var _passwordController = TextEditingController();
final _messengerKey = GlobalKey<ScaffoldMessengerState>();

class _LoginState extends State<Login> {
  @override
  void initState() {
    username = "";
    password = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: _messengerKey,
      home: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "ورود",
              style: TextStyle(
                  fontFamily: "Irs",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54),
            ),
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 6,
            leading: InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Selector()));
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black54,
                )),
          ),
          body: LoginUi(),
        );
      }),
    );
  }
}

class LoginUi extends StatelessWidget {
  const LoginUi({super.key});
  static const titleStyle = TextStyle(
    color: Colors.blueAccent,
    fontFamily: "Irs",
    fontSize: 24,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static const inputStyle = TextStyle(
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
    return Center(
      child: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Text(
            "فروشگاه آنلاین",
            style: titleStyle,
          ),
          SizedBox(
            height: 45,
          ),
          Container(
            height: 350,
            margin: EdgeInsets.fromLTRB(30, 0, 30, 0),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 10,
              child: Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),

                    //*usernameInput
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 35, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "نام کاربری",
                          style: inputStyle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                      child: TextField(
                        controller: _usernameController,
                        textAlign: TextAlign.center,
                        style: inputStyle,
                        decoration: InputDecoration(
                          hintText: "نام کاربری (تلفن همراه)",
                          hintStyle: hintText,
                          suffixIcon: Icon(Icons.phone_android),
                        ),
                        onChanged: (value) {
                          username = value;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 75,
                    ),

                    //*passwordInput

                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 35, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "رمز عبور",
                          style: titleStyle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                      child: TextField(
                        controller: _passwordController,
                        textAlign: TextAlign.center,
                        style: inputStyle,
                        decoration: InputDecoration(
                          hintText: "رمز عبور",
                          hintStyle: hintText,
                          suffixIcon: Icon(Icons.lock),
                        ),
                        onChanged: (value) {
                          password = value;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 35,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 90,
          ),
          TextButton(
            onPressed: () {
              if (_usernameController.text == "") {
                ShowSnackBar(context, "نام کاربری را وارد کنید");
              } else if (_passwordController.text == "") {
                ShowSnackBar(context, "رمز عبور را وارد کنید");
              } else {
                sendLoginRequest(
                    context: context,
                    username: _usernameController.text,
                    password: _passwordController.text);
              }
            },
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              fixedSize: Size(340, 60),
              backgroundColor: Colors.blue,
              elevation: 10,
              textStyle: TextStyle(fontSize: 22, fontFamily: "Irs"),
            ),
            child: Text(
              "ورود",
            ),
          ),
          SizedBox(
            height: 45,
          ),
          InkWell(
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Signup()));
              },
              child: Text(
                "حساب کاربری ندارید؟",
                style: inputStyle,
              ))
        ],
      ),
    );
  }

  void sendLoginRequest(
      {required BuildContext context,
      required String username,
      required String password}) async {
    try {
      final body = <String, dynamic>{
        "username": username,
        "password": password
      };
      Response response = await post(
          Uri.parse(
              "http://localhost/all_projects/flutter/onlineshop/api/login.php"),
          body: body);
      if (!context.mounted) return;

      if (response.statusCode == 200) {
        var data = json.decode(utf8.decode(response.bodyBytes));
        if (data["error"] == false) {
          ShowSnackBar(
            context,
            data["message"],
          );
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Home()));
        } else {
          ShowSnackBar(context, data["message"]);
        }
      } else {
        ShowSnackBar(context,
            "خطایی در ارتباط با سرور رخ داده است. لطفا بعدا امتحان کنید");
      }
    } catch (e) {
      ShowSnackBar(context, "ارور $e");
    }
  }

  // ignore: non_constant_identifier_names
  void ShowSnackBar(BuildContext context, String message) {
    _messengerKey.currentState!.showSnackBar(SnackBar(
      backgroundColor: Colors.black,
      content: Text(
        message,
        style: TextStyle(
            fontFamily: "Irs",
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
      elevation: 5,
      duration: Duration(seconds: 7),
      action: SnackBarAction(
        label: "تایید",
        onPressed: () {},
        textColor: Colors.yellowAccent,
      ),
    ));
  }
}
