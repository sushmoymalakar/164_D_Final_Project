import 'package:aidoctor/pages/Login.dart';
import 'package:flutter/material.dart';

class Welcomepage extends StatelessWidget {
  const Welcomepage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("asset/images/bg_image1.jpg", fit: BoxFit.cover),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: height * (.35)),
                Text(
                  "Welcome to AI Doctor.",
                  style: TextStyle(
                    fontFamily: 'Roboto',

                    fontWeight: FontWeight.w900,
                    fontSize: 28,
                    // color: const Color.fromARGB(255, 235, 220, 220),
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: height * 0.003),
                Text(
                  "Smarter Health, Safer Future",
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    // color: const Color.fromARGB(255, 0, 0, 0),
                    // color: Color(0XFFFF7A30),
                    color: Colors.deepPurple,
                  ),
                ),

                SizedBox(height: height * 0.4),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    // foregroundColor: Color.fromARGB(0, 247, 248, 244)
                    minimumSize: Size(70, 50),
                    elevation: 5,

                    shadowColor: Color.fromARGB(255, 17, 30, 21),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text(
                    "Go to the Next Page",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
