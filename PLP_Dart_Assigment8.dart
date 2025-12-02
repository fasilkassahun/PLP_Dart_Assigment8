// Importing necessary packages and files.
import 'package:flutter/material.dart';
import 'package:ethiopian_culture_app/screens/pages/info_page.dart';

// Splashscreen widget represents the splash screen of the app.
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  _SplashscreenState createState() => _SplashscreenState();
}

// State class for the Splashscreen widget.
class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.green.shade900, 
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            _topImageSection(), 
            const SizedBox(height: 24),
            _middleScreenText(), 
            const SizedBox(height: 32),
            _splashButton(context), 
          ],
        ),
      ),
    );
  }
}

// Top Image Section
Widget _topImageSection() {
  return Container(
    padding: const EdgeInsets.all(16.0),
    child: Center(
      child: Image.asset(
        "assets/images/ethiopian_flag.png", 
        width: 200,
        height: 200,
      ),
    ),
  );
}

// Middle Screen Text Section
Widget _middleScreenText() {
  return const Column(
    children: [
      Text(
        "Discover Ethiopia 🇪🇹",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      SizedBox(height: 10),
      Text(
        "Explore culture, cuisine, and traditions",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.white70,
        ),
      ),
    ],
  );
}

// Splash Button Section
Widget _splashButton(BuildContext context) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orangeAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const InfoPage()), 
      );
    },
    child: const Text(
      "Explore",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );
}
// info_page.dart
import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ethiopian Culture"),
        backgroundColor: Colors.green.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildCard("Ethiopian Flag", "Green, Yellow, Red symbolize hope, peace, and sacrifice.", Icons.flag, Colors.yellow[200]!),
            _buildCard("Cuisine", "Enjoy traditional dishes like Injera and Doro Wat.", Icons.local_dining, Colors.green[200]!),
            _buildCard("Music & Dance", "Experience traditional Ethiopian music and dances.", Icons.music_note, Colors.red[200]!),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, String description, IconData icon, Color color) {
    return Card(
      elevation: 5,
      color: color,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}