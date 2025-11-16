import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mind_game_app/screens/home_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Center(
            child: Column(
              children: [
                // <------ Illustration ------>
                Image.asset(
                  'assets/illustration/logo1.png',
                  width: 300,
                  height: 400,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  height: 20,
                ),

                //  <------ Title ------>
                Text(
                  'Welcome to the game',
                  style: GoogleFonts.shadowsIntoLight(
                    color: Colors.black87,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(
                  height: 10,
                ),

                // <------ Description Text ------>
                Text(
                  'A fun and clever mind game designed to spark \n      your curiosity and challenge you focus',
                  style: GoogleFonts.comingSoon(
                    fontSize: 15,
                    fontWeight: FontWeight.w300,
                    color: Colors.grey[600],
                  ),
                ),

                SizedBox(
                  height: 50,
                ),

                // <------ Lets Go Button ------>
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(10),
                    backgroundColor: Color(0xff8667a7),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(320, 30),
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.all(Radius.circular(40)),
                    ),
                  ),
                  child: const Text(
                    "Let's Go",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
