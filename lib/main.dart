import 'package:flutter/material.dart';
import 'package:onlineshop/selector.dart';
import 'package:splash_screen_view/SplashScreenView.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  static const titleStyle = TextStyle(
      fontFamily: 'Irs',
      fontSize: 20,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.5,
      color: Colors.blue);

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:FutureBuilder(
        future: Future.delayed(Duration(seconds: 3)),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return SplashScreenView(
              navigateRoute: Selector(),
              duration: 7000,
              imageSize: 250,
              imageSrc: 'assets/splashscreen_image.jpg',
              pageRouteTransition: PageRouteTransition.Normal,
              speed: 100,
              text: "به فروشگاه اینترنتی ما خوش آمدید",
              textStyle: titleStyle,
              textType: TextType.TyperAnimatedText,
              backgroundColor: Colors.white,
            );
          }
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        },
      ),
    );
  }
}
