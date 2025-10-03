import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_exam/cubit/login_cubit.dart';
import 'package:flutter_exam/screens/home_screen.dart';
import 'package:flutter_exam/states/login_sate.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late final LoginCubit loginCubit;

  @override
  void initState() {
    super.initState();
    loginCubit = LoginCubit();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    loginCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => loginCubit,
      child: Scaffold(
        resizeToAvoidBottomInset: true, // 👈 important for keyboard push
        body: SafeArea(
          child: SingleChildScrollView( // 👈 allows scroll when keyboard opens
            child: Container(
              height: MediaQuery.of(context).size.height,
               width: MediaQuery.of(context).size.width, // stretch to full height
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/cart5.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 90),
                child: Column(
                  children: [
                    Text(
                      "ShopEasy",
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: BlocConsumer<LoginCubit, LoginState>(
                          listener: (context, state) {
                            if (state is LoginFailure) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(state.error)));
                            } else if (state is LoginSucess) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Login successful!")),
                              );
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            }
                          },
                          builder: (context, state) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(height: 10),
                                  Text(
                                    "Login",
                                    style: TextStyle(
                                      fontSize: 30,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 50),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 50),
                                    child: TextField(
                                      controller: emailController,
                                      keyboardType: TextInputType.emailAddress, // 👈 fixed
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      decoration: InputDecoration(
                                        labelText: "Email",
                                        labelStyle: TextStyle(
                                          color: Colors.black,
                                        ),
                                        hintText: "Enter your email",
                                        hintStyle: TextStyle(
                                          color: Colors.black,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.email,
                                          color: Colors.black,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(20),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  TextField(
                                    controller: passwordController,
                                    keyboardType: TextInputType.text, // 👈 fixed
                                    obscureText: true, // 👈 hides password
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    decoration: InputDecoration(
                                      labelText: "Password",
                                      labelStyle: TextStyle(
                                        color: Colors.black,
                                      ),
                                      hintText: "Enter your password",
                                      hintStyle: TextStyle(
                                        color: Colors.black,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.lock,
                                        color: Colors.black,
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      "Forgot password?",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  state is LoginLoading
                                      ? CircularProgressIndicator()
                                      : ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blueAccent,
                                          ),
                                          onPressed: () {
                                            final email =
                                                emailController.text.trim();
                                            final password =
                                                passwordController.text.trim();
                                            if (email.isEmpty ||
                                                password.isEmpty) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Email and Password cannot be empty",
                                                  ),
                                                ),
                                              );
                                              return;
                                            }
                                            context.read<LoginCubit>().login(
                                                  email,
                                                  password,
                                                );
                                          },
                                          child: Text(
                                            "LOGIN",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                  SizedBox(height: 40),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}



