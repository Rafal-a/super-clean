import 'package:flutter/material.dart';
import 'package:super_clean/custom_text_field.dart';
import 'package:super_clean/gender_options.dart';
import 'package:super_clean/login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool showPassword = true; // control password visibility
  GenderOptions? _genderSelected = GenderOptions.male;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(14),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Image.asset(
                  "images/sign_up_logo.png",
                  width: 100,
                  height: 100,
                  cacheHeight: 180,
                  cacheWidth: 180,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                SizedBox(height: 40),
                CustomTextField(
                  hintText: 'name',
                  keyboardType: TextInputType.text,
                  isPassword: false,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Please enter your full name';
                      return null;
                    },
                ),
                SizedBox(height: 20),
                CustomTextField(
                  isPassword: false,
                  keyboardType: TextInputType.phone,
                  hintText: 'Phone Number',
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Please enter your phone number';
                    return null;
                  },
                ),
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
                SizedBox(height: 16),
                SegmentedButton<GenderOptions>(
                  emptySelectionAllowed: true,
                  segments:
                    GenderOptions.values.map((_option){
                      return ButtonSegment<GenderOptions>(
                        value: _option,
                        label: Text(_option.label),
                        icon: Icon(_option.icon),
                      );
                    }).toList(),
                   selected: _genderSelected != null ? {_genderSelected!} : {},
                  onSelectionChanged: (Set<GenderOptions>newSelection){
                    setState(() {
                      _genderSelected = newSelection.isEmpty?null: newSelection.first;
                    });
                  },
                ),
                SizedBox(height: 32),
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
                  child: Text("Sign Up"),
                ),
                SizedBox(height: 20),
                SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?"),
                    TextButton(
                      style: ButtonStyle(splashFactory: NoSplash.splashFactory),
                      onPressed: () => {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context)=> LoginPage()))
                      },
                      child: Text(
                        "LOGIN",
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
