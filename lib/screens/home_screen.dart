import 'package:flutter/material.dart';
import 'package:flutter_django_auth/pallete.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Center(
              child: Text(
                'YES!!!',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(395, 55),
                  backgroundColor: Pallete.gradient1,
                ),
                onPressed: () {Navigator.of(context).pop();},
                
                child: Text(
                  'Sign Out',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                
        )
        )],
        ),
      ),
    );
  }
}
