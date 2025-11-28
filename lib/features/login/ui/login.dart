// import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_app/features/home/ui/home.dart';
import 'package:practice_app/features/login/bloc/login_bloc.dart';
import 'package:practice_app/features/login/bloc/login_event.dart';
import 'package:practice_app/features/login/bloc/login_state.dart';

class LoginScreen extends StatelessWidget {
  
  

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Container(
        width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/backgroundimage.png"),
          fit: BoxFit.cover,
        ),
      ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50.0,
                  vertical: 250,
                  
                ),
                
                child: BlocListener<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state is LoginLoading) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>
                            const Center(child: CircularProgressIndicator()),
                      );
                    } else if (state is LoginSucess) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => HomePage()),
                      );
                    } else if (state is LoginFailure) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.error),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Center(
                        child: Text(
                          "Login",
                          style:GoogleFonts.lato(
                            color: Colors.black,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Padding(
                        padding:  EdgeInsets.only(top: 20),
                        child: TextField(
                          controller: emailController,
                          style:  TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            hintText: "Enter your Email",
                            hintStyle:  GoogleFonts.lato(
                              color: Colors.black,
                              
                              fontWeight: FontWeight.bold
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            prefixIcon: const Icon(
                              Icons.email_outlined,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          hintText: "Enter Your Password",
                          hintStyle: GoogleFonts.lato(
                            color: Colors.black,
                                fontWeight: FontWeight.bold                         
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            onPressed: () {
                              final email = emailController.text.trim();
                              final password = passwordController.text.trim();
                              context.read<LoginBloc>().add(
                                LoginSubmitted(email, password),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child:  Text(
                              "Login",
                              style:GoogleFonts.lato(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold)
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // const SizedBox(height: 80),
              // Center(
              //   child: TextButton(
              //     onPressed: () {
              //       // Navigator.pushReplacement(
              //       //   context,
              //       //   MaterialPageRoute(builder: (_) => RegisterScreen()),
              //       // );
              //     },
              //     // child: const Text(
              //     //   "Don't have an Account? Sign Up",
              //     //   style: TextStyle(
              //     //     color: Color.fromARGB(255, 38, 16, 200),
              //     //     fontStyle: FontStyle.italic,
              //     //   ),
              //     // ),
              //   ),
              // ),
              // const SizedBox(height: 40),
              // // Row(
              // //   mainAxisAlignment: MainAxisAlignment.center,
              // //   children: [
              // //     FlutterSocialButton(
              // //       onTap: _launchFacebook,
              // //       mini: true,
              // //       buttonType: ButtonType.facebook,
              // //     ),
              // //     Container(
              // //       height: 30,
              // //       width: 1,
              // //       color: const Color.fromARGB(137, 11, 9, 9),
              // //       margin: const EdgeInsets.symmetric(horizontal: 15),
              // //     ),
              // //     const SizedBox(width: 16),
              // //     FlutterSocialButton(
              // //       onTap: _launchInstagram,
              // //       mini: true,
              // //       buttonType: ButtonType.instagram,
              // //     ),
              // //     Container(
              // //       height: 30,
              // //       width: 1,
              // //       color: const Color.fromARGB(137, 10, 10, 10),
              // //       margin: const EdgeInsets.symmetric(horizontal: 15),
              // //     ),
              // //     const SizedBox(width: 16),
              // //     FlutterSocialButton(
              // //       onTap: _launchTwitter,
              // //       mini: true,
              // //       buttonType: ButtonType.twitter,
              // //     ),
              // //   ],
              // // ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
