import 'package:firebase/feature/cubit/cubit/auth_cubit.dart';
import 'package:firebase/feature/presentation/widgets/custom_arrow_back.dart';
import 'package:firebase/feature/presentation/widgets/custom_botton.dart';
import 'package:firebase/feature/presentation/widgets/custom_or_divider.dart';
import 'package:firebase/feature/presentation/widgets/custom_row_ask_have_account.dart';
import 'package:firebase/feature/presentation/widgets/custom_sign_google.dart';
import 'package:firebase/feature/presentation/widgets/custom_text_form_feild.dart';
import 'package:firebase/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomArrowBack(),
              SizedBox(height: 29),

              Text(
                'Welcome back! Glad to see you, Again!',
                style: TextStyle(fontSize: 30),
              ),

              SizedBox(height: 32),

              CustomTextFormFiled(
                controller: emailController,
                hintText: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
              ),

              SizedBox(height: 15),

              CustomTextFormFiled(
                controller: passwordController,
                hintText: 'Enter your password',
                keyboardType: TextInputType.visiblePassword,
                isPassword: true,
              ),

              SizedBox(height: 13),

              Row(
                children: [
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),

              BlocListener<AuthCubit, AuthState>(
                listener: (context, state) {
                 
                },
                child: CustomeBotton(onTap: () {
                  context.read<AuthCubit>().authLogin(passwordController.text, emailController.text);
                }, label: 'Login'),
              ),

              SizedBox(height: 34),

              CustomOrDivider(),

              SizedBox(height: 21),

              CustomSignGoogle(
                onTap: () {
                  context.read<AuthCubit>().gmailLogin();
                },
                imageUrl: Assets.icons.googleIc,
                label: 'Sign in with Google',
              ),

              SizedBox(height: 15),

              Spacer(),

              CustomRowAskHaveAccount(
                labelOne: 'Don’t have an account?',
                labelTwo: ' Register Now',
              ),

              SizedBox(height: 19),
            ],
          ),
        ),
      ),
    );
  }
}
