import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lap14/feature/authentication/log_in/widget/custom_text_field.dart';
import '../../../core/color_manager.dart';
import '../../../core/widget/custom_button.dart';
import '../../home_screen/home_screen.dart';
import '../cubit/cubit_logic.dart';
import '../cubit/cubit_state.dart';
import '../sign_up/sign_up.dart';

class LogInScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: BlocConsumer<AuthLogic, AuthState>(
          builder: (context, state) {
            var myCubit = context.read<AuthLogic>();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 27),
                Text('login'),
                SizedBox(height: 16),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        hintText: 'email',
                        preIcon: Icons.email_outlined,
                        controller: emailController,
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              !value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      CustomTextField(
                        hintText: 'name',
                        preIcon: CupertinoIcons.person,
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      CustomTextField(
                        hintText: 'password',
                        preIcon: Icons.key,
                        postIcon: CupertinoIcons.eye_slash,
                        controller: passwordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      CustomButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            myCubit.login(
                              emailController.text,
                              passwordController.text,
                            );
                          }
                        },
                        title: 'Login',
                      ),
                      SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => SignUp()),
                          );
                        },
                        child: Text(
                          'Create new Account',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.black54,
                              thickness: 1,
                              indent: 20,
                              endIndent: 10,
                            ),
                          ),
                          Text(
                            'Or continue with',
                            style: TextStyle(color: Colors.black54),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.black54,
                              thickness: 1,
                              indent: 20,
                              endIndent: 10,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.apple, size: 30, color: Colors.black54),
                          SizedBox(width: 16),
                          Icon(Icons.facebook, size: 30, color: Colors.black54),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
          listener: (context, state) {
            if (state is AuthSuccessState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Login successful')));
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            } else if (state is AuthErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Login failed: ${state.error}')),
              );
            }
          },
        ),
      ),
    );
  }
}
