import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final bool isPassword;
  final TextInputType keyboardType;

  // Parent screen can have control
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final String? Function(String?) validator;

  const CustomTextField({
    super.key,
    this.hintText,
    required this.isPassword,
    required this.keyboardType,
    this.controller,
    this.onChanged,
    required this.validator,

  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  @override
  void initState() {
    super.initState();
    _obscureText= widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      textInputAction: TextInputAction.next,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPassword? _obscureText:false,
      onChanged: widget.onChanged,
      validator: widget.validator,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: Colors.grey
        ),
        suffixIcon: widget.isPassword?
       IconButton( icon: (Icon(_obscureText? Icons.visibility_off: Icons.visibility)),
       onPressed: ()=>setState(() {_obscureText=! _obscureText;})
         ,):null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: Color(0xFF126EB4), width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(24),
        ),
        )

    );
  }
}


