import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vamoovego/Screens/auth_screen/sign_in/sign_in_view_notifier.dart';
import 'package:vamoovego/shared/button.dart';
// import 'package:vamoovego/shared/input_container.dart';
import 'package:vamoovego/shared/vamoo_color.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(signInViewNotifierProvider);
    final loading = notifier;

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
                    loading ? "Signing In" : 'Sign In',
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
                      key: _formKey,
                      child: loading
                          ? Center(child: CircularProgressIndicator())
                          : Column(
                              children: [
                                SizedBox(height: 20),
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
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
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your email';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    label: Text('Password'),
                                    // labelStyle: TextStyle(
                                    //   color: Color.fromRGBO(155, 155, 155, 1),
                                    // ),
                                    hintText: 'Enter your email',
                                    filled: true,
                                    fillColor: Colors.white,
                                    prefixIcon: Icon(Icons.lock),
                                    suffixIcon: IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                            Icons.visibility_off_outlined)),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                ),
                                // InputField(
                                //   textEditingController: _passwordController,
                                //   fillColor: Colors.white,
                                //   obscure: true,
                                //   label: 'Password',
                                //   prefixWidget: Icon(Icons.lock),
                                //   suffixWidget: IconButton(
                                //       onPressed: () {},
                                //       icon: Icon(Icons.visibility_off_outlined)),
                                // ),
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
                                        onPressed: () =>
                                            context.go('/forgot-passowrd'),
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
                                  loading: loading,
                                  buttonName: 'Sign In',
                                  onTap: () {
                                    if (_formKey.currentState!.validate()) {
                                      _formKey.currentState!.save();
                                      ref
                                          .read(signInViewNotifierProvider
                                              .notifier)
                                          .signInUser(() => context.go("/home"),
                                              email: _emailController.text,
                                              password:
                                                  _passwordController.text);
                                    }
                                  },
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
