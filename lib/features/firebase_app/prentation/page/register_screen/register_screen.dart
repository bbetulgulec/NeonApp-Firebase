import 'package:firebase_app/features/firebase_app/prentation/common/widget/title_text.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/login_screen.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/cubit/register_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/cubit/register_state.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/widget/register_materialButton.dart';
import 'package:firebase_app/features/firebase_app/prentation/common/widget/textButton_widget.dart';
import 'package:firebase_app/features/firebase_app/prentation/common/widget/textField_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return Scaffold(
      body: Center(
        child: Container(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                //BAŞLIK
                Center(child: TitleText(text: "Kayıt Ol")),
                const SizedBox(height: 80),
                //E-POSTA
                Center(
                  child: TextfieldWidget(
                    labelText: "E-posta giriniz ..",
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "E-posta boş olamaz";
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return "Geçerli bir e-posta giriniz";
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),
                //ŞİFRE
                Center(
                  child: TextfieldWidget(
                    labelText: "Şifre giriniz ...",
                    controller: passwordController,

                    keyboardType: TextInputType.visiblePassword,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Şifre boş olamaz";
                      }
                      if (value.length < 6) {
                        return "Şifre en az 6 karakter olmalı";
                      }
                    },
                  ),
                ),
                const SizedBox(height: 20),

                BlocConsumer<RegisterCubit, RegisterState>(
                  listener: (context, state) {
                    if (state is RegisterError) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                    } else if (state is RegisterSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Kayıt başarılı!")),
                      );
                    }
                  },
                  builder: (context, state) {
                    return RegisterMaterialButton(
                      text: "Kayıt Ol",
                      icon: Icons.login,
                      onPressed: () {
                        cubit.register(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 20),

                Center(
                  child: TextbuttonWidget(
                    text: "Daha önce hesabın var mı ?",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
