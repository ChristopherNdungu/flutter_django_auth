import 'package:flutter/material.dart';
import 'package:flutter_django_auth/auth_services.dart';
import 'package:flutter_django_auth/pallete.dart';
import 'package:flutter_django_auth/screens/home_screen.dart';
// import 'package:flutter_django_auth/screens/home_screen.dart';
import 'package:flutter_django_auth/widgets/login_field.dart';
import 'package:flutter_django_auth/widgets/social_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthService authService = AuthService();

  void loginUser() async {
    print("Signin button tapped");
    bool success = await authService.login
    (
      // context: context,
      nameController.text,
      passwordController.text,
    );
    if (success) {
    print("Login successful");
    // Navigate to HomeScreen or wherever you need to go
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()), // Make sure to import HomeScreen
    );
  } else {
    print("Login failed");
    // Optionally, show a Snackbar or AlertDialog with an error message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Invalid credentials. Please try again.")),
    );
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset('assets/images/signin_balls.png'),
              const Text(
                'Sign in.',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              ),
              const SizedBox(height: 50),
              SocialButton(
                iconPath: 'assets/svgs/g_logo.svg',
                label: 'Continue with Google',
              ),
              const SizedBox(height: 20),
              SocialButton(
                iconPath: 'assets/svgs/fb_logo.svg',
                label: 'Continue with facebook',
                horizontalPadding: 90,
              ),
              const SizedBox(height: 15),
              const Text('Or', style: TextStyle(fontSize: 17)),
              const SizedBox(height: 15),
              LoginField(
                controller: nameController,
                hintText: 'User name',
              ),
              const SizedBox(height: 15),
              LoginField(
                controller: passwordController,
                hintText: 'Password',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(395, 55),
                  backgroundColor: Pallete.gradient1,
                ),
                onPressed: () {
                  loginUser();
                },
                child: Text(
                  'Sign in',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
