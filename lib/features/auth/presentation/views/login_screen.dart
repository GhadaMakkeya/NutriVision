import 'package:flutter/material.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: SafeArea(
        child: 
        SingleChildScrollView(
          child: Column(
            children: [
              AuthLogo(),
            ],
          ),
        )
      )
    );
  }
}