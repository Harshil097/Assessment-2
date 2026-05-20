import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _globalKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),

            child: Column(
              children: [

                SizedBox(height: screenHeight * 0.06),

                // LOGO

                Container(
                  height: 90,
                  width: 90,

                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade100,
                    shape: BoxShape.circle,
                  ),

                  child: Icon(
                    Icons.code,
                    size: 45,
                    color: Colors.deepPurple,
                  ),
                ),

                SizedBox(height: 20),

                // TITLE

                Text(
                  'DevConnect',

                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge,
                ),

                SizedBox(height: 8),

                // SUBTITLE

                Text(
                  'Welcome Back to DevConnect',

                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: screenHeight * 0.05),

                // LOGIN CARD

                Card(

                  child: Padding(
                    padding: const EdgeInsets.all(22),

                    child: Form(
                      key: _globalKey,

                      child: Column(
                        children: [

                          // EMAIL

                          buildTextField(
                            label: "Email",
                            icon: Icons.email,
                          ),

                          SizedBox(height: 20),

                          // PASSWORD

                          buildTextField(
                            label: "Password",
                            icon: Icons.lock_outline_rounded,
                            isPassword: true,
                          ),

                          SizedBox(height: 10),

                          // FORGOT PASSWORD

                          Align(
                            alignment: Alignment.centerRight,

                            child: TextButton(

                              onPressed: () {

                              },

                              child: Text(
                                "Forgot Password?",
                              ),
                            ),
                          ),

                          SizedBox(height: 10),

                          // LOGIN BUTTON

                          SizedBox(
                            width: double.infinity,
                            height: 55,

                            child: ElevatedButton(

                              onPressed: () {

                                if (_globalKey.currentState!
                                    .validate()) {

                                  Navigator.pushReplacementNamed(
                                    context,
                                    'HomePage',
                                  );
                                }
                              },

                              child: Text(
                                "Login",

                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 20),

                          // DIVIDER

                          Row(
                            children: [

                              Expanded(
                                child: Divider(),
                              ),

                              Padding(
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),

                                child: Text("OR"),
                              ),

                              Expanded(
                                child: Divider(),
                              ),

                            ],
                          ),

                          SizedBox(height: 20),

                          // GOOGLE BUTTON

                          SizedBox(
                            width: double.infinity,
                            height: 55,

                            child: OutlinedButton.icon(

                              onPressed: () {

                              },

                              icon: Icon(
                                Icons.g_mobiledata,
                                size: 30,
                              ),

                              label: Text(
                                "Continue with Google",
                              ),
                            ),
                          ),

                          SizedBox(height: 20),

                          // SIGNUP REDIRECT

                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            children: [

                              Text(
                                "Don’t have an account?",
                              ),

                              TextButton(

                                onPressed: () {

                                  Navigator.pushNamed(
                                    context,
                                    'SignupPage',
                                  );
                                },

                                child: Text("Sign Up"),
                              ),

                            ],
                          )

                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField({

    required String label,
    required IconData icon,

    bool isPassword = false,

  }) {

    return TextFormField(

      obscureText:
      isPassword ? !isPasswordVisible : false,

      decoration: InputDecoration(

        labelText: label,

        prefixIcon: Icon(icon),

        suffixIcon: isPassword
            ? IconButton(

          onPressed: () {

            setState(() {

              isPasswordVisible =
              !isPasswordVisible;
            });
          },

          icon: Icon(
            isPasswordVisible
                ? CupertinoIcons.eye_slash
                : CupertinoIcons.eye,
          ),
        )
            : null,
      ),

      validator: (value) {

        if (value == null || value.isEmpty) {

          return "Please Enter $label";
        }

        return null;
      },
    );
  }
}