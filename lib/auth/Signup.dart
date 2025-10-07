import 'package:flutter/material.dart';

import 'package:mynotes/auth/connect.dart';
import 'package:mynotes/auth/constant.dart';
import 'package:mynotes/auth/custom/textform.dart';

class Signup extends StatefulWidget {
  const Signup({Key? key}) : super(key: key);

  @override
  State<Signup> createState() => _SignUpState();
}

class _SignUpState extends State<Signup> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Connect connect = Connect();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();

  signup() async {
    var response = await connect.postfunction(linksignUp, {
      "username": usernameController.text,
      "email": emailController.text,
      "password": passwordController.text,
    });
    if (response["status"] == "success") {
      Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
    } else {
      print(response["status"]);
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
                  "Sign Up",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Container(height: 10),
                const Text(
                  "Sign Up To Use The App",
                  style: TextStyle(color: Colors.grey),
                ),
                Container(height: 20),
                const Text("Username"),
                Container(height: 10),
                Form(
                  child: CustomTextForm(
                    label: '',

                    controller: usernameController,
                  ),
                ),
                Container(height: 10),
                const Text("Email"),
                Container(height: 10),
                Form(
                  key: emailKey,
                  child: CustomTextForm(label: '', controller: emailController),
                ),
                Container(height: 10),
                const Text("Password"),
                Container(height: 10),
                CustomTextForm(label: '', controller: passwordController),
                Container(height: 10),

                Container(margin: const EdgeInsets.only(top: 10, bottom: 20)),
                SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.red[400],
                  ),
                  width: double.infinity,
                  height: 40,
                  child: InkWell(
                    onTap: () async {
                      await signup();
                    },
                    child: Center(
                      child: Text(
                        "Signup",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 20),
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed("login");
                },
                child: Text(
                  "Already have an account? Log In",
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
