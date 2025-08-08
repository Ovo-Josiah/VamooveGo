import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/button.dart';
import '../../../shared/input_container.dart';
import '../../../shared/vamoo_color.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
      // appBar: AppBar(
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back, color: Colors.black),
      //     onPressed: () => context.go('/sign-in'),
      //   ),
      // ),
      resizeToAvoidBottomInset: true,
      // backgroundColor: VamoovegoColor.primaryColor,
      backgroundColor: Color.fromRGBO(249, 249, 249, 1),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque, // Detect taps on empty space
        onTap: () {
          FocusScope.of(context).unfocus(); // Dismiss keyboard
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: height * 0.05,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 60.0),
                    child: Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            image: DecorationImage(
                              image: AssetImage('assets/images/vev-logo.jpg'),
                              fit: BoxFit.cover,
                            )),
                        // child: Image.asset(
                        //   width: width * 0.5,
                        //   'assets/images/vev-logo.jpg',
                        //   fit: BoxFit.cover,
                        // ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      color: VamoovegoColor.primaryColor,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  Form(
                      child: Column(
                    children: [
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                            label: Text('Email'),
                            // labelStyle: TextStyle(
                            //   color: Color.fromRGBO(155, 155, 155, 1),
                            // ),
                            hintText: 'Enter your email',
                            filled: true,
                            fillColor: Colors.white,
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(10))),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      InputField(
                        textEditingController: _passwordController,
                        fillColor: Colors.white,
                        obscure: true,
                        label: 'Password',
                        prefixWidget: Icon(Icons.lock),
                        suffixWidget: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.visibility_off_outlined)),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      InputField(
                        textEditingController: _confirmPasswordController,
                        fillColor: Colors.white,
                        obscure: true,
                        label: ' Confirm Password',
                        prefixWidget: Icon(Icons.lock),
                        suffixWidget: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.visibility_off_outlined)),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Already have an acount? Sign in',
                            style: TextStyle(
                                color: VamoovegoColor.primaryColor,
                                fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                              onPressed: () => context.go('/sign-in'),
                              icon: Icon(
                                Icons.arrow_forward,
                                color: VamoovegoColor.primaryColor,
                              )),
                        ],
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      Button(
                          buttonName: "Sign Up",
                          onTap: () => context.go('/home')),
                    ],
                  ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
