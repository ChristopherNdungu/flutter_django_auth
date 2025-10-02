import 'package:flutter/material.dart';
import 'package:flutter_django_auth/auth_services.dart';
import 'package:flutter_django_auth/pallete.dart';
import 'package:flutter_django_auth/screens/login_screen.dart';
import 'package:flutter_django_auth/widgets/login_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final AuthService authService = AuthService();

  void signUpUser() async {
  print("Signup button tapped");

  try {
    final response = await authService.signup(
      nameController.text,
      emailController.text,
      passwordController.text,
    );

    print("Signup response: $response");

    if (!mounted) return;  // Ensure widget is still mounted before calling context
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Response: ${response.toString()}')),
    );

    if (response['success'] == true) {
      if (!mounted) return;
      // Show dialog for successful signup
      _showDialog('Signup Successful', 'You can now login.', true);
    } else {
      if (!mounted) return;
      // Show dialog for signup failure
      _showDialog('Signup Failed', response['message'] ?? 'An error occurred.', false);
    }
  } catch (e) {
    print("Signup error: $e");
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  }
}

void _showDialog(String title, String content, bool isSuccess) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            if (isSuccess) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            }
          },
          child: const Text("OK"),
        ),
      ],
    ),
  );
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
                'Sign up.',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              ),
              const SizedBox(height: 50),
              LoginField(
                controller: nameController,
                hintText: 'Enter your name',
              ),
              const SizedBox(height: 15),
              LoginField(
                controller: emailController,
                hintText: 'Enter your email',
              ),
              const SizedBox(height: 15),
              LoginField(
                controller: passwordController,
                hintText: 'Enter your Password',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(395, 55),
                  backgroundColor: Pallete.gradient1,
                ),
                onPressed: signUpUser,
                child: const Text(
                  'Sign up',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 50),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ));
                },
                child: const Text('Login User?'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
