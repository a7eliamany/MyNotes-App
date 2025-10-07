import 'package:flutter/material.dart';
import 'package:mynotes/auth/Signup.dart';
import 'package:mynotes/auth/login.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/Settings.dart';
import 'package:mynotes/view/addnotepage.dart';
import 'package:mynotes/view/home.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? sharedPreferences;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Notesprovider()),
        ChangeNotifierProvider(create: (context) => Folderprovider()),
        ChangeNotifierProvider(create: (context) => Darkmode()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyApp7();
}

class MyApp7 extends State<MyApp> {
  @override
  void initState() {
    context.read<Darkmode>().initstate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Darkmode>(
      builder: (context, controller, i) {
        return MaterialApp(
          routes: {
            "login": (context) => LoginPage(),
            "signup": (context) => Signup(),
            "home": (context) => HomePage(),
            "settings": (context) => Settings(),
            "addNotePage": (context) => AddNotePage(),
          },

          debugShowCheckedModeBanner: false,
          themeMode: controller.mode,
          darkTheme: controller.current_darkthemedata,
          theme: controller.current_lighthemedata,
          home: HomePage(),
        );
      },
    );
  }
}
