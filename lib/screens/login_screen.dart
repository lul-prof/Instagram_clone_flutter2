// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:instagram_clone_flutter/screens/sign_up_screen.dart';
import 'package:instagram_clone_flutter/utils/colors.dart';
import 'package:instagram_clone_flutter/widgets/text_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController =TextEditingController();
  final TextEditingController _passwordController =TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 32.0),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 2,
                child: Container(),
                ),
              SvgPicture.asset(
                'assets/images/ic_instagram.svg',
                color: primaryColor,
                height: 64.0,
                ),

                const SizedBox(height: 64.0,),

                TextInputField(
                  textEditingController: _emailController, 
                  hintText: "Enter your email", 
                  textInputType: TextInputType.emailAddress
                  ),

                const SizedBox(height: 25.0,),  

                TextInputField(
                  textEditingController: _passwordController, 
                  hintText: "Enter your password", 
                  textInputType: TextInputType.text,
                  isPass: true,
                  ),  

                const SizedBox(height: 25.0,),  

                InkWell(
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(Radius.circular(4.0),
                        ),
                      ),
                      color: blueColor
                      ),
                      child: const Text('Log in'),
                  ),
                ),

                const SizedBox(height: 12.0,), 

                Flexible(
                  flex: 2,
                  child: Container(),
                  ),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.0
                      ),
                    child: const Text("Don't have an account?"),
                    ),

                    const SizedBox(width: 5.0,),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context, MaterialPageRoute(
                            builder: (context) {
                              return SignUpScreen();
                            },
                            ),);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8.0
                        ),
                        child: const Text(
                          "Sign up",
                          style: TextStyle(
                            fontWeight: FontWeight.bold
                          ),
                          ),
                      ),
                    ),
                    
                  ],
                ),

            ],
          ),
      ),
      ),
    );
  }
}