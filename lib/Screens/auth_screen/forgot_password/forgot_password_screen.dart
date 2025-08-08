import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/button.dart';
// import '../../../shared/input_container.dart';
import '../../../shared/vamoo_color.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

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
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                        onPressed: () => context.go('/sign-in'),
                        icon: Icon(Icons.arrow_back)),
                  ),
                  SizedBox(
                    height: height * 0.02,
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
                    'Forgot Password',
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
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                          'Please enter your email address. You will recieve a link to to create a new password via email.'),
                      SizedBox(height: 25),
                      TextFormField(
                        controller: _emailController,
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
                      SizedBox(
                        height: 50,
                      ),
                      Button(
                          buttonName: "SEND", onTap: () => context.go('/home')),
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
