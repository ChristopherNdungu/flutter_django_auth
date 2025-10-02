import 'package:flutter/material.dart';
import 'package:flutter_django_auth/pallete.dart';

class LoginField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  const LoginField({super.key, required this.hintText, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 400),
      child: TextFormField( controller: controller,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(27),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Pallete.borderColor,width: 3), borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Pallete.gradient2,width: 3), borderRadius: BorderRadius.circular(10)),
          hintText: hintText,
        ),
      ),
    );
  }
}