import 'package:flutter/material.dart';
import 'package:mynotes/auth/connect.dart';
import 'package:mynotes/auth/constant.dart';
import 'package:mynotes/auth/custom/alertdialoglogin.dart';
import 'package:mynotes/auth/custom/textform.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Connect connect = Connect();

  login() async {
    var response = await connect.postfunction(linklogin, {
      "email": emailController.text,
      "password": passwordController.text,
    });
    if (response["status"] == "success") {
      Navigator.pushNamedAndRemoveUntil(context, "home", (route) => false);
    } else if (response["status"] == "emailerror") {
      myAlertdialog(context, "Email Not found");
    } else if (response["status"] == "passerror") {
      myAlertdialog(context, "password Not correct");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 30),
                Center(
                  child: Container(
                    width: 80,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(90),
                    ),
                    child: Image.asset(
                      'images/sticky-note.png',
                      height: 100,
                      width: 100,
                    ),
                  ),
                ),
                Container(height: 20),
                const Text(
                  "Login",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Container(height: 10),
                const Text(
                  "Login To Continue Using The App",
                  style: TextStyle(color: Colors.grey),
                ),
                Container(height: 20),
                const Text("Email"),
                Container(height: 10),
                CustomTextForm(label: '', controller: emailController),
                Container(height: 10),
                const Text("Password"),
                Container(height: 10),
                Container(
                  width: double.infinity,
                  height: 70,
                  child: CustomTextForm(
                    label: '',

                    controller: passwordController,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 20),
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {},
                    child: Text(
                      "Forget Password?",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.red[400],
                  ),
                  width: double.infinity,
                  child: MaterialButton(
                    onPressed: () async {
                      await login();
                    },
                    child: Text("Login", style: TextStyle(color: Colors.white)),
                  ),
                ),
                SizedBox(height: 10),

                SizedBox(height: 10),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 20),
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed("signup");
                },
                child: Text(
                  "Don't have an account? Sign Up",
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
