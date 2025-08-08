import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vamoovego/shared/button.dart';
import 'package:vamoovego/shared/input_container.dart';
import 'package:vamoovego/shared/vamoo_color.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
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
                    'Sign In',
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Forgot your password?',
                            style: TextStyle(
                                color: VamoovegoColor.primaryColor,
                                fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                              onPressed: () => context.go('/forgot-passowrd'),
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
                        buttonName: "Sign In",
                        onTap: () => context.go('/home'),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account?',
                            style: TextStyle(
                                color: VamoovegoColor.primaryColor,
                                fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                              onPressed: () => context.go('/sign-up'),
                              icon: Icon(
                                Icons.arrow_forward,
                                color: VamoovegoColor.primaryColor,
                              )),
                        ],
                      ),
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
