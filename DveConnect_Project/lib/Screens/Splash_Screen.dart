import 'dart:async';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen>

    with SingleTickerProviderStateMixin {

  late AnimationController
  _animationController;

  late Animation<double>
  _scaleAnimation;

  late Animation<double>
  _fadeAnimation;

  @override
  void initState() {

    super.initState();

    // ANIMATION CONTROLLER

    _animationController =
        AnimationController(

          vsync: this,

          duration:
          Duration(seconds: 2),
        );

    // SCALE ANIMATION

    _scaleAnimation =
        Tween<double>(
          begin: 0.5,
          end: 1,
        ).animate(

          CurvedAnimation(

            parent:
            _animationController,

            curve: Curves.easeOutBack,
          ),
        );

    // FADE ANIMATION

    _fadeAnimation =
        Tween<double>(
          begin: 0,
          end: 1,
        ).animate(

          CurvedAnimation(

            parent:
            _animationController,

            curve: Curves.easeIn,
          ),
        );

    // START ANIMATION

    _animationController.forward();

    // NAVIGATION TIMER

    Timer(

      Duration(seconds: 3),

          () {

        Navigator.pushReplacementNamed(
          context,
          'LoginPage',
        );
      },
    );
  }

  @override
  void dispose() {

    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    double screenWidth =
        MediaQuery.of(context).size.width;

    double screenHeight =
        MediaQuery.of(context).size.height;

    return Scaffold(

      body: Container(

        width: double.infinity,

        height: double.infinity,

        decoration: BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

            colors: [

              Color(0xff121212),

              Colors.deepPurple.shade900,

              Colors.black,
            ],
          ),
        ),

        child: SafeArea(

          child: Column(

            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              // ANIMATED LOGO

              FadeTransition(

                opacity: _fadeAnimation,

                child: ScaleTransition(

                  scale: _scaleAnimation,

                  child: Container(

                    height:
                    screenWidth * 0.28,

                    width:
                    screenWidth * 0.28,

                    decoration: BoxDecoration(

                      shape: BoxShape.circle,

                      color:
                      Colors.deepPurple,

                      boxShadow: [

                        BoxShadow(

                          color:
                          Colors.deepPurple
                              .withOpacity(0.6),

                          blurRadius: 25,

                          spreadRadius: 5,
                        ),
                      ],
                    ),

                    child: Icon(

                      Icons.code,

                      size:
                      screenWidth * 0.12,

                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(
                height:
                screenHeight * 0.04,
              ),

              // APP NAME

              FadeTransition(

                opacity: _fadeAnimation,

                child: Text(

                  "DevConnect",

                  style: TextStyle(

                    fontSize:
                    screenWidth * 0.09,

                    fontWeight:
                    FontWeight.bold,

                    letterSpacing: 1.5,

                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height: 10),

              // SUBTITLE

              FadeTransition(

                opacity: _fadeAnimation,

                child: Padding(

                  padding:
                  EdgeInsets.symmetric(
                    horizontal:
                    screenWidth * 0.12,
                  ),

                  child: Text(

                    "Hire & Connect with Top Developers",

                    textAlign:
                    TextAlign.center,

                    style: TextStyle(

                      fontSize:
                      screenWidth * 0.04,

                      color:
                      Colors.grey.shade300,

                      height: 1.5,
                    ),
                  ),
                ),
              ),

              SizedBox(
                height:
                screenHeight * 0.06,
              ),

              // LOADING INDICATOR

              SizedBox(

                height: 30,

                width: 30,

                child:
                CircularProgressIndicator(

                  strokeWidth: 3,

                  color:
                  Colors.deepPurpleAccent,
                ),
              ),

              SizedBox(height: 15),

              // LOADING TEXT

              Text(

                "Connecting Developers...",

                style: TextStyle(

                  color:
                  Colors.grey.shade400,

                  fontSize:
                  screenWidth * 0.035,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}