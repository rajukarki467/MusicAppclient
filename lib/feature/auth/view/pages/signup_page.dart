import 'package:client/core/theme/app_pallete.dart';
import 'package:client/feature/auth/repositories/auth_remote_repositories.dart';
import 'package:client/feature/auth/view/pages/login_page.dart';
import 'package:client/feature/auth/view/widgets/auth_gradient_button.dart';
import 'package:client/feature/auth/view/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class SignupPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => SignupPage());

  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign Up. ",
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  CustomField(hintText: "Name", controller: nameController),
                  const SizedBox(height: 15),
                  CustomField(hintText: "Email", controller: emailController),
                  const SizedBox(height: 15),
                  CustomField(
                    hintText: "Password",
                    controller: passwordController,
                    isObscureText: true,
                  ),
                  const SizedBox(height: 20),
                  AuthGradientButton(
                    text: "Sign Up",
                    callback: () async {
                      if (_formKey.currentState!.validate()) {
                        final res = await AuthRemoteRepositories().signup(
                          name: nameController.text,
                          email: passwordController.text,
                          password: passwordController.text,
                        );

                        final val = switch (res) {
                          Left(value: final l) => l,
                          Right(value: final r) => r.toString(),
                        };
                        print(val);
                      }
                    },
                  ),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, LoginPage.route());
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Already have an account? ',
                        style: Theme.of(context).textTheme.titleMedium,
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Pallete.gradient2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
