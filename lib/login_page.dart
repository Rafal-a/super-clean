import 'package:flutter/material.dart';
import 'package:super_clean/Custom%20widgets/custom_text_field.dart';
import 'package:super_clean/sign_up.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool showPassword = true; // Variable to control password visibility

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 40),
                Image.asset(
                  "images/sign_up_logo.png",
                  width: 100,
                  height: 100,
                  cacheHeight: 180,
                  cacheWidth: 180,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 16,),
                Text(
                  "Login",
                  style: TextStyle(fontSize: 26,
                  fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                CustomTextField(hintText: 'Phone number',isPassword: false, keyboardType: TextInputType.phone, validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your phone number';
                  return null;
                },),
                SizedBox(height: 20),
                CustomTextField(
                  hintText: 'Password',
                  isPassword: true,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Please enter a password';
                    return null;
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    style: ButtonStyle(splashFactory: NoSplash.splashFactory),
                    onPressed: () => {},
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    // TODO: LATER on
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0597DC),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: Text('LOGIN'),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?"),
                    TextButton(
                      style: ButtonStyle(splashFactory: NoSplash.splashFactory),
                      onPressed: () => {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpPage()))
                      },
                      child: Text(
                        "SIGN UP",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
