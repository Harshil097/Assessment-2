import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Models/developer_model.dart';

class SignupScreen extends StatefulWidget {

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final _globalKey =
  GlobalKey<FormState>();

  // FIREBASE

  final FirebaseAuth auth =
      FirebaseAuth.instance;

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  // CONTROLLERS

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final skillsController =
  TextEditingController();

  final rateController =
  TextEditingController();

  bool isPasswordVisible = false;

  String selectedRole = "Developer";

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("DevConnect"),
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Form(

            key: _globalKey,

            child: Column(
              children: [

                const SizedBox(height: 20),

                const Text(

                  "Create Account",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                buildTextField(

                  controller:
                  nameController,

                  label: "Full Name",

                  icon: Icons.person,
                ),

                const SizedBox(height: 20),

                buildTextField(

                  controller:
                  emailController,

                  label: "Email",

                  icon: Icons.email,
                ),

                const SizedBox(height: 20),

                buildTextField(

                  controller:
                  passwordController,

                  label: "Password",

                  icon:
                  Icons.lock_outline,

                  isPassword: true,
                ),

                const SizedBox(height: 25),

                // ROLE

                Row(
                  children: [

                    Expanded(
                      child: ChoiceChip(

                        label:
                        const Text(
                            "Developer"),

                        selected:
                        selectedRole ==
                            "Developer",

                        onSelected:
                            (value) {

                          setState(() {

                            selectedRole =
                            "Developer";
                          });
                        },
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ChoiceChip(

                        label:
                        const Text(
                            "Client"),

                        selected:
                        selectedRole ==
                            "Client",

                        onSelected:
                            (value) {

                          setState(() {

                            selectedRole =
                            "Client";
                          });
                        },
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 25),

                // DEVELOPER EXTRA FIELDS

                if(selectedRole ==
                    "Developer")
                  Column(
                    children: [

                      buildTextField(

                        controller:
                        skillsController,

                        label: "Skills",

                        icon: Icons.code,
                      ),

                      const SizedBox(
                          height: 20),

                      buildTextField(

                        controller:
                        rateController,

                        label:
                        "Hourly Rate",

                        icon: Icons
                            .currency_rupee,
                      ),

                    ],
                  ),

                const SizedBox(height: 30),

                // CREATE ACCOUNT BUTTON

                SizedBox(

                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(

                    onPressed: () async {

                      if (_globalKey
                          .currentState!
                          .validate()) {

                        try {

                          // FIREBASE AUTH

                          UserCredential
                          userCredential =
                          await auth
                              .createUserWithEmailAndPassword(

                            email:
                            emailController
                                .text
                                .trim(),

                            password:
                            passwordController
                                .text
                                .trim(),
                          );

                          // USER MODEL

                          UserModel user =
                          UserModel(

                            id:
                            userCredential
                                .user!
                                .uid,

                            fullName:
                            nameController
                                .text
                                .trim(),

                            email:
                            emailController
                                .text
                                .trim(),

                            role:
                            selectedRole,

                            skills:
                            selectedRole ==
                                "Developer"
                                ? skillsController
                                .text
                                .trim()
                                : null,

                            hourlyRate:
                            selectedRole ==
                                "Developer"
                                ? rateController
                                .text
                                .trim()
                                : null,

                            isAvailable:
                            true,
                          );

                          // FIRESTORE STORE

                          await firestore

                              .collection(
                              'users')

                              .doc(user.id)

                              .set(
                              user.toJson());

                          // SUCCESS

                          ScaffoldMessenger
                              .of(context)

                              .showSnackBar(

                            const SnackBar(

                              content: Text(
                                "Account Created Successfully",
                              ),
                            ),
                          );

                          // CLEAR

                          nameController
                              .clear();

                          emailController
                              .clear();

                          passwordController
                              .clear();

                          skillsController
                              .clear();

                          rateController
                              .clear();

                          // LOGIN SCREEN

                          Navigator.pushReplacementNamed(

                            context,

                            'LoginPage',
                          );

                        }

                        on FirebaseAuthException
                        catch (e) {

                          ScaffoldMessenger
                              .of(context)

                              .showSnackBar(

                            SnackBar(

                              content: Text(

                                e.message ??
                                    "Signup Failed",
                              ),
                            ),
                          );
                        }

                        catch (e) {

                          ScaffoldMessenger
                              .of(context)

                              .showSnackBar(

                            SnackBar(

                              content:
                              Text(
                                e.toString(),
                              ),
                            ),
                          );
                        }
                      }
                    },

                    child: const Text(
                      "Create Account",
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextButton(

                  onPressed: () {

                    Navigator.pushNamed(
                      context,
                      'LoginPage',
                    );
                  },

                  child: const Text(
                    "Already have an account? Login",
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField({

    required TextEditingController
    controller,

    required String label,

    required IconData icon,

    bool isPassword = false,

  }) {

    return TextFormField(

      controller: controller,

      obscureText:
      isPassword
          ? !isPasswordVisible
          : false,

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

                ? CupertinoIcons
                .eye_slash

                : CupertinoIcons.eye,
          ),
        )

            : null,
      ),

      validator: (value) {

        if(value == null ||
            value.isEmpty) {

          return
            "Please Enter $label";
        }

        return null;
      },
    );
  }
}