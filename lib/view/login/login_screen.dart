import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/layout/layout.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/utils/secure_storage.dart';
import 'package:social_media_app/view/login/login_cubit/login_cubit.dart';
import 'package:social_media_app/view/register/register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    var loginEmailController = TextEditingController();
    var loginPasswordController = TextEditingController();
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: DefaultText(
                  text: state.error,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
          if(state is LoginSuccessState){
            navigateAndFinish(context, Layout());
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(right: 15, left: 15, bottom: 20,top: 50),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DefaultText(
                          text: 'sign in'.toUpperCase(),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 10),
                        DefaultText(
                          text: 'Login now to communicate with friends',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 25),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DefaultText(
                            text: 'Email',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        CustomTextFormFiled(
                          controller: loginEmailController,
                          type: TextInputType.emailAddress,
                          prefix: Icons.email_outlined,
                          borderColor: defaultColor,
                          iconColor: defaultColor,
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "Sorry ! , Email can't be empty, Enter your email ";
                            } else {}
                          },
                        ),
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DefaultText(
                            text: 'Password',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        CustomTextFormFiled(
                          controller: loginPasswordController,
                          type: TextInputType.visiblePassword,
                          prefix: Icons.lock_outlined,
                          isPassword: true,
                          borderColor: defaultColor,
                          iconColor: defaultColor,
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "Sorry ! , Password is too short ";
                            } else {}
                          },
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: DefaultTextButton(
                            text: 'Forgot Password ?',
                            color: defaultColor,
                            size: 15,
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(height: 10),
                        if (state is LoginLoadingState)
                          Center(
                            child: CircularProgressIndicator(
                              color: defaultColor,
                            ),
                          )
                        else
                          DefaultButton(
                            text: 'Login'.toUpperCase(),
                            onPress: () {
                              if (formKey.currentState!.validate()) {
                                context.read<LoginCubit>().userLogin(
                                  email: loginEmailController.text,
                                  password: loginPasswordController.text,
                                );
                              }
                            },
                            width: double.infinity,
                            background: defaultColor,
                          ),
                        SizedBox(height: 30),
                        Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.fromBorderSide(
                              BorderSide(color: defaultColor),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              DefaultText(
                                text: "Don't have an account ? ",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              DefaultTextButton(
                                text: 'sign up'.toUpperCase(),
                                color: defaultColor,
                                size: 16,
                                onPressed: () {
                                  navigateAndFinish(context, RegisterScreen());
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
