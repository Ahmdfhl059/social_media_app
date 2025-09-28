import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/layout/layout.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/view/login/login_screen.dart';
import 'package:social_media_app/view/register/register_cubit/register_cubit.dart';

var formKey = GlobalKey<FormState>();
var registerNameController = TextEditingController();
var registerEmailController = TextEditingController();
var registerPasswordController = TextEditingController();
var registerPhoneController = TextEditingController();

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: DefaultText(
                  text: state.error,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
          if(state is CreateUserSuccessState){
            navigateAndFinish(context, Layout());
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    right: 15,
                    left: 15,
                    bottom: 20,
                    top: 100
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DefaultText(
                          text: 'Sign up'.toUpperCase(),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        DefaultText(
                          text: 'Sign up now to communicate with friends',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 25),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DefaultText(
                            text: 'User Name',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        CustomTextFormFiled(
                          controller: registerNameController,
                          type: TextInputType.emailAddress,
                          prefix: Icons.person_outline,
                          borderColor: defaultColor,
                          iconColor: defaultColor,
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "Sorry ! , User name  can't be empty, Enter your email ";
                            } else {}
                          },
                        ),
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DefaultText(
                            text: 'Email',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        CustomTextFormFiled(
                          controller: registerEmailController,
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
                          controller: registerPasswordController,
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
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DefaultText(
                            text: 'Phone',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        CustomTextFormFiled(
                          controller: registerPhoneController,
                          type: TextInputType.phone,
                          prefix: Icons.phone_outlined,
                          borderColor: defaultColor,
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "Sorry ! , Phone is too short ";
                            } else {}
                          },
                        ),
                        SizedBox(height: 30),
                        if (state is RegisterLoadingState)
                          Center(
                            child: CircularProgressIndicator(
                              color: defaultColor,
                            ),
                          )
                        else
                          DefaultButton(
                            text: 'Sign up'.toUpperCase(),
                            onPress: () {
                              if (formKey.currentState!.validate()) {
                                context.read<RegisterCubit>().userRegister(
                                  name: registerNameController.text,
                                  email: registerEmailController.text,
                                  password: registerPasswordController.text,
                                  phone: registerPhoneController.text,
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
                                text: "Do you have an account ? ",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              DefaultTextButton(
                                text: 'sign in'.toUpperCase(),
                                color: defaultColor,
                                size: 16,
                                onPressed: () {
                                  navigateAndFinish(context, LoginScreen());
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
