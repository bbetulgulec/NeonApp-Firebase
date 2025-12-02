import 'package:firebase_app/features/firebase_app/prentation/common/widget/textButton_widget.dart';
import 'package:firebase_app/features/firebase_app/prentation/common/widget/textField_widget.dart';
import 'package:firebase_app/features/firebase_app/prentation/common/widget/title_text.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/cubit/login_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/cubit/login_state.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/widget/login_ElevatedButton.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(child: TitleText(text: "Giriş Yap")),
                  const SizedBox(height: 30),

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

                  const SizedBox(height: 30),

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

                  const SizedBox(height: 30),

                  BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is LoginError) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      } else if (state is LoginSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Giriş başarılı")),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => MainScreen()),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Center(
                        child: LoginElevatedbutton(
                          text: "Giriş Yap",
                          icon: Icons.login,
                          onPressed: () {
                            cubit.login(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            );
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is ResetPasswordError) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      } else if (state is ResetPasswordLoading) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Mail gönderiliyor...")),
                        );
                      } else if (state is ResetPasswordSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Şifre gönderildi!")),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Center(
                        child: TextbuttonWidget(
                          text: "Şifremi Unuttum",
                          style: TextStyle(fontStyle: FontStyle.italic),
                          onPressed: () {
                            cubit.resetPassword(emailController.text.trim());
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is LoginEmailError) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      } else if (state is LoginEmailLoading) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Mail ile giriş yapılıyor..."),
                          ),
                        );
                      } else if (state is LoginEmailSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Mail İle giriş başarılı!"),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Center(
                        child: TextbuttonWidget(
                          text: "Mail ile giriş yap",
                          style: TextStyle(fontStyle: FontStyle.italic),
                          onPressed: () {
                            cubit.loginWithMail(emailController.text.trim());
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainScreen(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),

                  Center(
                    child: TextbuttonWidget(
                      text: "Hesabın yok mu? Kayıt ol!",
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
