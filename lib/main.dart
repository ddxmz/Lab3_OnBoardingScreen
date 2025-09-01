import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

bool show = true;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  show = prefs.getBool('ON_BOARDING') ?? true;

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: show ? OnBoardingPage() : HomeScreen(),
    );
  }
}

class OnBoardingPage extends StatelessWidget {
  final introKey = GlobalKey<IntroductionScreenState>();

  void onDone(context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade200, Colors.pink.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: IntroductionScreen(
          key: introKey,
          globalBackgroundColor: Colors.transparent,
          pages: [
            PageViewModel(
              title: "Stay Connected",
              body: "Chat, share, and connect with your friends anytime.",
              image: buildImage("https://img.icons8.com/color/500/hello-kitty.png"),
              decoration: pageDecoration(),
              footer: customFooter("Get Started"),
            ),
            PageViewModel(
              title: "Access Everywhere",
              body: "Use our app from any device, anywhere in the world.",
              image: buildImage("https://img.icons8.com/color/500/cat--v1.png"),
              decoration: pageDecoration(),
              footer: customFooter("Next Step"),
            ),
            PageViewModel(
              title: "Start Your Journey",
              body: "Your adventure begins here, let’s go!",
              image: buildImage("https://img.icons8.com/color/500/unicorn--v1.png"),
              decoration: pageDecoration(),
              footer: customFooter("Let’s Go"),
            ),
            PageViewModel(
              title: "Dream Big",
              body: "Imagination is the key to everything!",
              image: buildImage("https://img.icons8.com/color/500/dragon--v1.png"),
              decoration: pageDecoration(),
              footer: customFooter("Dream On"),
            ),
            PageViewModel(
              title: "Spread Kindness",
              body: "A little kindness goes a long way.",
              image: buildImage("https://img.icons8.com/color/500/elephant--v1.png"),
              decoration: pageDecoration(),
              footer: customFooter("Be Kind"),
            ),
          ],
          dotsDecorator: DotsDecorator(
            size: const Size(10, 10),
            color: Colors.white,
            activeSize: const Size(22, 10),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            activeColor: Colors.deepPurple,
          ),
          showSkipButton: true,
          skip: const Text("Skip", style: TextStyle(color: Colors.white, fontSize: 16)),
          next: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          done: const Text("Done", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          curve: Curves.easeInOut,
          onDone: () => onDone(context),
        ),
      ),
    );
  }

  Widget buildImage(String url) {
    return Center(
      child: Image.network(url, height: 220),
    );
  }

  Widget customFooter(String text) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: () {},
      child: Text(text, style: TextStyle(fontSize: 16, color: Colors.white)),
    );
  }

  PageDecoration pageDecoration() {
    return PageDecoration(
      titleTextStyle: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
      bodyTextStyle: TextStyle(fontSize: 16, color: Colors.white70),
      imagePadding: EdgeInsets.only(top: 60),
      pageColor: Colors.transparent,
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          "First App Screen",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
