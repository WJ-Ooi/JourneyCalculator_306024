import 'package:flutter/material.dart';
import 'package:your_journey/journey_calc_screen.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
      Future.delayed(const Duration(seconds: 2),(){
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => JourneyCalcScreen()),
        );
      });
  }
  
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.yellow,
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 80,),
              Image.asset('assets/LogoJ.png',scale: 2,),
              const Spacer(),
              Text(
                "YOUR JOURNEY",
                style: TextStyle(
                  fontSize: 35,
                  color: const Color.fromARGB(255, 104, 71, 2),
                  fontWeight: FontWeight.bold,
                ),
                ),
              const SizedBox(height:80),
              const CircularProgressIndicator(), 
              const Spacer(),
            ],

          )
          ),  
      );
  }
}
