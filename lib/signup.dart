import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'selector.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(Signup());
}

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

late String username, password, repeatpassword;
var _usernameController = TextEditingController();
var _passwordController = TextEditingController();
var _repeatpasswordController = TextEditingController();
final _messengerKey = GlobalKey<ScaffoldMessengerState>();

class _SignupState extends State<Signup> {
  @override
  void initState() {
    username = "";
    password = "";
    repeatpassword = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: _messengerKey,
      home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              "ثبت نام",
              style: TextStyle(
                  color: Colors.black54,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
            leading: InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Selector()));
                },
                child: Icon(Icons.arrow_back_ios)),
            backgroundColor: Colors.white,
            elevation: 6,
          ),
          body: SignupUi()),
    );
  }
}

class SignupUi extends StatelessWidget {
  static const titleStyle = TextStyle(
    color: Colors.blueAccent,
    fontFamily: "Irs",
    fontSize: 24,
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
    fontSize: 18,
  );

  const SignupUi({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 40),
          Text("فروشگاه آنلاین ", style: titleStyle),
          SizedBox(
            height: 40,
          ),
          Container(
            height: 450,
            margin: EdgeInsets.fromLTRB(30, 0, 30, 0),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 10,
              child: Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                    ),

                    //* usernameInput
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 35, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text("نام کاربری", style: inputTitle),
                      ),
                    ),
                    Padding(
                        padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                        child: TextField(
                          controller: _usernameController,
                          textAlign: TextAlign.center,
                          style: inputTitle,
                          decoration: InputDecoration(
                            hintText: "شماره موبایل",
                            hintStyle: hintText,
                            suffixIcon: Icon(Icons.phone_android),
                          ),
                          onChanged: (value) {
                            username = value;
                          },
                        )),
                    SizedBox(
                      height: 60,
                    ),

                    //* passwordInput
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 35, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text("کلمه عبور", style: inputTitle),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                      child: TextField(
                        controller: _passwordController,
                        textAlign: TextAlign.center,
                        style: inputTitle,
                        decoration: InputDecoration(
                          hintText: "کلمه عبور",
                          hintStyle: hintText,
                          suffixIcon: Icon(Icons.lock),
                        ),
                        onChanged: (value) {
                          password = value;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 60,
                    ),
                    //* repeatpasswordInput
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 35, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text("تکرار کلمه عبور", style: inputTitle),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                      child: TextField(
                        controller: _repeatpasswordController,
                        textAlign: TextAlign.center,
                        style: inputTitle,
                        decoration: InputDecoration(
                          hintText: "تکرار کلمه عبور",
                          hintStyle: hintText,
                          suffixIcon: Icon(Icons.lock),
                        ),
                        onChanged: (value) {
                          repeatpassword = value;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 60,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          TextButton(
            onPressed: () {
              if (password != repeatpassword) {
                ShowSnackBar(context, "رمز عبور و تکرار آن با هم یکسان نیست");
              } else if (_usernameController.text == "") {
                ShowSnackBar(context, "نام کاربری را وارد کنید");
              } else if (_passwordController.text == "") {
                ShowSnackBar(context, "کلمه عبور را وارد کنید");
              } else if (_repeatpasswordController.text == "") {
                ShowSnackBar(context, "تکرار کلمه عبور را وارد کنید");
              } else {
                sendSignupRequest(
                    context: context,
                    username: _usernameController.text,
                    password: _passwordController.text);
                _usernameController.text = "";
                _passwordController.text = "";
                _repeatpasswordController.text = "";
              }
            },
            style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                fixedSize: Size(330, 60),
                backgroundColor: Colors.blueAccent,
                elevation: 10,
                textStyle: TextStyle(fontSize: 22, fontFamily: "Irs")),
            child: Text("ثبت نام"),
          )
        ],
      ),
    );
  }

  // ignore: non_constant_identifier_names
  void ShowSnackBar(BuildContext context, String message) {
    _messengerKey.currentState!.showSnackBar(
      SnackBar(
      backgroundColor: Colors.black,
      content: Text(
        message,
        style: TextStyle(
            fontFamily: "Irs",
            fontSize: 20,
            color: Colors.white,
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

  void sendSignupRequest(
    {
        required BuildContext context,
      required String username,
      required String password}) async {
    try {
      final body = <String, dynamic>{
        'username': username,
        'password': password
      };
      Response response = await http.post(
          Uri.parse(
              "http://localhost/all_projects/flutter/onlineshop/api/signup.php"),
          body: body);

      if (!context.mounted) return;

      if (response.statusCode == 200) {
        var data = json.decode(utf8.decode(response.bodyBytes));
        ShowSnackBar(context, data["message"]);
      } else {
        ShowSnackBar(context, "ارتباط با سرور با مشکل مواجه شد");
      }
    } catch (e) {
      ShowSnackBar(context, "ارور $e");
    }
  }
}
