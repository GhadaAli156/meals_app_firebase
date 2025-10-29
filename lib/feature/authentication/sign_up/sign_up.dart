import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/color_manager.dart';
import '../../../core/widget/custom_button.dart';
import '../../home_screen/home_screen.dart';
import '../cubit/cubit_logic.dart';
import '../cubit/cubit_state.dart';
import '../log_in/log_in_screen.dart';
import '../log_in/widget/custom_text_field.dart';
class SignUp extends StatelessWidget {

  SignUp({super.key});

  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocConsumer<AuthLogic,AuthState>(
            builder: (context, state) {
              final myCubit = context.read<AuthLogic>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 27,),
                  Text('Sign Up'),
                  SizedBox(height: 16,),
                  Form(
                    key: formKey,
                      child: Column(
                    children: [
                      CustomTextField(
                        hintText: 'email',
                        preIcon:CupertinoIcons.person,
                        controller: emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty || !value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },

                      ),
                      SizedBox(height: 16,),
                      CustomTextField(
                        hintText: 'name',
                        preIcon: Icons.email_outlined,
                        controller: nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },

                      ),
                      SizedBox(height: 16,),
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
                      SizedBox(height: 16,),
                      CustomTextField(
                        hintText: 'Phone',
                        preIcon: CupertinoIcons.phone,
                        controller: phoneController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your phone number';
                          }
                          if (value.length != 11) {
                            return 'Phone number must be 11 digits';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16,),
                      CustomButton(onPressed: () {
                        if(formKey.currentState!.validate()){
                          myCubit.signUp(emailController.text, passwordController.text, nameController.text);
                        }
                      }, title: 'Sign Up'),
                      SizedBox(height: 16,),
                      TextButton(onPressed: () {Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LogInScreen(),));
                      }, child: Text('Login',style: TextStyle(color: Colors.white))),
                      Text('Or continue with',style: TextStyle(color: Colors.black54),),
                      SizedBox(height: 16,),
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
                          Icon(Icons.apple,size: 30,color: Colors.black54,),
                          SizedBox(width: 16,),
                          Icon(Icons.facebook,size: 30,color: Colors.black54,)
                        ],
                      )
                    ],
                  ))
                ],
              );
            },
            listener: (context, state) {
              if(state is AuthSuccessState){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sign up successful')));
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
              }
              else if(state is AuthErrorState){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sign up failed: ${state.error}')));
              }
            },),
      ),
    );
  }
}
